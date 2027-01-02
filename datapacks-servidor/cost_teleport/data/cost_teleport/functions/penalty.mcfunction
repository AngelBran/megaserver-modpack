# Leer comida y vida (leer NBT de jugador sí está permitido; escribirlo no).
# Escala 1 en Health: trunca el decimal, así que 2.9 de vida se lee como 2.
# El redondeo va hacia el lado seguro (más lentitud, menos daño).
execute store result score @s ct.food run data get entity @s foodLevel
execute store result score @s ct.hp run data get entity @s Health

# 1.20.1 no tiene macros en funciones ($(var), llegaron en 1.20.2), así que
# no se puede meter ct.tier directo en el número de un comando: se rama por
# cada valor posible de tier (0-4, calculado en check.mcfunction a partir de
# ct.dist, el salto real en bloques).

# =====================================================================
# PELDAÑO 1 - Con comida y vida sana: drenaje violento pero breve.
# Se exige vida >= 3 igual que el peldaño 2: Hunger vacía la barra de
# comida, y una barra vacía activa la inanición vanilla, que en dificultad
# Hard sí mata. Sin este requisito, alguien con 1 de comida y 1 de vida
# quedaría muerto indirectamente aunque el datapack nunca lo golpee.
# No existe comando para restar muslitos, así que se fuerza agotamiento
# con Hunger. Nivel 160 (amplificador 159) = 0.005 * 160 = 0.8 de
# agotamiento por tick. Cada segundo de duración = 16.0 de agotamiento =
# 4 puntos de comida (2 muslitos). La duración escala con el tier: de 1s
# (salto de 51-199 bloques) a 5s (800+ bloques) = hasta 20 puntos de hambre.
# AJUSTE: amplificador entre 0 y 255; duración por tier en las líneas de abajo.
# =====================================================================
execute if score @s ct.food matches 1.. if score @s ct.hp matches 3.. if score @s ct.tier matches 0 run effect give @s minecraft:hunger 1 159 true
execute if score @s ct.food matches 1.. if score @s ct.hp matches 3.. if score @s ct.tier matches 1 run effect give @s minecraft:hunger 2 159 true
execute if score @s ct.food matches 1.. if score @s ct.hp matches 3.. if score @s ct.tier matches 2 run effect give @s minecraft:hunger 3 159 true
execute if score @s ct.food matches 1.. if score @s ct.hp matches 3.. if score @s ct.tier matches 3 run effect give @s minecraft:hunger 4 159 true
execute if score @s ct.food matches 1.. if score @s ct.hp matches 3.. if score @s ct.tier matches 4 run effect give @s minecraft:hunger 5 159 true
execute if score @s ct.food matches 1.. if score @s ct.hp matches 3.. run title @s actionbar {"text":"El viaje te ha pasado factura...","color":"gold"}

# =====================================================================
# PELDAÑO 2 - Sin comida pero con vida de sobra: daño escalado por tier.
# Se exige vida >= 3 porque el daño mínimo es 2 puntos: con 2 de vida o
# menos esto sería letal, y el sistema no debe matar nunca. El daño base
# (2 + tier, hasta 6) se recorta siempre a como mucho hp-1 (ct.dmg < ct.hpm1,
# operación de mínimo) para que un salto largo con poca vida nunca mate,
# solo dañe menos de lo que el tier "pediría".
# 'magic' ignora la armadura. Para ignorar también los encantamientos,
# cambia el tipo por minecraft:out_of_world.
# =====================================================================
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. run scoreboard players operation @s ct.dmg = @s ct.tier
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. run scoreboard players add @s ct.dmg 2
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. run scoreboard players operation @s ct.hpm1 = @s ct.hp
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. run scoreboard players remove @s ct.hpm1 1
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. run scoreboard players operation @s ct.dmg < @s ct.hpm1
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. if score @s ct.dmg matches 2 run damage @s 2 minecraft:magic
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. if score @s ct.dmg matches 3 run damage @s 3 minecraft:magic
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. if score @s ct.dmg matches 4 run damage @s 4 minecraft:magic
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. if score @s ct.dmg matches 5 run damage @s 5 minecraft:magic
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. if score @s ct.dmg matches 6 run damage @s 6 minecraft:magic
execute if score @s ct.food matches 0 if score @s ct.hp matches 3.. run title @s actionbar {"text":"Sin fuerzas: el viaje te cuesta sangre","color":"red"}

# =====================================================================
# PELDAÑO 3 - Vida al borde de la muerte: lentitud en vez de daño u hambre,
# tenga o no comida. La vida manda sobre la comida: ni el daño (letal) ni
# el Hunger (que vaciaría la barra y dispararía la inanición vanilla) son
# seguros aquí. Slowness III (amplificador 2) de 5s a 13s según el tier:
# penalización real y no letal.
# AJUSTE: sube el amplificador o la duración por tier para endurecerlo.
# =====================================================================
execute if score @s ct.hp matches ..2 if score @s ct.tier matches 0 run effect give @s minecraft:slowness 5 2 true
execute if score @s ct.hp matches ..2 if score @s ct.tier matches 1 run effect give @s minecraft:slowness 7 2 true
execute if score @s ct.hp matches ..2 if score @s ct.tier matches 2 run effect give @s minecraft:slowness 9 2 true
execute if score @s ct.hp matches ..2 if score @s ct.tier matches 3 run effect give @s minecraft:slowness 11 2 true
execute if score @s ct.hp matches ..2 if score @s ct.tier matches 4 run effect give @s minecraft:slowness 13 2 true
execute if score @s ct.hp matches ..2 run title @s actionbar {"text":"Demasiado débil para viajar: las piernas te fallan","color":"dark_red"}
