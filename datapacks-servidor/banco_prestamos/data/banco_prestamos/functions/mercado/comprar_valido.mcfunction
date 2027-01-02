scoreboard players operation @s bp.saldo -= $total bp.m
scoreboard players operation @s bp.entrega = $q bp.m
function banco_prestamos:mercado/entregar
function banco_prestamos:mercado/guardar
tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"Compraste ","color":"green"},{"score":{"name":"$q","objective":"bp.m"},"color":"white"},{"text":" × ","color":"green"},{"nbt":"nombre","storage":"banco_prestamos:m","color":"white"},{"text":" por ","color":"green"},{"score":{"name":"$total","objective":"bp.m"},"color":"white"},{"text":" monedas. Saldo: ","color":"green"},{"score":{"name":"@s","objective":"bp.saldo"},"color":"white"}]
