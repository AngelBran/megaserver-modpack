scoreboard players operation @s bp.entrega = $q bp.m
function banco_prestamos:mercado/entregar
function banco_prestamos:mercado/guardar

# Registro de lo pedido: prestamo actual (bp.pN) e historial permanente (bp.hN).
execute if score $item bp.m matches 1 run scoreboard players operation @s bp.p1 += $q bp.m
execute if score $item bp.m matches 2 run scoreboard players operation @s bp.p2 += $q bp.m
execute if score $item bp.m matches 3 run scoreboard players operation @s bp.p3 += $q bp.m
execute if score $item bp.m matches 4 run scoreboard players operation @s bp.p4 += $q bp.m
execute if score $item bp.m matches 5 run scoreboard players operation @s bp.p5 += $q bp.m
execute if score $item bp.m matches 7 run scoreboard players operation @s bp.p7 += $q bp.m
execute if score $item bp.m matches 8 run scoreboard players operation @s bp.p8 += $q bp.m
execute if score $item bp.m matches 10 run scoreboard players operation @s bp.p10 += $q bp.m
execute if score $item bp.m matches 12 run scoreboard players operation @s bp.p12 += $q bp.m
execute if score $item bp.m matches 13 run scoreboard players operation @s bp.p13 += $q bp.m
execute if score $item bp.m matches 14 run scoreboard players operation @s bp.p14 += $q bp.m
execute if score $item bp.m matches 15 run scoreboard players operation @s bp.p15 += $q bp.m
execute if score $item bp.m matches 1 run scoreboard players operation @s bp.h1 += $q bp.m
execute if score $item bp.m matches 2 run scoreboard players operation @s bp.h2 += $q bp.m
execute if score $item bp.m matches 3 run scoreboard players operation @s bp.h3 += $q bp.m
execute if score $item bp.m matches 4 run scoreboard players operation @s bp.h4 += $q bp.m
execute if score $item bp.m matches 5 run scoreboard players operation @s bp.h5 += $q bp.m
execute if score $item bp.m matches 7 run scoreboard players operation @s bp.h7 += $q bp.m
execute if score $item bp.m matches 8 run scoreboard players operation @s bp.h8 += $q bp.m
execute if score $item bp.m matches 10 run scoreboard players operation @s bp.h10 += $q bp.m
execute if score $item bp.m matches 12 run scoreboard players operation @s bp.h12 += $q bp.m
execute if score $item bp.m matches 13 run scoreboard players operation @s bp.h13 += $q bp.m
execute if score $item bp.m matches 14 run scoreboard players operation @s bp.h14 += $q bp.m
execute if score $item bp.m matches 15 run scoreboard players operation @s bp.h15 += $q bp.m
scoreboard players operation @s bp.htotal += $total bp.m

function banco_prestamos:registrar_deuda
function banco_prestamos:aviso/prestamo
