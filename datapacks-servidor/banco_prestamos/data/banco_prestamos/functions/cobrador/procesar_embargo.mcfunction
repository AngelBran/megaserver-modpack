# Embargo: primero el saldo; si falta, vende items del inventario a precio de mercado, de mas
# raro a mas comun, y solo los necesarios. Lo que sobre queda en el saldo.
#
# INVARIANTE: solo puede retirar las materias primas del catalogo (mercado/quitar/*). NUNCA
# herramientas, armas ni armadura, ni convertirse en un escaneo generico del inventario.
scoreboard players operation $pago bp.m = @s bp.saldo
function banco_prestamos:aplicar_pago_core
execute if score $pago bp.m matches 1.. run tellraw @s [{"text":"Te embargamos ","color":"gray"},{"score":{"name":"$pago","objective":"bp.m"},"color":"white"},{"text":" monedas de tu saldo.","color":"gray"}]

execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 15
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 14
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 5
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 25
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 6
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 8
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 24
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 2
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 23
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 7
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 9
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 12
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 22
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 21
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 1
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 16
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 17
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 10
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 11
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 20
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 13
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 3
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 4
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 18
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item
execute if score @s bp.deuda matches 1.. run scoreboard players set $item bp.m 19
execute if score @s bp.deuda matches 1.. run function banco_prestamos:cobrador/embargar_item

execute if score @s bp.deuda matches 1.. run tellraw @s [{"text":"No teníamos nada más de valor que embargarte. Sigues debiendo ","color":"gray"},{"score":{"name":"@s","objective":"bp.deuda"},"color":"white"},{"text":" monedas.","color":"gray"}]

# Si el embargo saldo la deuda, cerrar la cuenta igual que un pago manual.
execute if score @s bp.deuda matches 0 run function banco_prestamos:cerrar_cuenta
