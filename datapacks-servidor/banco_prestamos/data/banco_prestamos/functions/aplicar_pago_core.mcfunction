# Paga $pago monedas del saldo, como maximo lo que haya y lo que se deba. Al volver, $pago es
# lo que realmente se pago. Lo usan el pago manual y el embargo; cada uno da su mensaje.
scoreboard players operation $pago bp.m < @s bp.saldo
scoreboard players operation $pago bp.m < @s bp.deuda
scoreboard players operation @s bp.saldo -= $pago bp.m
scoreboard players operation @s bp.deuda -= $pago bp.m
