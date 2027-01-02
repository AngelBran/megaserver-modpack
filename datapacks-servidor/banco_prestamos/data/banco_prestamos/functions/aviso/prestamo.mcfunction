# Avisa de un prestamo ($item, $q, $total). A los demas conectados, con cifras exactas. A
# Telegram llega por tgbridge, que solo reenvia progresos: se concede uno (con el rango de
# monedas, porque su texto es fijo) y se retira enseguida para poder repetirlo.
tag @s add bp.yo
tellraw @a[tag=!bp.yo] [{"text":"[Banco] ","color":"gold"},{"selector":"@s","color":"white"},{"text":" pidió un préstamo: ","color":"gray"},{"score":{"name":"$q","objective":"bp.m"},"color":"white"},{"text":" × ","color":"gray"},{"nbt":"nombre","storage":"banco_prestamos:m","color":"white"},{"text":" por ","color":"gray"},{"score":{"name":"$total","objective":"bp.m"},"color":"white"},{"text":" monedas.","color":"gray"}]
tag @s remove bp.yo
execute if score $item bp.m matches 1 run function banco_prestamos:aviso/prestamo/hierro
execute if score $item bp.m matches 2 run function banco_prestamos:aviso/prestamo/oro
execute if score $item bp.m matches 3 run function banco_prestamos:aviso/prestamo/cobre
execute if score $item bp.m matches 4 run function banco_prestamos:aviso/prestamo/redstone
execute if score $item bp.m matches 5 run function banco_prestamos:aviso/prestamo/diamante
execute if score $item bp.m matches 7 run function banco_prestamos:aviso/prestamo/bola_slime
execute if score $item bp.m matches 8 run function banco_prestamos:aviso/prestamo/perla_ender
execute if score $item bp.m matches 10 run function banco_prestamos:aviso/prestamo/hilo
execute if score $item bp.m matches 12 run function banco_prestamos:aviso/prestamo/cuarzo
execute if score $item bp.m matches 13 run function banco_prestamos:aviso/prestamo/carbon
execute if score $item bp.m matches 14 run function banco_prestamos:aviso/prestamo/netherita
execute if score $item bp.m matches 15 run function banco_prestamos:aviso/prestamo/plantilla_herreria
