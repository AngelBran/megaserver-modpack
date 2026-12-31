# MegaServer 2 - modpack

Forge 1.20.1. Se actualiza solo al abrir el juego, con [packwiz](https://packwiz.infra.link/).

## Para jugar
1. En Prism Launcher: **Añadir instancia > Importar** y elige `MegaServer2.zip`.
2. Dale a **Jugar**. La primera vez se descargan todos los mods.

El ZIP solo se importa una vez. Hará falta uno nuevo si cambia la versión de Forge o Minecraft.

Si ya tenías una instancia, usa esta nueva y copia tu carpeta `saves` si la necesitas.

## Para publicar cambios
1. Cambia mods o configs en la instancia de Prism y cierra el juego.
2. Ejecuta `publicar-pack.cmd`. Para revisar antes sin subir nada, usa `actualizar-pack.cmd`.
3. Reinicia el servidor desde el panel: `publicar-pack.cmd` también le sincroniza los mods.

Para sincronizar solo el servidor, usa `sincronizar-servidor.cmd`. No sincroniza configs.
Los mods que solo van en el servidor se definen en `mods-servidor/`, un `.pw.toml` por mod.
Para subir una config de la instancia al servidor: `servidor.cmd subir config/archivo.toml`.

`tools/packwiz.exe` no se sube al repo. Se descarga de
<https://nightly.link/packwiz/packwiz/workflows/go/main>.

Las listas `$Excluir` y `$Preservar` de `actualizar-pack.ps1` controlan qué configs no se
publican y cuáles no se sobrescriben a los jugadores.
