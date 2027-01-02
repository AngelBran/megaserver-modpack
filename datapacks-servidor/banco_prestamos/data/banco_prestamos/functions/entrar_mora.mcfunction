execute unless score @s bp.mora matches 1 run tellraw @s [{"text":"[Banco] ¡Has entrado en MORA! La deuda sigue creciendo.","color":"red","bold":true}]
# Penalización de reputación por entrar en mora.
scoreboard players remove @s bp.repu_puntos 50
execute if score @s bp.repu_puntos matches ..-1 run scoreboard players set @s bp.repu_puntos 0
tellraw @s [{"text":"[Banco] Has entrado en MORA. Reputación reducida (-50).","color":"red"}]

scoreboard players set @s bp.mora 1
