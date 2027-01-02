# Vende hasta $rest unidades del item cargado. Salida: $q vendidas y $total monedas, que el
# llamador debe abonar. Si no llega a 1 moneda, devuelve los items y $q queda en 0.
# AJUSTE: 2400 = un inventario lleno; limita el bucle.
execute if score $rest bp.m matches 2401.. run scoreboard players set $rest bp.m 2400
scoreboard players set $q bp.m 0
scoreboard players set $total bp.m 0
scoreboard players set $devuelto bp.m 0
execute if score $item bp.m matches 1 run function banco_prestamos:mercado/quitar/hierro
execute if score $item bp.m matches 2 run function banco_prestamos:mercado/quitar/oro
execute if score $item bp.m matches 3 run function banco_prestamos:mercado/quitar/cobre
execute if score $item bp.m matches 4 run function banco_prestamos:mercado/quitar/redstone
execute if score $item bp.m matches 5 run function banco_prestamos:mercado/quitar/diamante
execute if score $item bp.m matches 6 run function banco_prestamos:mercado/quitar/esmeralda
execute if score $item bp.m matches 7 run function banco_prestamos:mercado/quitar/bola_slime
execute if score $item bp.m matches 8 run function banco_prestamos:mercado/quitar/perla_ender
execute if score $item bp.m matches 9 run function banco_prestamos:mercado/quitar/polvora
execute if score $item bp.m matches 10 run function banco_prestamos:mercado/quitar/hilo
execute if score $item bp.m matches 11 run function banco_prestamos:mercado/quitar/pluma
execute if score $item bp.m matches 12 run function banco_prestamos:mercado/quitar/cuarzo
execute if score $item bp.m matches 13 run function banco_prestamos:mercado/quitar/carbon
execute if score $item bp.m matches 14 run function banco_prestamos:mercado/quitar/netherita
execute if score $item bp.m matches 15 run function banco_prestamos:mercado/quitar/plantilla_herreria
execute if score $item bp.m matches 16 run function banco_prestamos:mercado/quitar/lapislazuli
execute if score $item bp.m matches 17 run function banco_prestamos:mercado/quitar/piedra_luminosa
execute if score $item bp.m matches 18 run function banco_prestamos:mercado/quitar/hueso
execute if score $item bp.m matches 19 run function banco_prestamos:mercado/quitar/trigo
execute if score $item bp.m matches 20 run function banco_prestamos:mercado/quitar/verruga
execute if score $item bp.m matches 21 run function banco_prestamos:mercado/quitar/amatista
execute if score $item bp.m matches 22 run function banco_prestamos:mercado/quitar/cuero
execute if score $item bp.m matches 23 run function banco_prestamos:mercado/quitar/obsidiana
execute if score $item bp.m matches 24 run function banco_prestamos:mercado/quitar/vara_blaze
execute if score $item bp.m matches 25 run function banco_prestamos:mercado/quitar/lagrima_ghast

execute if score $q bp.m matches 1.. run function banco_prestamos:mercado/cotizar_venta
execute if score $q bp.m matches 1.. if score $total bp.m matches ..0 run function banco_prestamos:mercado/devolver
execute if score $q bp.m matches 1.. run function banco_prestamos:mercado/guardar
execute if score $item bp.m matches 1 run scoreboard players operation $i1 bp.vend += $q bp.m
execute if score $item bp.m matches 2 run scoreboard players operation $i2 bp.vend += $q bp.m
execute if score $item bp.m matches 3 run scoreboard players operation $i3 bp.vend += $q bp.m
execute if score $item bp.m matches 4 run scoreboard players operation $i4 bp.vend += $q bp.m
execute if score $item bp.m matches 5 run scoreboard players operation $i5 bp.vend += $q bp.m
execute if score $item bp.m matches 6 run scoreboard players operation $i6 bp.vend += $q bp.m
execute if score $item bp.m matches 7 run scoreboard players operation $i7 bp.vend += $q bp.m
execute if score $item bp.m matches 8 run scoreboard players operation $i8 bp.vend += $q bp.m
execute if score $item bp.m matches 9 run scoreboard players operation $i9 bp.vend += $q bp.m
execute if score $item bp.m matches 10 run scoreboard players operation $i10 bp.vend += $q bp.m
execute if score $item bp.m matches 11 run scoreboard players operation $i11 bp.vend += $q bp.m
execute if score $item bp.m matches 12 run scoreboard players operation $i12 bp.vend += $q bp.m
execute if score $item bp.m matches 13 run scoreboard players operation $i13 bp.vend += $q bp.m
execute if score $item bp.m matches 14 run scoreboard players operation $i14 bp.vend += $q bp.m
execute if score $item bp.m matches 15 run scoreboard players operation $i15 bp.vend += $q bp.m
execute if score $item bp.m matches 16 run scoreboard players operation $i16 bp.vend += $q bp.m
execute if score $item bp.m matches 17 run scoreboard players operation $i17 bp.vend += $q bp.m
execute if score $item bp.m matches 18 run scoreboard players operation $i18 bp.vend += $q bp.m
execute if score $item bp.m matches 19 run scoreboard players operation $i19 bp.vend += $q bp.m
execute if score $item bp.m matches 20 run scoreboard players operation $i20 bp.vend += $q bp.m
execute if score $item bp.m matches 21 run scoreboard players operation $i21 bp.vend += $q bp.m
execute if score $item bp.m matches 22 run scoreboard players operation $i22 bp.vend += $q bp.m
execute if score $item bp.m matches 23 run scoreboard players operation $i23 bp.vend += $q bp.m
execute if score $item bp.m matches 24 run scoreboard players operation $i24 bp.vend += $q bp.m
execute if score $item bp.m matches 25 run scoreboard players operation $i25 bp.vend += $q bp.m
