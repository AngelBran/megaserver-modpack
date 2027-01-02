# /trigger bp.comprar: compra la cantidad elegida con el saldo.
scoreboard players set @s bp.comprar 0
scoreboard players operation $item bp.m = @s bp.item
scoreboard players operation $q bp.m = @s bp.cant
function banco_prestamos:mercado/cargar
# $ok: 1 = se puede, 0 = seleccion invalida, 2 = pasa el maximo, 3 = no alcanza el saldo
scoreboard players set $ok bp.m 1
execute if score $q bp.m > $tanda bp.m run scoreboard players set $ok bp.m 2
execute if score $q bp.m matches ..0 run scoreboard players set $ok bp.m 0
execute if score $base bp.m matches 0 run scoreboard players set $ok bp.m 0
execute if score $ok bp.m matches 1 run function banco_prestamos:mercado/cotizar_compra
execute if score $ok bp.m matches 1 if score $total bp.m > @s bp.saldo run scoreboard players set $ok bp.m 3
execute if score $ok bp.m matches 0 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"Elige un ítem del catálogo y una cantidad en el menú.","color":"red"}]
execute if score $ok bp.m matches 2 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"El máximo por operación de este ítem es ","color":"red"},{"score":{"name":"$tanda","objective":"bp.m"},"color":"white"}]
execute if score $ok bp.m matches 3 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"No te alcanza: cuesta ","color":"red"},{"score":{"name":"$total","objective":"bp.m"},"color":"white"},{"text":" monedas y tienes ","color":"red"},{"score":{"name":"@s","objective":"bp.saldo"},"color":"white"}]
execute if score $ok bp.m matches 1 run function banco_prestamos:mercado/comprar_valido
