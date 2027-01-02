# Avisa de un pago voluntario de $pago monedas. Mismo metodo que aviso/prestamo.
tag @s add bp.yo
tellraw @a[tag=!bp.yo] [{"text":"[Banco] ","color":"gold"},{"selector":"@s","color":"white"},{"text":" pagó ","color":"gray"},{"score":{"name":"$pago","objective":"bp.m"},"color":"white"},{"text":" monedas de su préstamo. Le quedan por pagar: ","color":"gray"},{"score":{"name":"@s","objective":"bp.deuda"},"color":"white"}]
tag @s remove bp.yo
execute if score @s bp.deuda matches 1.. run function banco_prestamos:aviso/pago/parcial
execute if score @s bp.deuda matches 0 run function banco_prestamos:aviso/pago/total
