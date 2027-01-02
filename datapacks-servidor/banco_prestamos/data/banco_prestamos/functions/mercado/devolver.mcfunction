# La venta valia menos de 1 moneda: se devuelven los items.
scoreboard players operation @s bp.entrega = $q bp.m
function banco_prestamos:mercado/entregar
scoreboard players set $q bp.m 0
scoreboard players set $devuelto bp.m 1
