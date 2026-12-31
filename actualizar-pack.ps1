# Copia mods y configs de la instancia de Prism a este repo en formato packwiz.
#   .\actualizar-pack.ps1             solo prepara los archivos locales
#   .\actualizar-pack.ps1 -Publicar   ademas hace commit y push a GitHub, y sincroniza
#                                     los mods con el servidor
# La instancia solo se lee, nunca se modifica.
param([switch]$Publicar)
$ErrorActionPreference = 'Stop'

# --- CONFIGURACION ---
$Instancia = "$env:APPDATA\PrismLauncher\instances\MegaServer 2"
$PackName  = 'MegaServer 2'
$PackUrl   = 'https://raw.githubusercontent.com/AngelBran/megaserver-modpack/main/pack.toml'

# Nunca se publican: secretos, caches, respaldos y datos personales por mundo
$Excluir = @(
    'config/resourceful-config-web.json'      # contiene una contrasena
    'config/touhou_little_maid/sites/*'       # claves de API
    'config/tgbridge/*'                       # token del bot de Telegram
    'config/backups/*', 'config/*/backups/*', '*.bak', '*.bak.*'
    'config/jeiworldgen-*.dat', 'config/embeddium-fingerprint.json'
    'config/etf_warnings.json', 'config/almostunified/debug.json'
    'config/jei/world/*', 'config/inventoryprofilesnext/*/*'
    '*.DS_Store'
)
# Preferencias personales: se instalan la primera vez y luego no se pisan
$Preservar = @(
    '*-client.toml', '*-client.json', '*-client.jsonc', 'config/jei/*', 'config/jade/*'
    'config/embeddium-*', 'config/inventoryprofilesnext/*', 'config/InventoryHUD/*'
    'config/MouseTweaks.cfg', 'config/emotecraft*', 'config/entity_*_features.json'
    'config/bridgingmod.json', 'config/yacl.json5', 'config/mezz_config/*'
)

# Mods que CurseForge no deja descargar automaticamente (project-id).
# Se enlaza el mismo archivo desde Modrinth, buscandolo por su hash.
$ModsPorModrinth = @(
    '840098'  # loot-bags-plus
    '1261370'  # ohaydens-mob-control
)

# --- NO TOCAR DE AQUI PARA ABAJO ---
$Repo    = $PSScriptRoot
$Mc      = Join-Path $Instancia 'minecraft'
$Packwiz = Join-Path $Repo 'tools\packwiz.exe'
$Utf8    = New-Object System.Text.UTF8Encoding($false)

