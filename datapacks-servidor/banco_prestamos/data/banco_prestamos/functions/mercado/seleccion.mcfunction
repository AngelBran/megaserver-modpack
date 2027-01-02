# Muestra cuanto valdria la seleccion actual. Se llama al cambiarla y al abrir los menus.
scoreboard players operation @s bp.itemv = @s bp.item
scoreboard players operation @s bp.cantv = @s bp.cant
scoreboard players operation $item bp.m = @s bp.item
scoreboard players operation $q bp.m = @s bp.cant
execute if score $q bp.m matches 2401.. run scoreboard players set $q bp.m 2400
execute if score $q bp.m matches ..-1 run scoreboard players set $q bp.m 0
function banco_prestamos:mercado/cargar
execute if score $base bp.m matches 1.. run function banco_prestamos:mercado/cotizar_venta
scoreboard players operation $venta bp.m = $total bp.m
execute if score $base bp.m matches 1.. if score $q bp.m <= $tanda bp.m run function banco_prestamos:mercado/cotizar_compra
execute if score $base bp.m matches 0 run tellraw @s [{"text":"Seleccionado: ningún ítem","color":"gray"}]
execute if score $base bp.m matches 1.. if score $q bp.m <= $tanda bp.m run tellraw @s [{"text":"Seleccionado: ","color":"gray"},{"score":{"name":"$q","objective":"bp.m"},"color":"white"},{"text":" × ","color":"gray"},{"nbt":"nombre","storage":"banco_prestamos:m","color":"white"},{"text":" | Vender: ","color":"gray"},{"score":{"name":"$venta","objective":"bp.m"},"color":"green"},{"text":" | Comprar o pedir: ","color":"gray"},{"score":{"name":"$total","objective":"bp.m"},"color":"yellow"},{"text":" monedas","color":"gray"}]
execute if score $base bp.m matches 1.. if score $q bp.m > $tanda bp.m run tellraw @s [{"text":"Seleccionado: ","color":"gray"},{"score":{"name":"$q","objective":"bp.m"},"color":"white"},{"text":" × ","color":"gray"},{"nbt":"nombre","storage":"banco_prestamos:m","color":"white"},{"text":" | Vender: ","color":"gray"},{"score":{"name":"$venta","objective":"bp.m"},"color":"green"},{"text":" monedas | Máximo para comprar o pedir: ","color":"gray"},{"score":{"name":"$tanda","objective":"bp.m"},"color":"white"}]
