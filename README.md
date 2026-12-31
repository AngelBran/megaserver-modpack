# MegaServer 2 - modpack

Forge 1.20.1. Se actualiza solo al abrir el juego, con [packwiz](https://packwiz.infra.link/).

## Para jugar
1. En Prism Launcher: **Añadir instancia > Importar** y elige `MegaServer2-amigos.zip`.
2. Dale a **Jugar**. La primera vez se descargan todos los mods.
3. El instalador pedirá bajar a mano Loot+ y Mob Control, porque sus autores no permiten la
   descarga automática. Abre los enlaces que muestra y guarda cada archivo en la carpeta que indica.

Si ya tenías una instancia, usa esta nueva y copia tu carpeta `saves` si la necesitas.

## Para publicar cambios
1. Cambia mods o configs en la instancia de Prism y cierra el juego.
2. Ejecuta `publicar-pack.cmd`. Para revisar antes sin subir nada, usa `actualizar-pack.cmd`.

`tools/packwiz.exe` no se sube al repo. Se descarga de
<https://nightly.link/packwiz/packwiz/workflows/go/main>.

Las listas `$Excluir` y `$Preservar` de `actualizar-pack.ps1` controlan qué configs no se
publican y cuáles no se sobrescriben a los jugadores.