function Test-Patron([string]$Ruta, [string[]]$Patrones) {
    foreach ($p in $Patrones) { if ($Ruta -like $p) { return $true } }
    return $false
}
function Invoke-Exe([string]$Exe, [string[]]$Argumentos) {
    & $Exe @Argumentos
    if ($LASTEXITCODE -ne 0) { throw "Fallo: $Exe $Argumentos (codigo $LASTEXITCODE)" }
}
# Cambia la descarga de CurseForge por la URL de Modrinth del archivo identico
function Convert-AModrinth([string]$Txt, [string]$Ruta) {
    $nombre = Split-Path $Ruta -Leaf
    $sha1 = (Get-FileHash -LiteralPath $Ruta -Algorithm SHA1).Hash.ToLower()
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    try { $v = Invoke-RestMethod "https://api.modrinth.com/v2/version_file/${sha1}?algorithm=sha1" -UseBasicParsing }
    catch { throw "No se pudo obtener $nombre de Modrinth: $($_.Exception.Message). Si es un 404, esa version no esta en Modrinth: usa en Prism una que si este, o quita su id de `$ModsPorModrinth para que se baje a mano." }
    $f = @($v.files | Where-Object { $_.hashes.sha1 -eq $sha1 })[0]
    if (!$f.url) { throw "Modrinth no devolvio la URL de $nombre" }
    $descarga = "[download]`nurl = `"$($f.url)`"`nhash-format = `"sha512`"`nhash = `"$($f.hashes.sha512)`"`n`n"
    return ($Txt -replace '(?ms)^\[download\].*?(?=^\[|\z)', $descarga.Replace('$', '$$'))
}

if (!(Test-Path "$Mc\mods\.index")) { throw "No se encontro la instancia o sus metadatos: $Mc" }
if (!(Test-Path $Packwiz)) { throw "Falta $Packwiz" }

Push-Location $Repo
try {
    # Reconstruir las carpetas desde cero para que lo borrado tambien desaparezca
    foreach ($d in 'mods', 'resourcepacks', 'shaderpacks', 'config', 'defaultconfigs') {
        if (Test-Path "$Repo\$d") { Remove-Item "$Repo\$d" -Recurse -Force }
    }

    # Mods y packs: metadatos de Prism -> .pw.toml
    foreach ($d in 'mods', 'resourcepacks', 'shaderpacks') {
        $origen = "$Mc\$d"
        if (!(Test-Path $origen)) { continue }
        $conMeta = @{}
        $n = 0
        foreach ($t in @(Get-ChildItem "$origen\.index" -Filter *.toml -ErrorAction SilentlyContinue)) {
            $txt = [IO.File]::ReadAllText($t.FullName)
            if ($txt -notmatch "(?m)^filename = (['""])(.+?)\1\s*$") { throw "Metadatos sin filename: $($t.Name)" }
            $archivo = $Matches[2]
            $ruta = Join-Path $origen $archivo
            # Desactivado (.disabled) o borrado: no va en el pack
            if (!(Test-Path -LiteralPath $ruta)) { Write-Output "Omitido (desactivado): $archivo"; continue }
            if ($txt -match "(?m)^hash = '([0-9a-f]+)'") {
                $hash = $Matches[1]
                if ($txt -match "(?m)^hash-format = '(sha1|sha256|sha512|md5)'") {
                    $real = (Get-FileHash -LiteralPath $ruta -Algorithm $Matches[1]).Hash
                    if ($real -ne $hash) {
                        Write-Warning "$archivo no coincide con sus metadatos; se incluye el archivo completo."
                        continue
                    }
                }
            }
            $conMeta[$archivo] = $true
            # Prism marca como 'server' mods que el cliente tambien necesita
            $txt = $txt -replace "(?m)^side = '(server|)'", "side = 'both'"
            # Prism deja url vacia en CurseForge y packwiz-installer la rechaza
            $txt = $txt -replace "(?m)^url = ''\r?\n", ''
            if ($txt -match '(?m)^project-id = (\d+)\s*$' -and $Matches[1] -in $ModsPorModrinth) {
                $txt = Convert-AModrinth $txt $ruta
                Write-Output "Enlazado desde Modrinth: $archivo"
            }
            New-Item -ItemType Directory -Force "$Repo\$d" | Out-Null
            $base = $t.Name -replace '(\.pw)?\.toml$', ''
            [IO.File]::WriteAllText("$Repo\$d\$base.pw.toml", $txt, $Utf8)
            $n++
        }
        foreach ($f in @(Get-ChildItem $origen -File | Where-Object { $_.Extension -in '.jar', '.zip' })) {
            if ($conMeta[$f.Name]) { continue }
            New-Item -ItemType Directory -Force "$Repo\$d" | Out-Null
            Copy-Item -LiteralPath $f.FullName "$Repo\$d\"
            Write-Output "Sin enlace, se sube el archivo completo: $d/$($f.Name)"
        }
        Write-Output "${d}: $n con enlace"
    }

    # Configs
    foreach ($d in 'config', 'defaultconfigs') {
        $n = 0
        foreach ($f in @(Get-ChildItem "$Mc\$d" -Recurse -File -ErrorAction SilentlyContinue)) {
            $rel = $f.FullName.Substring($Mc.Length + 1).Replace('\', '/')
            if (Test-Patron $rel $Excluir) { continue }
            $dest = Join-Path $Repo $rel
            New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
            Copy-Item -LiteralPath $f.FullName $dest
            $n++
        }
        Write-Output "${d}: $n archivos"
    }

    # pack.toml, con las versiones que tenga la instancia
    $comp  = (Get-Content "$Instancia\mmc-pack.json" -Raw | ConvertFrom-Json).components
    $mcVer = ($comp | Where-Object uid -eq 'net.minecraft').version
    $forge = ($comp | Where-Object uid -eq 'net.minecraftforge').version
    if (!$mcVer -or !$forge) { throw 'No se pudo leer la version de Minecraft o Forge' }
    $version = Get-Date -Format 'yyyy.MM.dd-HHmm'
    $pack = "name = `"$PackName`"`nversion = `"$version`"`npack-format = `"packwiz:1.1.0`"`n`n" +
            "[index]`nfile = `"index.toml`"`nhash-format = `"sha256`"`nhash = `"`"`n`n" +
            "[versions]`nforge = `"$forge`"`nminecraft = `"$mcVer`"`n"
    [IO.File]::WriteAllText("$Repo\pack.toml", $pack, $Utf8)
    if (!(Test-Path "$Repo\index.toml")) { [IO.File]::WriteAllText("$Repo\index.toml", "hash-format = `"sha256`"`n", $Utf8) }
    Invoke-Exe $Packwiz @('refresh')

    # Marcar preferencias personales y recalcular el hash del indice
    $idx = [IO.File]::ReadAllText("$Repo\index.toml")
    $bloques = $idx -split '(?m)(?=^\[\[files\]\])'
    $bloques = foreach ($b in $bloques) {
        if ($b -match '(?m)^file = "(.+?)"' -and (Test-Patron $Matches[1] $Preservar) -and $b -notmatch '(?m)^preserve') {
            $b.TrimEnd() + "`npreserve = true`n`n"
        } else { $b }
    }
    [IO.File]::WriteAllText("$Repo\index.toml", (-join $bloques), $Utf8)
    Invoke-Exe $Packwiz @('refresh')

    # Instancia minima para los amigos
    $zip = "$Repo\server\MegaServer2.zip"
    $tmp = Join-Path $env:TEMP "megaserver-amigos-$PID"
    try {
        New-Item -ItemType Directory -Force "$tmp\minecraft" | Out-Null
        Copy-Item "$Instancia\mmc-pack.json" $tmp
        Copy-Item "$Repo\server\packwiz-installer-bootstrap.jar" "$tmp\minecraft"
        $cfg = "[General]`nConfigVersion=1.3`nInstanceType=OneSix`nname=$PackName`niconKey=default`n" +
               "OverrideCommands=true`nPreLaunchCommand=\`"`$INST_JAVA\`" -jar packwiz-installer-bootstrap.jar $PackUrl`n"
        [IO.File]::WriteAllText("$tmp\instance.cfg", $cfg, $Utf8)
        if (Test-Path $zip) { Remove-Item $zip }
        # Rutas con '/' para que el ZIP tambien se importe bien en Mac y Linux
        Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
        $z = [IO.Compression.ZipFile]::Open($zip, 'Create')
        try {
            foreach ($r in 'instance.cfg', 'mmc-pack.json', 'minecraft/packwiz-installer-bootstrap.jar') {
                [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($z, "$tmp\$($r.Replace('/', '\'))", $r) | Out-Null
            }
        } finally { $z.Dispose() }
    } finally { if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force } }
    Write-Output "Listo. Version $version"

    if ($Publicar) {
        Invoke-Exe git @('add', '-A')
        git diff --cached --quiet -- . ':(exclude)pack.toml'
        if ($LASTEXITCODE -eq 0) {
            Write-Output 'No hay cambios en mods ni configs.'
            Invoke-Exe git @('reset', '-q')
            Invoke-Exe git @('checkout', '--', 'pack.toml')
        } else {
            Invoke-Exe git @('commit', '-q', '-m', "Actualizar modpack $version")
        }
        # Siempre se intenta el push, por si uno anterior fallo
        Invoke-Exe git @('push', '-u', 'origin', 'main')
        Write-Output 'Publicado. GitHub puede tardar unos 5 minutos en servir la version nueva.'
        try { & "$Repo\sincronizar-servidor.ps1" }
        catch { throw "El pack SI se publico, pero el servidor NO se sincronizo: $($_.Exception.Message) Repite con sincronizar-servidor.cmd" }
    }
} finally { Pop-Location }
