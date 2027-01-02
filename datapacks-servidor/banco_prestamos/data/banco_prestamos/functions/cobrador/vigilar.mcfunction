# Ejecuta: un deudor con Cobrador activo (as @s at @s), cada tick. Busca las piezas con su mismo
# bp.cob_id (mob + sello), decide el desenlace y las reclama para que no se retiren.
tag @s add bp.actual
execute as @e[tag=bp.parte] if score @s bp.cob_id = @a[tag=bp.actual,limit=1] bp.cob_id run tag @s add bp.mio
tag @s remove bp.actual
tag @e[tag=bp.mio] remove bp.huerfano

scoreboard players add @s bp.cob_perdido 1
execute if entity @e[tag=bp.mio] run scoreboard players set @s bp.cob_perdido 0
execute store result score @s bp.vida run data get entity @s Health

# Desenlace, de menor a mayor prioridad (el ultimo que se cumple gana):
# 3 = escapo: a mas de 64 bloques, en otra dimension, o 5 s sin encontrarlo (AJUSTE: 100).
# 2 = embargo: 5 corazones o menos con el Cobrador cerca.
# 1 = victoria: queda el sello sin su mob. 4 = ya no esta en mora.
scoreboard players set @s bp.cob_res 0
execute if score @s bp.cob_perdido matches 100.. run scoreboard players set @s bp.cob_res 3
execute if entity @e[tag=bp.cobrador,tag=bp.mio] unless entity @e[tag=bp.cobrador,tag=bp.mio,distance=..64] run scoreboard players set @s bp.cob_res 3
execute if score @s bp.vida matches ..10 if entity @e[tag=bp.cobrador,tag=bp.mio,distance=..64] run scoreboard players set @s bp.cob_res 2
execute if entity @e[tag=bp.sello,tag=bp.mio] unless entity @e[tag=bp.cobrador,tag=bp.mio] run scoreboard players set @s bp.cob_res 1
execute if score @s bp.mora matches 0 run scoreboard players set @s bp.cob_res 4
tag @e[tag=bp.mio] remove bp.mio

execute if score @s bp.cob_res matches 1 run function banco_prestamos:cobrador/victoria
execute if score @s bp.cob_res matches 2 run function banco_prestamos:cobrador/embargo
execute if score @s bp.cob_res matches 3 run function banco_prestamos:cobrador/escape
execute if score @s bp.cob_res matches 4 run function banco_prestamos:cobrador/despawn

# Resuelto: sin numero, sus piezas quedan huerfanas y tick las retira.
execute if score @s bp.cob_res matches 1.. run scoreboard players set @s bp.cob_active 0
execute if score @s bp.cob_res matches 1.. run scoreboard players set @s bp.cob_id 0
