# /trigger bp.pedir: recibe los items y queda debiendo su precio de compra en monedas.
scoreboard players set @s bp.pedir 0
scoreboard players operation $item bp.m = @s bp.item
scoreboard players operation $q bp.m = @s bp.cant
function banco_prestamos:mercado/cargar
# $ok: 1 = se puede, 0 = seleccion invalida, 2 = pasa el maximo, 3 = sin credito, 4 = en mora,
# 5 = ese item no se presta
scoreboard players set $ok bp.m 1
execute if score $q bp.m > $tanda bp.m run scoreboard players set $ok bp.m 2
execute if score $q bp.m matches ..0 run scoreboard players set $ok bp.m 0
execute if score $prest bp.m matches 0 run scoreboard players set $ok bp.m 5
execute if score $base bp.m matches 0 run scoreboard players set $ok bp.m 0
execute if score @s bp.mora matches 1 run scoreboard players set $ok bp.m 4
execute if score $ok bp.m matches 1 run function banco_prestamos:mercado/cotizar_compra
scoreboard players operation $libre bp.m = @s bp.credito
scoreboard players operation $libre bp.m -= @s bp.deuda
execute if score $libre bp.m matches ..-1 run scoreboard players set $libre bp.m 0
execute if score $ok bp.m matches 1 if score $total bp.m > $libre bp.m run scoreboard players set $ok bp.m 3
execute if score $ok bp.m matches 0 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"Elige un ítem del catálogo y una cantidad en el menú.","color":"red"}]
execute if score $ok bp.m matches 2 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"El máximo por operación de este ítem es ","color":"red"},{"score":{"name":"$tanda","objective":"bp.m"},"color":"white"}]
execute if score $ok bp.m matches 3 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"No tienes crédito suficiente: cuesta ","color":"red"},{"score":{"name":"$total","objective":"bp.m"},"color":"white"},{"text":" monedas y te quedan ","color":"red"},{"score":{"name":"$libre","objective":"bp.m"},"color":"white"}]
execute if score $ok bp.m matches 4 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"Estás en mora: paga tu deuda antes de pedir otro préstamo.","color":"red"}]
execute if score $ok bp.m matches 5 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"El banco no presta ese ítem. Puedes comprarlo en el mercado.","color":"red"}]
execute if score $ok bp.m matches 1 run function banco_prestamos:pedido_valido
