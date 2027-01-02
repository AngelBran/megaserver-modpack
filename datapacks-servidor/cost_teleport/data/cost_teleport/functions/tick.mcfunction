# Toda perla en vuelo renueva la inmunidad de quien la lanzó.
# 'on origin' cambia el ejecutor al que disparó el proyectil (1.19.4+).
# 40 ticks = 2 s de margen: la perla desaparece el mismo tick en que
# teletransporta, así que la inmunidad debe sobrevivir a la perla.
execute as @e[type=minecraft:ender_pearl] on origin run scoreboard players set @s ct.grace 40

# Un pase por jugador conectado. 'at @s' es imprescindible: 'as' por sí solo
# cambia el ejecutor pero no el ancla de posición/dimensión, y check.mcfunction
# usa 'execute if dimension' para detectar portales, que evalúa la dimensión
# de esa ancla — sin 'at @s' siempre evaluaba la dimensión de este tick tag
# (la del mundo, nunca cambia), así que el cambio de dimensión nunca se
# detectaba y la exención de portal no se disparaba jamás.
execute as @a at @s run function cost_teleport:check
