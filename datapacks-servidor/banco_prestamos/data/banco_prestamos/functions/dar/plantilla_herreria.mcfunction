# Entrega bp.entrega unidades (1 o mas): de 64 en 64 y luego de 1 en 1, porque sin macros
# /give no acepta un score como cantidad.
scoreboard players set $d bp.m 1
execute if score @s bp.entrega matches 64.. run scoreboard players set $d bp.m 64
execute if score $d bp.m matches 64 run give @s minecraft:netherite_upgrade_smithing_template 64
execute if score $d bp.m matches 1 run give @s minecraft:netherite_upgrade_smithing_template 1
scoreboard players operation @s bp.entrega -= $d bp.m
execute if score @s bp.entrega matches 1.. run function banco_prestamos:dar/plantilla_herreria
