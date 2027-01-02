scoreboard players set $pago bp.m 0
execute if score $modo bp.m matches 1 run scoreboard players operation $pago bp.m = @s bp.saldo
execute if score $modo bp.m matches 2 run scoreboard players operation $pago bp.m = @s bp.cant
execute if score $modo bp.m matches 3 run scoreboard players set @s bp.vender 1
execute if score $modo bp.m matches 3 run scoreboard players set $total bp.m 0
execute if score $modo bp.m matches 3 run function banco_prestamos:mercado/vender
execute if score $modo bp.m matches 3 run scoreboard players operation $pago bp.m = $total bp.m
execute if score $pago bp.m matches ..-1 run scoreboard players set $pago bp.m 0
function banco_prestamos:aplicar_pago_core
execute if score $pago bp.m matches 1.. run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"Pagaste ","color":"green"},{"score":{"name":"$pago","objective":"bp.m"},"color":"white"},{"text":" monedas. Deuda restante: ","color":"green"},{"score":{"name":"@s","objective":"bp.deuda"},"color":"white"},{"text":". Saldo: ","color":"green"},{"score":{"name":"@s","objective":"bp.saldo"},"color":"white"}]
execute if score $pago bp.m matches 0 unless score $modo bp.m matches 3 run tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"No se pagó nada. Vende ítems para conseguir monedas o revisa la cantidad elegida.","color":"gray"}]
execute if score $pago bp.m matches 1.. run function banco_prestamos:aviso/pago
execute if score @s bp.deuda matches 0 run function banco_prestamos:cerrar_cuenta
