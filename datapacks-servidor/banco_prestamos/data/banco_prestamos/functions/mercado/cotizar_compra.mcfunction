# Igual que cotizar_venta, pero el precio sube y se cobra un 25 % mas (AJUSTE: 5/4),
# redondeando hacia arriba. Sirve para compras y prestamos. Ese 25 % impide ganar monedas
# comprando (o pidiendo prestado) y revendiendo: no lo quites.
scoreboard players operation $s2 bp.m = $s bp.m
scoreboard players operation $s2 bp.m += $q bp.m
scoreboard players operation $s2 bp.m < $smax bp.m
scoreboard players operation $q1 bp.m = $s2 bp.m
scoreboard players operation $q1 bp.m -= $s bp.m

scoreboard players operation $sum bp.m = $s bp.m
scoreboard players operation $sum bp.m += $s2 bp.m
scoreboard players operation $sum bp.m *= $q1 bp.m
scoreboard players operation $r bp.m = $q bp.m
scoreboard players operation $r bp.m -= $q1 bp.m
scoreboard players operation $r bp.m *= $s2 bp.m
scoreboard players operation $r bp.m *= $const bp.2
scoreboard players operation $sum bp.m += $r bp.m
scoreboard players operation $sum bp.m *= $base bp.m
scoreboard players operation $sum bp.m *= $const bp.5
scoreboard players operation $den bp.m = $lote bp.m
scoreboard players operation $den bp.m *= $const bp.800
scoreboard players operation $total bp.m = $sum bp.m
scoreboard players operation $total bp.m += $den bp.m
scoreboard players remove $total bp.m 1
scoreboard players operation $total bp.m /= $den bp.m
