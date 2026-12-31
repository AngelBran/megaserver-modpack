# Sincroniza por SFTP los mods de la instancia de Prism con el servidor.
#   .\sincronizar-servidor.ps1            aplica los cambios
#   .\sincronizar-servidor.ps1 -Simular   solo muestra lo que haria
# Solo toca la carpeta mods/ del servidor. No reinicia el servidor.
param([switch]$Simular)
$ErrorActionPreference = 'Stop'

# --- CONFIGURACION ---
$Instancia = "$env:APPDATA\PrismLauncher\instances\MegaServer 2"
# Credenciales, fuera del repo: SFTP_HOST, SFTP_PORT, SFTP_USER y SFTP_PASSWORD
$Privado   = "$env:USERPROFILE\.megaserver"
# Mods solo de cliente: no se suben al servidor
$SoloCliente = @(
    'embeddium-*.jar', 'BridgingMod-*.jar', 'Controlling-*.jar'
    'InventoryProfilesNext-*.jar', 'libIPN-*.jar', 'MouseTweaks-*.jar'
)

# --- NO TOCAR DE AQUI PARA ABAJO ---
$Utf8     = New-Object System.Text.UTF8Encoding($false)
$EnvFile  = "$Privado\sftp.env"
$Registro = "$Privado\servidor-mods.txt"   # mods que subio este script
$Mods     = "$Instancia\minecraft\mods"

if (!(Test-Path $EnvFile)) { throw "Faltan las credenciales: $EnvFile" }
if (!(Test-Path $Mods)) { throw "No se encontro la carpeta de mods: $Mods" }
$git = (Get-Command git -ErrorAction Stop).Source
$raiz = Split-Path $git
while ($raiz -and !(Test-Path "$raiz\usr\bin\sftp.exe")) { $raiz = Split-Path $raiz }
if (!$raiz) { throw 'No se encontro el sftp.exe de Git para Windows' }
$Sftp = "$raiz\usr\bin\sftp.exe"

$cred = @{}
foreach ($l in [IO.File]::ReadAllLines($EnvFile)) {
    if ($l -match '^\s*(SFTP_\w+)=(.*)$') { $cred[$Matches[1]] = $Matches[2] }
}
foreach ($k in 'SFTP_HOST', 'SFTP_PORT', 'SFTP_USER', 'SFTP_PASSWORD') {
    if (!$cred[$k]) { throw "Falta $k en $EnvFile" }
}
$servidor = $cred.SFTP_HOST.Trim() -replace '^[a-z]+://', '' -replace '^.*@', '' -replace '[:/].*$', ''

# sftp pide la contrasena a este programa; el archivo no la contiene
$askpass = "$Privado\askpass.sh"
[IO.File]::WriteAllText($askpass, "#!/bin/sh`nsed -n 's/^SFTP_PASSWORD=//p' `"`$MEGASERVER_ENV`" | tr -d '\r' | head -n1`n", $Utf8)

