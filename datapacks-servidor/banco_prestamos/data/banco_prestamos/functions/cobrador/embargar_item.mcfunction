# Embarga del item $item lo necesario para cubrir la deuda.
scoreboard players set $embq bp.m 0
scoreboard players set $embt bp.m 0
function banco_prestamos:cobrador/embargar_paso
execute if score $embq bp.m matches 1.. run tellraw @s [{"text":"Te embargamos ","color":"gray"},{"score":{"name":"$embq","objective":"bp.m"},"color":"white"},{"text":" × ","color":"gray"},{"nbt":"nombre","storage":"banco_prestamos:m","color":"white"},{"text":" (","color":"gray"},{"score":{"name":"$embt","objective":"bp.m"},"color":"white"},{"text":" monedas).","color":"gray"}]
