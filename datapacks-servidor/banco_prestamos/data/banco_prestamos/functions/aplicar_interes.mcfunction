# Cobro por ciclo del reloj personal (ver nuevo_dia.mcfunction). El primer cobro llega tras
# un ciclo completo, que es el periodo de gracia.
scoreboard players set @s bp.cdia 0
function banco_prestamos:cobrar_interes

# Cada ciclo que sigue en mora vuelve a costar reputacion.
execute if score @s bp.mora matches 1 run function banco_prestamos:entrar_mora
