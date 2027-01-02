# --- 1. Envejecer la inmunidad de perla y la de cambio de dimensión ---
execute if score @s ct.grace matches 1.. run scoreboard players remove @s ct.grace 1
execute if score @s ct.pgrace matches 1.. run scoreboard players remove @s ct.pgrace 1
execute if score @s ct.rgrace matches 1.. run scoreboard players remove @s ct.rgrace 1

# --- 1b. Hardcore Revival: derribado, o rescatado hace poco ---
# El mod no expone "KnockedOut" en el NBT mientras se juega (solo lo escribe al
# desconectarse), pero a quien está derribado le activa Glowing y le fija la vida en 1
# cada tick. Cualquiera de las dos señales renueva la inmunidad, que sigue un rato tras
# el rescate (se revive con 1 de vida).
# AJUSTE: 1200 ticks = 60 s de inmunidad después del rescate.
execute store result score @s ct.hp10 run data get entity @s Health 10
execute if score @s ct.hp10 matches ..10 run scoreboard players set @s ct.rgrace 1200
execute if data entity @s {Glowing:1b} run scoreboard players set @s ct.rgrace 1200

# --- 2. Leer posición actual ---
# Escala 1: se trunca a bloques enteros. Precisión de sobra frente a un umbral de 50.
execute store result score @s ct.x run data get entity @s Pos[0]
execute store result score @s ct.y run data get entity @s Pos[1]
execute store result score @s ct.z run data get entity @s Pos[2]

# --- 3. Codificar la dimensión actual como número ---
scoreboard players set @s ct.dim 0
execute if dimension minecraft:the_nether run scoreboard players set @s ct.dim 1
execute if dimension minecraft:the_end run scoreboard players set @s ct.dim 2
# Ad Astra: cada planeta y órbita necesita su número para que el viaje cuente como
# cambio de dimensión y no como teletransporte.
execute if dimension ad_astra:earth_orbit run scoreboard players set @s ct.dim 3
execute if dimension ad_astra:moon run scoreboard players set @s ct.dim 4
execute if dimension ad_astra:moon_orbit run scoreboard players set @s ct.dim 5
execute if dimension ad_astra:mars run scoreboard players set @s ct.dim 6
execute if dimension ad_astra:mars_orbit run scoreboard players set @s ct.dim 7
execute if dimension ad_astra:mercury run scoreboard players set @s ct.dim 8
execute if dimension ad_astra:mercury_orbit run scoreboard players set @s ct.dim 9
execute if dimension ad_astra:venus run scoreboard players set @s ct.dim 10
execute if dimension ad_astra:venus_orbit run scoreboard players set @s ct.dim 11
execute if dimension ad_astra:glacio run scoreboard players set @s ct.dim 12
execute if dimension ad_astra:glacio_orbit run scoreboard players set @s ct.dim 13

# --- 4. Detección: ¿algún eje se movió más de 50 bloques? ---
# De paso se guarda en ct.dist el mayor desplazamiento absoluto entre los 3
# ejes (Chebyshev), para escalar el castigo según qué tan lejos fue el salto
# y no solo si cruzó el umbral.
scoreboard players set @s ct.hit 0
scoreboard players set @s ct.dist 0

# Eje X
scoreboard players operation @s ct.d = @s ct.x
scoreboard players operation @s ct.d -= @s ct.px
execute if score @s ct.d matches 51.. run scoreboard players set @s ct.hit 1
execute if score @s ct.d matches ..-51 run scoreboard players set @s ct.hit 1
scoreboard players operation @s ct.abs = @s ct.d
execute if score @s ct.abs matches ..-1 run scoreboard players operation @s ct.abs *= $const ct.neg1
scoreboard players operation @s ct.dist > @s ct.abs

# Eje Y
scoreboard players operation @s ct.d = @s ct.y
scoreboard players operation @s ct.d -= @s ct.py
execute if score @s ct.d matches 51.. run scoreboard players set @s ct.hit 1
execute if score @s ct.d matches ..-51 run scoreboard players set @s ct.hit 1
scoreboard players operation @s ct.abs = @s ct.d
execute if score @s ct.abs matches ..-1 run scoreboard players operation @s ct.abs *= $const ct.neg1
scoreboard players operation @s ct.dist > @s ct.abs

# Eje Z
scoreboard players operation @s ct.d = @s ct.z
scoreboard players operation @s ct.d -= @s ct.pz
execute if score @s ct.d matches 51.. run scoreboard players set @s ct.hit 1
execute if score @s ct.d matches ..-51 run scoreboard players set @s ct.hit 1
scoreboard players operation @s ct.abs = @s ct.d
execute if score @s ct.abs matches ..-1 run scoreboard players operation @s ct.abs *= $const ct.neg1
scoreboard players operation @s ct.dist > @s ct.abs

# --- 4b. Tier de escalado (0-4) a partir de la distancia real del salto ---
scoreboard players operation @s ct.tier = @s ct.dist
scoreboard players operation @s ct.tier /= $const ct.step
execute if score @s ct.tier matches 5.. run scoreboard players set @s ct.tier 4

# --- 5. Exenciones: cualquiera de ellas cancela la penalización ---
# No hay '/return' en 1.20.1 (llegó en 1.20.2), así que se apaga una bandera
# en vez de salir antes de tiempo.

# Perla de ender en vuelo (o recién impactada).
execute if score @s ct.grace matches 1.. run scoreboard players set @s ct.hit 0

# Derribado o recién rescatado (Hardcore Revival): ni hambre, ni daño, ni lentitud.
execute if score @s ct.rgrace matches 1.. run scoreboard players set @s ct.hit 0

# Planeando con elytra.
execute if data entity @s {FallFlying:1b} run scoreboard players set @s ct.hit 0

# Espectador y creativo.
execute if entity @s[gamemode=spectator] run scoreboard players set @s ct.hit 0
execute if entity @s[gamemode=creative] run scoreboard players set @s ct.hit 0

# Acaba de morir: el respawn es un salto de posición enorme y legítimo.
execute if score @s ct.deaths matches 1.. run scoreboard players set @s ct.hit 0

# Cambió de dimensión (portal), o es su primer tick en el mundo y 'ct.pdim'
# todavía no existe: en ambos casos la comparación falla y se exenta. También
# arranca 'ct.pgrace': algunos destinos (búsqueda/generación del portal de
# salida, chunk de destino cargando) reubican al jugador en un tick
# *posterior* al cambio de dimensión, cuando esta comparación ya no lo
# detecta porque ct.dim ya quedó igual a ct.pdim del tick anterior.
execute unless score @s ct.dim = @s ct.pdim run scoreboard players set @s ct.hit 0
execute unless score @s ct.dim = @s ct.pdim run scoreboard players set @s ct.pgrace 60

# Todavía dentro del grace period de un cambio de dimensión reciente.
execute if score @s ct.pgrace matches 1.. run scoreboard players set @s ct.hit 0

# --- 6. Aplicar ---
scoreboard players set @s ct.deaths 0
execute if score @s ct.hit matches 1 run function cost_teleport:penalty

# --- 7. Guardar estado para el próximo tick ---
scoreboard players operation @s ct.px = @s ct.x
scoreboard players operation @s ct.py = @s ct.y
scoreboard players operation @s ct.pz = @s ct.z
scoreboard players operation @s ct.pdim = @s ct.dim
