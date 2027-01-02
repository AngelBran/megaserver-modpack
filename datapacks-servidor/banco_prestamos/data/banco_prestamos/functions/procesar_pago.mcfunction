# /trigger bp.pagar: 1 = con todo el saldo, 2 = tantas monedas como la cantidad elegida,
# 3 = vender la cantidad elegida del item y pagar con eso (lo que sobre queda en el saldo).
scoreboard players operation $modo bp.m = @s bp.pagar
scoreboard players set @s bp.pagar 0
execute if score @s bp.deuda matches ..0 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"No tienes deuda pendiente.","color":"gray"}]
execute if score @s bp.deuda matches 1.. run function banco_prestamos:pago_valido
