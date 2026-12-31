# Archivos del servidor por SFTP. Las rutas del servidor son relativas a su raiz.
#   .\servidor.ps1 listar [carpeta]
#   .\servidor.ps1 ver    logs/latest.log          (oculta contrasenas y claves)
#   .\servidor.ps1 bajar  config/x.toml [destino]  (por defecto, a la carpeta temporal)
#   .\servidor.ps1 subir  config/x.toml [origen]   (por defecto, el de la instancia)
# subir guarda el anterior como <ruta>.<fecha>.bak. No borra nada ni reinicia el servidor.
param(
    [Parameter(Mandatory)][ValidateSet('listar', 'ver', 'bajar', 'subir')][string]$Accion,
    [string]$Ruta = '.',
    [string]$Local
)
$ErrorActionPreference = 'Stop'
$Instancia = "$env:APPDATA\PrismLauncher\instances\MegaServer 2"
. "$PSScriptRoot\sftp-comun.ps1"

$Ruta = $Ruta.Replace('\', '/') -replace '^(\./|/)+', ''
if (!$Ruta) { $Ruta = '.' }
if ($Ruta -match '["\r\n]' -or $Ruta -match '(^|/)\.\.(/|$)') { throw "Ruta no valida: $Ruta" }
if ($Accion -ne 'listar' -and ($Ruta -eq '.' -or $Ruta.EndsWith('/'))) { throw "Indica un archivo del servidor para '$Accion'" }
$Remoto = Format-Ruta $Ruta

# sftp no usa la carpeta actual de PowerShell: siempre rutas completas
function Get-RutaCompleta([string]$r) { $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($r) }
function Get-Hash([string]$r) { (Get-FileHash -LiteralPath $r -Algorithm SHA256).Hash }

$tmp = Join-Path ([IO.Path]::GetTempPath()) "megaserver-sftp-$([guid]::NewGuid().ToString('N'))"
New-Item -ItemType Directory $tmp | Out-Null
try {
    switch ($Accion) {
        'listar' {
            Invoke-Sftp @("ls -la $Remoto") | Where-Object { $_ -notlike 'sftp>*' }
        }
        'ver' {
            Invoke-Sftp @("get $Remoto $(Format-Ruta "$tmp\f")") | Out-Null
            [IO.File]::ReadAllLines("$tmp\f") | ForEach-Object {
                $_ -replace '(?i)((?:password|passwd|contrasena|secret|token|api[-_. ]?key)[^=:]*[=:]\s*)\S.*$', '$1[oculto]'
            }
        }
        'bajar' {
            if (!$Local) { $Local = Join-Path ([IO.Path]::GetTempPath()) "megaserver\$Ruta" }
            $destino = Get-RutaCompleta $Local
            if (Test-Path -LiteralPath $destino -PathType Container) { $destino = Join-Path $destino (Split-Path $Ruta -Leaf) }
            Invoke-Sftp @("get $Remoto $(Format-Ruta "$tmp\f")") | Out-Null
            New-Item -ItemType Directory -Force (Split-Path $destino) | Out-Null
            Move-Item -LiteralPath "$tmp\f" $destino -Force
            Write-Output "Bajado: $destino"
        }
        'subir' {
            if ($Ruta -match '^mods/.*\.jar$') { throw 'Los mods se suben con sincronizar-servidor' }
            if (!$Local) { $Local = "$Instancia\minecraft\$Ruta" }
            $origen = Get-RutaCompleta $Local
            if (!(Test-Path -LiteralPath $origen -PathType Leaf)) { throw "No existe el archivo local: $origen" }
            # Copia fija, por si el juego cambia el archivo durante la subida
            Copy-Item -LiteralPath $origen "$tmp\nuevo"
            $parte = Format-Ruta "$Ruta.part"
            # Se sube aparte y se vuelve a bajar para compararlo antes de cambiar nada
            $r = Invoke-Sftp @(
                "put $(Format-Ruta "$tmp\nuevo") $parte"
                "get $parte $(Format-Ruta "$tmp\vuelta")"
                "-ls -ln $Remoto"
            )
            if ((Get-Hash "$tmp\nuevo") -ne (Get-Hash "$tmp\vuelta")) { throw "$Ruta se subio incompleto; no se cambio el archivo del servidor" }
            $existe = @($r | Where-Object { $_ -match '^-' -and $_.TrimEnd().EndsWith(" $Ruta") }).Count
            if (!$existe -and !@($r | Where-Object { $_ -notlike 'sftp>*' -and $_ -match 'not found|No such file' }).Count) {
                throw "No se pudo saber si $Ruta ya existe (o es una carpeta); no se cambio. Quedo $Ruta.part en el servidor"
            }
            $cmds = @()
            $copia = "$Ruta.$(Get-Date -Format 'yyyyMMdd-HHmmss').bak"
            if ($existe) { $cmds += "rename $Remoto $(Format-Ruta $copia)" }
            $cmds += "rename $parte $Remoto"
            Invoke-Sftp $cmds | Out-Null
            Write-Output "Subido y verificado: $Ruta"
            if ($existe) { Write-Output "Copia del anterior: $copia" } else { Write-Output 'No habia uno anterior.' }
            Write-Output 'Si el mod no recarga su config, reinicia el servidor desde el panel.'
        }
    }
} finally {
    Remove-Item -LiteralPath $tmp -Recurse -Force
}
