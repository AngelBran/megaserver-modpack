# Spawn del Cobrador
scoreboard players set @s bp.cob_active 1
scoreboard players set @s bp.cob_listo 0
scoreboard players set @s bp.cob_avisado 0

# Numero unico que une a este Cobrador con su deudor. No se toca a los de otros jugadores.
scoreboard players add $siguiente bp.cob_id 1
scoreboard players operation @s bp.cob_id = $siguiente bp.cob_id
scoreboard players set @s bp.cob_perdido 0

# Elegir a qué distancia aparece frente al jugador: 5, 7 o 10 bloques (sorteo 1/3-1/3-1/3
# en bp.dist_pick, mismo patrón sin-macros que elegir_mob.mcfunction) para que nunca
# aparezca pegado a él.
execute store success score @s bp.roll_a if predicate banco_prestamos:cobrador/roll_tercio
execute if score @s bp.roll_a matches 0 store success score @s bp.roll_b if predicate banco_prestamos:cobrador/roll_mitad
scoreboard players set @s bp.dist_pick 3
execute if score @s bp.roll_a matches 0 if score @s bp.roll_b matches 1 run scoreboard players set @s bp.dist_pick 2
execute if score @s bp.roll_a matches 1 run scoreboard players set @s bp.dist_pick 1

# Spawn del mob: variedad al azar según el tramo de deuda actual, no según bp.cob_nivel
# (ver elegir_mob.mcfunction). LootTable vacía en todos los casos: derrotarlo no debe
# dar recompensa, es un cobrador de deuda, no un mini-boss por el que valga la pena pelear.
# "at @s rotated ~ 0 positioned ^ ^ ^N" ancla al jugador, nivela la mira (para no
# aparecer bajo tierra/en el aire si el jugador mira arriba/abajo) y desplaza N bloques
# hacia donde mira — elegir_mob.mcfunction ya no re-ancla con "at @s", solo summonea en
# la posición que le llega.
#
# Solo se summonea si la posición es válida (aire en pies y cabeza), para que no aparezca
# dentro de roca y se asfixie cuando el jugador está bajo tierra. Si la distancia sorteada
# cae en bloque sólido, se reintenta con 5, 3 y 2 bloques, y por último en la posición del
# jugador (que siempre es válida). "unless entity @e[tag=bp.nuevo]" sirve de flag de
# éxito: solo el Cobrador recién creado lleva bp.nuevo, y se le quita al final.
execute if score @s bp.dist_pick matches 1 at @s rotated ~ 0 positioned ^ ^ ^5 if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air run function banco_prestamos:cobrador/elegir_mob
execute if score @s bp.dist_pick matches 2 at @s rotated ~ 0 positioned ^ ^ ^7 if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air run function banco_prestamos:cobrador/elegir_mob
execute if score @s bp.dist_pick matches 3 at @s rotated ~ 0 positioned ^ ^ ^10 if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air run function banco_prestamos:cobrador/elegir_mob
execute unless entity @e[tag=bp.nuevo] at @s rotated ~ 0 positioned ^ ^ ^5 if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air run function banco_prestamos:cobrador/elegir_mob
execute unless entity @e[tag=bp.nuevo] at @s rotated ~ 0 positioned ^ ^ ^3 if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air run function banco_prestamos:cobrador/elegir_mob
execute unless entity @e[tag=bp.nuevo] at @s rotated ~ 0 positioned ^ ^ ^2 if block ~ ~ ~ #minecraft:air if block ~ ~1 ~ #minecraft:air run function banco_prestamos:cobrador/elegir_mob
execute unless entity @e[tag=bp.nuevo] at @s run function banco_prestamos:cobrador/elegir_mob

# Vincular el mob y su "sello" al jugador. El sello es un item_display invisible montado en
# el mob: si el mob muere, el sello queda solo y eso confirma la victoria. Si se descargan
# sus chunks, desaparecen los dos y no cuenta como victoria.
scoreboard players operation @e[tag=bp.nuevo] bp.cob_id = @s bp.cob_id

# Escalar dificultad básica según bp.cob_nivel
# Nivel 2: +vida y velocidad
execute if score @s bp.cob_nivel matches 2.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run attribute @s generic.max_health base set 40
execute if score @s bp.cob_nivel matches 2.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run attribute @s generic.movement_speed base set 0.4
# Nivel 3: +daño
execute if score @s bp.cob_nivel matches 3.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run attribute @s generic.attack_damage base set 10
# Nivel 5: set completo de hierro (mobs sin slot de armadura/casco lo ignoran en
# silencio, ej. Ravager — item replace entity no falla, solo no tiene efecto visible)
execute if score @s bp.cob_nivel matches 5.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run item replace entity @s armor.head with iron_helmet
execute if score @s bp.cob_nivel matches 5.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run item replace entity @s armor.chest with iron_chestplate
execute if score @s bp.cob_nivel matches 5.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run item replace entity @s armor.legs with iron_leggings
execute if score @s bp.cob_nivel matches 5.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run item replace entity @s armor.feet with iron_boots
# Nivel 10: set completo de diamante
execute if score @s bp.cob_nivel matches 10.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run item replace entity @s armor.head with diamond_helmet
execute if score @s bp.cob_nivel matches 10.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run item replace entity @s armor.chest with diamond_chestplate
execute if score @s bp.cob_nivel matches 10.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run item replace entity @s armor.legs with diamond_leggings
execute if score @s bp.cob_nivel matches 10.. as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run item replace entity @s armor.feet with diamond_boots

# Sanar al mob tras subirle la vida máxima
execute as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run attribute @s generic.max_health base get
execute as @e[tag=bp.cobrador,tag=bp.nuevo,limit=1] run effect give @s instant_health 1 255 true

tellraw @s {"text":"El Cobrador ha llegado para saldar tu cuenta...","color":"red","bold":true}

tag @e[tag=bp.nuevo] remove bp.nuevo
