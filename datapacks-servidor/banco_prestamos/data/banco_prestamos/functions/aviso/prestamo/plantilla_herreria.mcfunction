execute if score $total bp.m matches ..499 run advancement grant @s only banco_prestamos:aviso/prestamo/plantilla_herreria/1
execute if score $total bp.m matches 500..1999 run advancement grant @s only banco_prestamos:aviso/prestamo/plantilla_herreria/2
execute if score $total bp.m matches 2000..4999 run advancement grant @s only banco_prestamos:aviso/prestamo/plantilla_herreria/3
execute if score $total bp.m matches 5000..9999 run advancement grant @s only banco_prestamos:aviso/prestamo/plantilla_herreria/4
execute if score $total bp.m matches 10000.. run advancement grant @s only banco_prestamos:aviso/prestamo/plantilla_herreria/5
advancement revoke @s only banco_prestamos:aviso/prestamo/plantilla_herreria/1
advancement revoke @s only banco_prestamos:aviso/prestamo/plantilla_herreria/2
advancement revoke @s only banco_prestamos:aviso/prestamo/plantilla_herreria/3
advancement revoke @s only banco_prestamos:aviso/prestamo/plantilla_herreria/4
advancement revoke @s only banco_prestamos:aviso/prestamo/plantilla_herreria/5
