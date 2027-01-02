# Interes por ciclo sobre la deuda en monedas (AJUSTE: tasanum/tasaden y bp.ciclo en load).
# Beneficio Repu: Nivel 2 (-5% de tasa), Nivel 3 (-10%), Nivel 4 (-20%).
scoreboard players set @s bp.fcred 100
execute if score @s bp.repu matches 2 run scoreboard players set @s bp.fcred 95
execute if score @s bp.repu matches 3 run scoreboard players set @s bp.fcred 90
execute if score @s bp.repu matches 4 run scoreboard players set @s bp.fcred 80

scoreboard players operation @s bp.interes = @s bp.deuda
function banco_prestamos:tasa
# AJUSTE: desde 1000000 deja de crecer, para no desbordar los calculos.
execute if score @s bp.deuda matches 1000000.. run scoreboard players set @s bp.interes 0
scoreboard players operation @s bp.deuda += @s bp.interes
scoreboard players operation @s bp.intacum += @s bp.interes
tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"Interés del ciclo: +","color":"gray"},{"score":{"name":"@s","objective":"bp.interes"},"color":"white"},{"text":" monedas. Deuda total: ","color":"gray"},{"score":{"name":"@s","objective":"bp.deuda"},"color":"white"}]
