# Conexion SFTP con el servidor. Lo cargan sincronizar-servidor.ps1 y servidor.ps1;
# por si solo no hace nada.
# Credenciales, fuera del repo: SFTP_HOST, SFTP_PORT, SFTP_USER y SFTP_PASSWORD
$Privado = "$env:USERPROFILE\.megaserver"
$Utf8    = New-Object System.Text.UTF8Encoding($false)
$EnvFile = "$Privado\sftp.env"

if (!(Test-Path $EnvFile)) { throw "Faltan las credenciales: $EnvFile" }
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
    $rutaPrevia = $env:PATH
    try {
        [IO.File]::WriteAllText($lote, (($Comandos -join "`n") + "`n"), $Utf8)
        # askpass.sh usa sed, tr y head de Git; no siempre estan en el PATH
        $env:PATH = "$raiz\usr\bin;$env:PATH"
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
        $env:PATH = $rutaPrevia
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
