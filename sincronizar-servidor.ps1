# Sincroniza por SFTP los mods de la instancia de Prism con el servidor.
#   .\sincronizar-servidor.ps1            aplica los cambios
#   .\sincronizar-servidor.ps1 -Simular   solo muestra lo que haria
# Solo toca la carpeta mods/ del servidor. No reinicia el servidor.
param([switch]$Simular)
$ErrorActionPreference = 'Stop'

# --- CONFIGURACION ---
$Instancia = "$env:APPDATA\PrismLauncher\instances\MegaServer 2"
# Mods solo de cliente: no se suben al servidor
$SoloCliente = @(
    'embeddium-*.jar', 'BridgingMod-*.jar', 'Controlling-*.jar'
    'InventoryProfilesNext-*.jar', 'libIPN-*.jar', 'MouseTweaks-*.jar'
)

# --- NO TOCAR DE AQUI PARA ABAJO ---
. "$PSScriptRoot\sftp-comun.ps1"
$Registro = "$Privado\servidor-mods.txt"   # mods que subio este script
$Mods     = "$Instancia\minecraft\mods"

if (!(Test-Path $Mods)) { throw "No se encontro la carpeta de mods: $Mods" }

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
