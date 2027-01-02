# /trigger bp.vender (1 = la cantidad elegida, 2 = todo lo que lleve de ese item).
scoreboard players operation $item bp.m = @s bp.item
scoreboard players operation $rest bp.m = @s bp.cant
execute if score @s bp.vender matches 2 run scoreboard players set $rest bp.m 2400
scoreboard players set @s bp.vender 0
function banco_prestamos:mercado/cargar
scoreboard players set $ok bp.m 1
execute if score $base bp.m matches 0 run scoreboard players set $ok bp.m 0
execute if score $rest bp.m matches ..0 run scoreboard players set $ok bp.m 0
execute if score $ok bp.m matches 0 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"Elige un ítem del catálogo y una cantidad en el menú.","color":"red"}]
execute if score $ok bp.m matches 1 run function banco_prestamos:mercado/vender_valido
