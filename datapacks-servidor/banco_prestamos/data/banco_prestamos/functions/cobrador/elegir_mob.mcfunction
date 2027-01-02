# Elige qué mob usar para "El Cobrador" al azar (pesos iguales dentro del tramo: 1/3,
# 1/3, 1/3), según la DEUDA actual del jugador (bp.deuda) — no según bp.cob_nivel, que
# solo escala dificultad/armadura por victoria y puede quedar corto o largo respecto a
# cuánto debe realmente un deudor de mucho tiempo. AJUSTE: umbrales de tramo (en monedas) y pesos, editables sin tocar la lógica
# de sorteo.
#
# 1.20.1 no tiene /random (agregado en 1.20.2) ni macros para sustituir el mob elegido
# dentro del literal de "summon", así que el sorteo se resuelve con predicados
# random_chance guardados en un score (bp.mob_pick 1/2/3) y luego se ramifica a una
# línea de summon fija por combinación tramo×mob — mismo patrón sin-macros que
# cobrar_interes.mcfunction/penalty.mcfunction.
#
# Los "summon ... ~ ~ ~" de abajo NO re-anclan con "at @s": spawn.mcfunction ya deja la
# posición de ejecución puesta 5-10 bloques frente al jugador (según hacia dónde mira)
# antes de llamar a esta función, para que el Cobrador nunca aparezca pegado a él.

# --- Sorteo 1/3, 1/3, 1/3 dentro del tramo (bp.mob_pick = 1, 2 o 3) ---
execute store success score @s bp.roll_a if predicate banco_prestamos:cobrador/roll_tercio
execute if score @s bp.roll_a matches 0 store success score @s bp.roll_b if predicate banco_prestamos:cobrador/roll_mitad
scoreboard players set @s bp.mob_pick 3
execute if score @s bp.roll_a matches 0 if score @s bp.roll_b matches 1 run scoreboard players set @s bp.mob_pick 2
execute if score @s bp.roll_a matches 1 run scoreboard players set @s bp.mob_pick 1

# --- Tramo bajo: deuda < 5000 monedas. Pillager / Vindicator / Zombie Villager ---
execute if score @s bp.deuda matches ..4999 if score @s bp.mob_pick matches 1 run summon pillager ~ ~ ~ {PersistenceRequired:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}
execute if score @s bp.deuda matches ..4999 if score @s bp.mob_pick matches 2 run summon vindicator ~ ~ ~ {PersistenceRequired:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}
execute if score @s bp.deuda matches ..4999 if score @s bp.mob_pick matches 3 run summon zombie_villager ~ ~ ~ {PersistenceRequired:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}

# --- Tramo medio: 5000-14999 de deuda. Evoker / Husk / Illusioner ---
execute if score @s bp.deuda matches 5000..14999 if score @s bp.mob_pick matches 1 run summon evoker ~ ~ ~ {PersistenceRequired:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}
execute if score @s bp.deuda matches 5000..14999 if score @s bp.mob_pick matches 2 run summon husk ~ ~ ~ {PersistenceRequired:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}
execute if score @s bp.deuda matches 5000..14999 if score @s bp.mob_pick matches 3 run summon illusioner ~ ~ ~ {PersistenceRequired:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}

# --- Tramo alto: deuda >= 15000. Piglin Brute / Wither Skeleton / Ravager ---
# IsImmuneToZombification:1b en el piglin_brute: sin esto, al pasar tiempo en el
# Overworld se convierte en Zombified Piglin (deja de perseguir/pelear).
execute if score @s bp.deuda matches 15000.. if score @s bp.mob_pick matches 1 run summon piglin_brute ~ ~ ~ {PersistenceRequired:1b,IsImmuneToZombification:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}
execute if score @s bp.deuda matches 15000.. if score @s bp.mob_pick matches 2 run summon wither_skeleton ~ ~ ~ {PersistenceRequired:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}
execute if score @s bp.deuda matches 15000.. if score @s bp.mob_pick matches 3 run summon ravager ~ ~ ~ {PersistenceRequired:1b,CustomName:'{"text":"El Cobrador","color":"red","bold":true}',Tags:["bp.cobrador","bp.parte","bp.nuevo"],Passengers:[{id:"minecraft:item_display",Tags:["bp.sello","bp.parte","bp.nuevo"]}],DeathLootTable:"minecraft:empty"}
