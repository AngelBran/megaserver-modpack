# Calcula el nivel de reputación (bp.repu 1-4) basado en bp.repu_puntos.
# Nivel 1: 0-49 | Nivel 2: 50-149 | Nivel 3: 150-399 | Nivel 4: 400+

scoreboard players set @s bp.repu 1
execute if score @s bp.repu_puntos matches 50..149 run scoreboard players set @s bp.repu 2
execute if score @s bp.repu_puntos matches 150..399 run scoreboard players set @s bp.repu 3
execute if score @s bp.repu_puntos matches 400.. run scoreboard players set @s bp.repu 4

# Credito: deuda maxima en monedas segun el nivel (AJUSTE).
scoreboard players set @s bp.credito 10000
execute if score @s bp.repu matches 2 run scoreboard players set @s bp.credito 15000
execute if score @s bp.repu matches 3 run scoreboard players set @s bp.credito 25000
execute if score @s bp.repu matches 4 run scoreboard players set @s bp.credito 40000
