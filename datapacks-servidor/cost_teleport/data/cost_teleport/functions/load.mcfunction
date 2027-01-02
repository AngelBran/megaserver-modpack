# Estado de posición: actual y del tick anterior.
scoreboard objectives add ct.x dummy
scoreboard objectives add ct.y dummy
scoreboard objectives add ct.z dummy
scoreboard objectives add ct.px dummy
scoreboard objectives add ct.py dummy
scoreboard objectives add ct.pz dummy

# Auxiliares de cálculo y control.
scoreboard objectives add ct.d dummy
scoreboard objectives add ct.hit dummy
scoreboard objectives add ct.food dummy
scoreboard objectives add ct.hp dummy

# Distancia real del salto (máximo de los 3 ejes, no solo si cruzó el umbral)
# y el "tier" de escalado que sale de ella. ct.dmg/ct.hpm1 son temporales del
# cálculo de daño en penalty.mcfunction.
scoreboard objectives add ct.dist dummy
scoreboard objectives add ct.abs dummy
scoreboard objectives add ct.tier dummy
scoreboard objectives add ct.dmg dummy
scoreboard objectives add ct.hpm1 dummy

# Constantes para operaciones de escalado (jugador ficticio $const).
# AJUSTE: ct.step = tamaño en bloques de cada tier (200 -> tier 4 a partir de 800).
scoreboard objectives add ct.neg1 dummy
scoreboard objectives add ct.step dummy
scoreboard players set $const ct.neg1 -1
scoreboard players set $const ct.step 200

# Dimensión actual y anterior, para exentar los portales.
scoreboard objectives add ct.dim dummy
scoreboard objectives add ct.pdim dummy

# Ticks de inmunidad mientras una perla del jugador esté en vuelo.
scoreboard objectives add ct.grace dummy

# Ticks de inmunidad tras un cambio de dimensión reciente (portal). Cubre
# reubicaciones que el juego aplica en un tick posterior al cambio de
# dimensión en sí (búsqueda/generación del portal de salida, chunk de
# destino aún cargando), que de otro modo se verían como un salto normal
# ya dentro de la misma dimensión y sí cobrarían.
scoreboard objectives add ct.pgrace dummy

# Hardcore Revival: ticks de inmunidad de quien está derribado o recién rescatado, y
# vida x10 (para distinguir 1.0 de 1.9, que a escala 1 se leen igual).
scoreboard objectives add ct.rgrace dummy
scoreboard objectives add ct.hp10 dummy

# deathCount se incrementa solo al morir: sirve para exentar el respawn.
scoreboard objectives add ct.deaths deathCount

tellraw @a {"text":"[cost_teleport] cargado","color":"gray","italic":true}