function Invoke-Sftp([string[]]$Comandos) {
    $lote = [IO.Path]::GetTempFileName()
    $previo = $ErrorActionPreference
    try {
        [IO.File]::WriteAllText($lote, (($Comandos -join "`n") + "`n"), $Utf8)
        $env:MEGASERVER_ENV = $EnvFile.Replace('\', '/')
        $env:SSH_ASKPASS = $askpass.Replace('\', '/')
        $env:SSH_ASKPASS_REQUIRE = 'force'
        $ErrorActionPreference = 'Continue'   # PS 5.1 trata stderr como error
        # El hosting corta si hay muchas conexiones seguidas. Solo se reintenta si
        # se cerro antes de ejecutar algun comando.
        foreach ($espera in 15, 30, 45, 0) {
            $salida = & $Sftp -q -oBatchMode=no -oStrictHostKeyChecking=accept-new `
                "-oUserKnownHostsFile=`"$($Privado.Replace('\', '/'))/known_hosts`"" `
                -oPubkeyAuthentication=no -oNumberOfPasswordPrompts=1 -oConnectTimeout=20 `
                -P $cred.SFTP_PORT.Trim() -b $lote.Replace('\', '/') "$($cred.SFTP_USER.Trim())@$servidor" 2>&1 |
                ForEach-Object { "$_" }
            $codigo = $LASTEXITCODE
            $empezo = @($salida | Where-Object { $_ -like 'sftp>*' }).Count
            if ($codigo -ne 255 -or $empezo -or !$espera) { break }
            Write-Host "El servidor cerro la conexion; reintento en $espera s..."
            Start-Sleep -Seconds $espera
        }
    } finally {
        $ErrorActionPreference = $previo
        Remove-Item $lote -Force
        Remove-Item Env:MEGASERVER_ENV, Env:SSH_ASKPASS, Env:SSH_ASKPASS_REQUIRE -ErrorAction SilentlyContinue
    }
    if ($codigo -ne 0) {
        $detalle = @($salida | Where-Object { $_ -notlike 'sftp>*' } | Select-Object -Last 5) -join ' / '
        throw "Fallo SFTP (codigo $codigo): $detalle"
    }
    return $salida
}
# Entre comillas, sftp ya trata los corchetes como texto: no hay que escaparlos
function Format-Ruta([string]$Ruta) { '"' + $Ruta.Replace('\', '/') + '"' }
function Get-ModsRemotos {
    $r = @{}
    foreach ($l in (Invoke-Sftp @('ls -ln mods'))) {
        if ($l -match '^-\S+\s+\S+\s+\d+\s+\d+\s+(\d+)\s+\S+\s+\d+\s+\S+\s+(.+)$') {
            $tam = [long]$Matches[1]
            $r[($Matches[2].Trim() -replace '^.*/', '')] = $tam
        }
    }
    return $r
}

$locales = @{}
foreach ($f in @(Get-ChildItem $Mods -File | Where-Object { $_.Extension -eq '.jar' })) {
    $nombre = $f.Name
    if (@($SoloCliente | Where-Object { $nombre -like $_ }).Count) { continue }
    $locales[$nombre] = $f
}
if (!$locales.Count) { throw 'La instancia no tiene mods; no se toca el servidor' }

$remotos = Get-ModsRemotos
$propios = @()
if (Test-Path $Registro) { $propios = @([IO.File]::ReadAllLines($Registro) | Where-Object { $_ }) }

$subir   = @($locales.Keys | Where-Object { $remotos[$_] -ne $locales[$_].Length } | Sort-Object)
$sobran  = @($remotos.Keys | Where-Object { $_ -like '*.jar' -and !$locales.ContainsKey($_) } | Sort-Object)
$retirar = @($sobran | Where-Object { $_ -in $propios })
# Lo que no subio este script (p. ej. un mod puesto desde el panel) no se toca
$ajenos  = @($sobran | Where-Object { $_ -notin $propios })

foreach ($n in $subir)   { Write-Output "Subir:   $n" }
foreach ($n in $retirar) { Write-Output "Retirar: $n" }
foreach ($n in $ajenos)  { Write-Warning "$n esta en el servidor pero no lo subio este script; se deja." }

if ($Simular) { Write-Output "Simulacion: $($subir.Count) por subir, $($retirar.Count) por retirar."; return }

if ($subir.Count -or $retirar.Count) {
    # Primero se sube todo como .part, que Forge ignora; los .jar se cambian al final.
    # Nombre temporal simple: put no admite corchetes en el destino, rename si.
    $parte = @{}
    foreach ($n in $subir) { $parte[$n] = "sync-$($parte.Count + 1).part" }
    if ($subir.Count) {
        Invoke-Sftp @($subir | ForEach-Object { "put $(Format-Ruta $locales[$_].FullName) mods/$($parte[$_])" }) | Out-Null
        $partes = Get-ModsRemotos
        foreach ($n in $subir) {
            if ($partes[$parte[$n]] -ne $locales[$n].Length) { throw "$n se subio incompleto; no se cambio ningun mod" }
        }
    }
    # Los antiguos se mueven, no se borran, por si hay que volver atras
    $destino = "mods-retirados/$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    $viejos = @($retirar) + @($subir | Where-Object { $remotos.ContainsKey($_) })
    $cmds = @()
    if ($viejos.Count) { $cmds += '-mkdir mods-retirados', "mkdir $destino" }
    $cmds += @($viejos | ForEach-Object { "rename $(Format-Ruta "mods/$_") $(Format-Ruta "$destino/$_")" })
    $cmds += @($subir | ForEach-Object { "rename mods/$($parte[$_]) $(Format-Ruta "mods/$_")" })
    # Se anota antes de cambiar nada, por si la conexion se corta a medias
    [IO.File]::WriteAllLines($Registro, [string[]]@($propios + $subir | Sort-Object -Unique), $Utf8)
    Invoke-Sftp $cmds | Out-Null

    $final = Get-ModsRemotos
    $mal = @($locales.Keys | Where-Object { $final[$_] -ne $locales[$_].Length }) + @($retirar | Where-Object { $final.ContainsKey($_) })
    if ($mal.Count) { throw "El servidor no quedo igual que la instancia: $($mal -join ', ')" }
}
[IO.File]::WriteAllLines($Registro, [string[]]@($locales.Keys | Sort-Object), $Utf8)

if ($subir.Count -or $retirar.Count) {
    Write-Output "Servidor sincronizado: $($subir.Count) subidos, $($retirar.Count) retirados."
    Write-Output 'REINICIA EL SERVIDOR desde el panel para aplicar los cambios.'
} else { Write-Output "Servidor al dia: $($locales.Count) mods." }
