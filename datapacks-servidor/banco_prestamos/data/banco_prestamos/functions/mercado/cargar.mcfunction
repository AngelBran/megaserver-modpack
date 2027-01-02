# Copia los datos del item $item a los temporales ($base, $lote, $s, ...) y su nombre al
# storage. Si el item no existe, $base queda en 0.
scoreboard players set $base bp.m 0
scoreboard players set $tanda bp.m 0
scoreboard players set $prest bp.m 0
data modify storage banco_prestamos:m nombre set value "ninguno"
execute if score $item bp.m matches 1 run function banco_prestamos:mercado/item/hierro
execute if score $item bp.m matches 2 run function banco_prestamos:mercado/item/oro
execute if score $item bp.m matches 3 run function banco_prestamos:mercado/item/cobre
execute if score $item bp.m matches 4 run function banco_prestamos:mercado/item/redstone
execute if score $item bp.m matches 5 run function banco_prestamos:mercado/item/diamante
execute if score $item bp.m matches 6 run function banco_prestamos:mercado/item/esmeralda
execute if score $item bp.m matches 7 run function banco_prestamos:mercado/item/bola_slime
execute if score $item bp.m matches 8 run function banco_prestamos:mercado/item/perla_ender
execute if score $item bp.m matches 9 run function banco_prestamos:mercado/item/polvora
execute if score $item bp.m matches 10 run function banco_prestamos:mercado/item/hilo
execute if score $item bp.m matches 11 run function banco_prestamos:mercado/item/pluma
execute if score $item bp.m matches 12 run function banco_prestamos:mercado/item/cuarzo
execute if score $item bp.m matches 13 run function banco_prestamos:mercado/item/carbon
execute if score $item bp.m matches 14 run function banco_prestamos:mercado/item/netherita
execute if score $item bp.m matches 15 run function banco_prestamos:mercado/item/plantilla_herreria
execute if score $item bp.m matches 16 run function banco_prestamos:mercado/item/lapislazuli
execute if score $item bp.m matches 17 run function banco_prestamos:mercado/item/piedra_luminosa
execute if score $item bp.m matches 18 run function banco_prestamos:mercado/item/hueso
execute if score $item bp.m matches 19 run function banco_prestamos:mercado/item/trigo
execute if score $item bp.m matches 20 run function banco_prestamos:mercado/item/verruga
execute if score $item bp.m matches 21 run function banco_prestamos:mercado/item/amatista
execute if score $item bp.m matches 22 run function banco_prestamos:mercado/item/cuero
execute if score $item bp.m matches 23 run function banco_prestamos:mercado/item/obsidiana
execute if score $item bp.m matches 24 run function banco_prestamos:mercado/item/vara_blaze
execute if score $item bp.m matches 25 run function banco_prestamos:mercado/item/lagrima_ghast
