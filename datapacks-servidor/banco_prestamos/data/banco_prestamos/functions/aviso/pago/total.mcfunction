execute if score $pago bp.m matches ..499 run advancement grant @s only banco_prestamos:aviso/saldado/1
execute if score $pago bp.m matches 500..1999 run advancement grant @s only banco_prestamos:aviso/saldado/2
execute if score $pago bp.m matches 2000..4999 run advancement grant @s only banco_prestamos:aviso/saldado/3
execute if score $pago bp.m matches 5000..9999 run advancement grant @s only banco_prestamos:aviso/saldado/4
execute if score $pago bp.m matches 10000.. run advancement grant @s only banco_prestamos:aviso/saldado/5
advancement revoke @s only banco_prestamos:aviso/saldado/1
advancement revoke @s only banco_prestamos:aviso/saldado/2
advancement revoke @s only banco_prestamos:aviso/saldado/3
advancement revoke @s only banco_prestamos:aviso/saldado/4
advancement revoke @s only banco_prestamos:aviso/saldado/5
