# Primera vez que pide (deuda en 0): arranca su reloj personal desde cero.
execute if score @s bp.deuda matches 0 run scoreboard players set @s bp.reloj 0
execute if score @s bp.deuda matches 0 run scoreboard players set @s bp.dia 0
execute if score @s bp.deuda matches 0 run scoreboard players set @s bp.cdia 0
execute if score @s bp.deuda matches 0 run scoreboard players set @s bp.diainicio 0

scoreboard players operation @s bp.deuda += $total bp.m

# T_base: 1 a 3 ciclos segun la deuda en monedas (AJUSTE: bp.escala; con ese valor ya son 3),
# convertido a dias multiplicando por bp.ciclo.
scoreboard players operation @s bp.tbase = @s bp.deuda
scoreboard players operation @s bp.tbase *= $const bp.2
scoreboard players operation @s bp.tbase /= $const bp.escala
scoreboard players add @s bp.tbase 1
execute if score @s bp.tbase matches 4.. run scoreboard players set @s bp.tbase 3
scoreboard players operation @s bp.tbase *= $const bp.ciclo

# T_límite = día_inicio + gracia(10) + (tbase * FactorCrédito).
# FC: 1.0 (10), 1.2 (12), 1.5 (15), 2.0 (20). Escala x10 para aritmética entera.
scoreboard players set @s bp.fc 10
execute if score @s bp.repu matches 2 run scoreboard players set @s bp.fc 12
execute if score @s bp.repu matches 3 run scoreboard players set @s bp.fc 15
execute if score @s bp.repu matches 4 run scoreboard players set @s bp.fc 20

scoreboard players operation @s bp.tbase *= @s bp.fc
scoreboard players operation @s bp.tbase /= $const bp.10

scoreboard players operation @s bp.tlimite = @s bp.diainicio
scoreboard players operation @s bp.tlimite += $const bp.gracia
scoreboard players operation @s bp.tlimite += @s bp.tbase
scoreboard players operation @s bp.resta = @s bp.tlimite
scoreboard players operation @s bp.resta -= @s bp.dia

tellraw @s [{"text":"[Banco] ","color":"gold"},{"text":"Préstamo entregado: ","color":"green"},{"score":{"name":"$q","objective":"bp.m"},"color":"white"},{"text":" × ","color":"green"},{"nbt":"nombre","storage":"banco_prestamos:m","color":"white"},{"text":" por ","color":"green"},{"score":{"name":"$total","objective":"bp.m"},"color":"white"},{"text":" monedas. Deuda total: ","color":"green"},{"score":{"name":"@s","objective":"bp.deuda"},"color":"white"},{"text":". Vence en ","color":"green"},{"score":{"name":"@s","objective":"bp.resta"},"color":"white"},{"text":" días de juego (20 min conectado cada uno).","color":"green"}]
