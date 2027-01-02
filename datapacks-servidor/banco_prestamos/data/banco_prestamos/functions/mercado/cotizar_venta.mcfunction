# Entrada: item cargado y $q unidades. Salida: $total monedas (redondeo hacia abajo) y $s2
# (precio nuevo). Cada unidad se paga un poco menos que la anterior; las que pasan del precio
# minimo se pagan a ese minimo. Vender de golpe o por partes da lo mismo.
scoreboard players operation $s2 bp.m = $s bp.m
scoreboard players operation $s2 bp.m -= $q bp.m
scoreboard players operation $s2 bp.m > $smin bp.m
scoreboard players operation $q1 bp.m = $s bp.m
scoreboard players operation $q1 bp.m -= $s2 bp.m

scoreboard players operation $sum bp.m = $s bp.m
scoreboard players operation $sum bp.m += $s2 bp.m
scoreboard players operation $sum bp.m *= $q1 bp.m
scoreboard players operation $r bp.m = $q bp.m
scoreboard players operation $r bp.m -= $q1 bp.m
scoreboard players operation $r bp.m *= $s2 bp.m
scoreboard players operation $r bp.m *= $const bp.2
scoreboard players operation $sum bp.m += $r bp.m
scoreboard players operation $sum bp.m *= $base bp.m
scoreboard players operation $den bp.m = $lote bp.m
scoreboard players operation $den bp.m *= $const bp.200
scoreboard players operation $total bp.m = $sum bp.m
scoreboard players operation $total bp.m /= $den bp.m
