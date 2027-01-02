# CLAUDE.md

Modpack **MegaServer 2** (Minecraft 1.20.1, Forge) en formato [packwiz](https://packwiz.infra.link/).
Los amigos lo instalan con Prism Launcher y se actualiza solo al darle a "Jugar".

## Cómo funciona

```
Instancia de Prism  --actualizar-pack.ps1-->  este repo  --push-->  GitHub (raw)  --packwiz-installer-->  amigos
```

- **La fuente de verdad es la instancia**, no este repo:
  `%APPDATA%\PrismLauncher\instances\MegaServer 2`. El script solo la lee.
- Los amigos leen `https://raw.githubusercontent.com/AngelBran/megaserver-modpack/main/pack.toml`.
  Todo push a `main` les llega en unos 5 minutos (caché de GitHub). No hay entorno de pruebas.

## Comandos

| Comando | Qué hace |
|---|---|
| `actualizar-pack.cmd` | Regenera el pack y el ZIP de amigos, sin subir nada |
| `publicar-pack.cmd` | Lo anterior, más commit y push a `main`, y sincroniza los mods del servidor |
| `sincronizar-servidor.cmd [-Simular]` | Solo sincroniza los mods del servidor (`-Simular`: no cambia nada) |
| `servidor.cmd <accion> [ruta] [destino]` | Usa el SFTP del servidor: `listar`, `ver`, `bajar`, `subir` |
| `powershell -NoProfile -ExecutionPolicy Bypass -File actualizar-pack.ps1 [-Publicar]` | Igual, sin el `pause` final |

`publicar-pack` hace `git add -A`: sube cualquier archivo no ignorado que haya en el repo.

## Archivos

- **Generados, no editar a mano** (se borran y recrean en cada ejecución): `mods/`, `config/`,
  `defaultconfigs/`, `resourcepacks/`, `shaderpacks/`, `pack.toml`, `server/MegaServer2.zip`.
  `index.toml` lo mantiene `packwiz refresh`. Para cambiar un mod o config, hazlo en la instancia.
- **Editables:** `mods-servidor/`, `actualizar-pack.ps1`, `sincronizar-servidor.ps1`, `servidor.ps1`, `sftp-comun.ps1`, los `.cmd`, `README.md`, `.packwizignore`, `.gitignore`.
- **Fuera de git:** `tools/packwiz.exe` (se descarga de
  <https://nightly.link/packwiz/packwiz/workflows/go/main>) y los ZIP de `server/`.
- Los archivos nuevos en la raíz que no sean del juego deben añadirse a `.packwizignore`; si no,
  se instalan en la carpeta de Minecraft de los amigos.

## Configuración en `actualizar-pack.ps1`

- `$Excluir`: configs que nunca se publican (secretos, cachés, backups, datos por mundo).
- `$Preservar`: preferencias personales. Se instalan una vez y no se vuelven a sobrescribir.
- `$ModsPorModrinth`: project-id de CurseForge de los mods sin descarga automática (Loot+ y Mob
  Control). El script busca el mismo archivo en Modrinth por su hash y enlaza esa URL. Si esa
  versión no está en Modrinth, el script se detiene sin publicar.

## Servidor

- PebbleHost, Forge 1.20.1 con Java 17. El panel instala su propia versión de Forge (47.4.32).
- `sincronizar-servidor.ps1` sube por SFTP los mods de la instancia, salvo los de `$SoloCliente`. Un mod
  nuevo que sea solo de cliente hay que añadirlo ahí. Si el cliente dice que falta un mod en el
  servidor, quítalo de ahí (pasó con Searchables e InventoryHUD).
- Los mods retirados o reemplazados se mueven a `mods-retirados/` en el servidor. Los `.jar` que no subió
  el script no se tocan. Las configs no se sincronizan, y el reinicio es manual.
- **Para cualquier otra cosa por SFTP usa `servidor.ps1`; no escribas comandos `sftp` a mano.** Ejemplo:
  `powershell -NoProfile -ExecutionPolicy Bypass -File servidor.ps1 subir config/mobcontrol.toml`
  - Las rutas del servidor son relativas a su raíz. `subir` toma el archivo de la instancia si no das
    otro origen (`subir <ruta> <archivo local>`), deja el anterior como `<ruta>.<fecha>.bak` y verifica el hash.
  - No sube `.jar` a `mods/` (eso es de `sincronizar-servidor`) ni borra nada.
  - Una ejecución a la vez: el hosting corta las conexiones seguidas, y el script ya reintenta solo.
- Credenciales y registro en `%USERPROFILE%\.megaserver`, fuera del repo. No las muestres ni las copies aquí.
- `files-server/` es la copia local de la primera instalación; no se actualiza sola.
- **Mods solo de servidor:** un `.pw.toml` por mod en `mods-servidor/` (`filename`, `url`, `hash-format` y
  `hash`). No van en la instancia ni les llegan a los amigos (`.packwizignore`); los sube `sincronizar-servidor.ps1`. Para actualizar uno, cambia
  esos datos por los de la versión nueva; para quitarlo, borra el archivo. Luego, `sincronizar-servidor`.
  Comprueba que sus dependencias estén en el pack o también en esa carpeta.
- **Datapacks del servidor:** las fuentes van en `datapacks-servidor/<nombre>/` (no llegan a los amigos). Se suben como ZIP, con
  `pack.mcmeta` en la raíz, usando `servidor.ps1 subir world/datapacks/<nombre>.zip <zip local>`, y luego `/reload`. `cost_teleport`
  difiere del de `satisminecraft-datapacks`: exime a los derribados de Hardcore Revival y los viajes de Ad Astra.
  `banco_prestamos` también: plazos por tiempo conectado (no por días del mundo), la deuda es en monedas (saldo virtual) y hay un
  Cobrador por deudor. Precios y rarezas: `mercado/catalogo.mcfunction` (tras editarlo, `/reload`; los precios actuales se conservan).
  No quites el 25 % extra de `mercado/cotizar_compra`: evita ganar monedas comprando y revendiendo.
  Avisos a Telegram: tgbridge no reenvía `tellraw`, solo progresos; por eso `aviso/` concede y retira uno (texto fijo, con rango de monedas).
  Reiniciar una cuenta (operador): `/execute as <jugador> run function banco_prestamos:reset_player`.
- `tgbridge` va en la instancia y en el pack: sin el, el cliente marca el servidor con una X roja. Guarda el token del bot de Telegram en `config/tgbridge/config.yml`, solo en el servidor. No lo
  copies al repo ni lo muestres.

## Reglas

- **El repo es público.** Antes de publicar configs de un mod nuevo, comprueba que no tengan
  contraseñas ni claves de API. `config/resourceful-config-web.json` contiene una contraseña y
  `config/touhou_little_maid/sites/` está pensada para claves de API: deben seguir en `$Excluir`.
- No subas al repo los `.jar` de `$ModsPorModrinth`: sus autores limitan la distribución.
- No quites `* -text` de `.gitattributes`: convertir saltos de línea rompe los hashes de packwiz.
- Los commits usan el correo noreply de GitHub, configurado solo en este repo. No lo cambies.
- Guarda el `.ps1` en ASCII (sin tildes): Windows PowerShell 5.1 lee mal UTF-8 sin BOM.
- No pruebes los mods (ni arranques el servidor en local) antes de subirlos al servidor: de eso ya se
  encarga el usuario.

## Detalles que no son obvios

- Prism marca como `side = 'server'` mods que el cliente también necesita, y packwiz-installer se
  los saltaría. El script los pasa a `both`.
- Prism escribe `url = ''` en los mods de CurseForge y packwiz-installer falla con eso. El script
  elimina la línea.
- Un `.jar` sin metadatos, o que no coincide con su hash, se sube completo al repo (hoy solo
  `kotlinforforge`). Revisa el aviso del script antes de publicar.
- Los mods desactivados en Prism (`.jar.disabled`) no entran en el pack.
- Si cambia la versión de Forge o Minecraft, hay que volver a pasar el ZIP a los amigos.

## Cómo probar un cambio del script

1. Ejecuta `actualizar-pack.ps1` sin `-Publicar`.
2. Sirve el pack en local: `tools\packwiz.exe serve --refresh=false -p 18080`.
3. Descomprime el ZIP de amigos en una carpeta temporal vacía y, dentro de `minecraft`, ejecuta con Java 17:
   `java -jar packwiz-installer-bootstrap.jar -g http://localhost:18080/pack.toml`
4. Debe terminar con `Finished successfully!`, y los `.jar` deben ser idénticos a los de la instancia.

## Proyecto relacionado

`..\satisminecraft-datapacks`: datapacks y scripts de backup/restore de **otra** instancia
(`1.20.1(1)`). No conectes esos scripts a MegaServer 2 sin cambiar antes sus rutas.
