# Retira hasta $rest unidades del inventario y suma en $q las que realmente salieron.
scoreboard players set $d bp.m 1
execute if score $rest bp.m matches 64.. run scoreboard players set $d bp.m 64
scoreboard players set $sac bp.m 0
execute if score $d bp.m matches 64 store result score $sac bp.m run clear @s minecraft:netherite_upgrade_smithing_template 64
execute if score $d bp.m matches 1 store result score $sac bp.m run clear @s minecraft:netherite_upgrade_smithing_template 1
scoreboard players operation $q bp.m += $sac bp.m
scoreboard players operation $rest bp.m -= $sac bp.m
execute if score $sac bp.m matches 1.. if score $rest bp.m matches 1.. run function banco_prestamos:mercado/quitar/plantilla_herreria
