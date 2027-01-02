# Unidades necesarias = deuda / precio actual, hacia arriba. Como el precio baja al vender,
# puede faltar un poco: se repite hasta cubrir la deuda o quedarse sin ese item.
function banco_prestamos:mercado/cargar
scoreboard players operation $rest bp.m = @s bp.deuda
execute if score $rest bp.m matches 200001.. run scoreboard players set $rest bp.m 200000
scoreboard players operation $rest bp.m *= $const bp.100
scoreboard players operation $rest bp.m *= $lote bp.m
scoreboard players operation $den bp.m = $base bp.m
scoreboard players operation $den bp.m *= $s bp.m
scoreboard players operation $rest bp.m += $den bp.m
scoreboard players remove $rest bp.m 1
scoreboard players operation $rest bp.m /= $den bp.m
function banco_prestamos:mercado/vender_nucleo
scoreboard players operation @s bp.saldo += $total bp.m
scoreboard players operation $embq bp.m += $q bp.m
scoreboard players operation $embt bp.m += $total bp.m
scoreboard players operation $pago bp.m = $total bp.m
function banco_prestamos:aplicar_pago_core
execute if score @s bp.deuda matches 1.. if score $q bp.m matches 1.. run function banco_prestamos:cobrador/embargar_paso
