# Aplica la tasa de interés (AJUSTE: tasanum/tasaden en load.mcfunction, 5/100 = 5% por
# ciclo) y el descuento de reputación (bp.fcred, calculado por cobrar_interes.mcfunction)
# sobre bp.interes, redondeando hacia arriba a mínimo 1 solo si había deuda de partida
# (bp.interesbase) — así un ítem sin deuda no genera interés falso de 1.
scoreboard players operation @s bp.interesbase = @s bp.interes
scoreboard players operation @s bp.interes *= $const bp.tasanum
scoreboard players operation @s bp.interes *= @s bp.fcred
scoreboard players operation @s bp.interes /= $const bp.tasaden
scoreboard players operation @s bp.interes /= $const bp.tasaden
execute if score @s bp.interesbase matches 1.. if score @s bp.interes matches ..0 run scoreboard players set @s bp.interes 1
execute if score @s bp.interesbase matches ..0 run scoreboard players set @s bp.interes 0
