# Habilita los triggers cada tick: hace falta re-habilitarlos tras cada uso y para
# quien se acaba de unir (no hay evento de "join" nativo sin macros en 1.20.1).
scoreboard players enable @a bp.item
scoreboard players enable @a bp.cant
scoreboard players enable @a bp.pedir
scoreboard players enable @a bp.pagar
scoreboard players enable @a bp.estado
scoreboard players enable @a bp.mercado
scoreboard players enable @a bp.vender
scoreboard players enable @a bp.comprar
scoreboard players enable @a bp.historial

# Inicializa deuda/mora en 0 la primera vez que se ve al jugador ("add 0" crea la
# entrada sin alterar el valor si ya existía) para que los selectores scores={} de
# abajo puedan compararlas de forma fiable.
scoreboard players add @a bp.deuda 0
scoreboard players add @a bp.item 0
scoreboard players add @a bp.cant 0
scoreboard players add @a bp.itemv 0
scoreboard players add @a bp.cantv 0
scoreboard players add @a bp.saldo 0
scoreboard players add @a bp.credito 0
scoreboard players add @a bp.intacum 0
scoreboard players add @a bp.htotal 0
scoreboard players add @a bp.p1 0
scoreboard players add @a bp.p2 0
scoreboard players add @a bp.p3 0
scoreboard players add @a bp.p4 0
scoreboard players add @a bp.p5 0
scoreboard players add @a bp.p7 0
scoreboard players add @a bp.p8 0
scoreboard players add @a bp.p10 0
scoreboard players add @a bp.p12 0
scoreboard players add @a bp.p13 0
scoreboard players add @a bp.p14 0
scoreboard players add @a bp.p15 0
scoreboard players add @a bp.h1 0
scoreboard players add @a bp.h2 0
scoreboard players add @a bp.h3 0
scoreboard players add @a bp.h4 0
scoreboard players add @a bp.h5 0
scoreboard players add @a bp.h7 0
scoreboard players add @a bp.h8 0
scoreboard players add @a bp.h10 0
scoreboard players add @a bp.h12 0
scoreboard players add @a bp.h13 0
scoreboard players add @a bp.h14 0
scoreboard players add @a bp.h15 0
scoreboard players add @a bp.mora 0
scoreboard players add @a bp.tlimite 0
scoreboard players add @a bp.diainicio 0

# Mismo truco para los auxiliares de cálculo.
scoreboard players add @a bp.repu_puntos 0
scoreboard players add @a bp.repu 0
scoreboard players add @a bp.fc 0
scoreboard players add @a bp.fcred 0
scoreboard players add @a bp.entrega 0
scoreboard players add @a bp.interes 0
scoreboard players add @a bp.interesbase 0
scoreboard players add @a bp.cob_nivel 0
scoreboard players add @a bp.cob_ticks 0
scoreboard players add @a bp.cob_active 0
scoreboard players add @a bp.cob_listo 0
scoreboard players add @a bp.cob_avisado 0
scoreboard players add @a bp.roll_a 0
scoreboard players add @a bp.roll_b 0
scoreboard players add @a bp.mob_pick 0
scoreboard players add @a bp.dist_pick 0
scoreboard players add @a bp.reloj 0
scoreboard players add @a bp.dia 0
scoreboard players add @a bp.cdia 0
scoreboard players add @a bp.resta 0
scoreboard players add @a bp.vida 0
scoreboard players add @a bp.cob_id 0
scoreboard players add @a bp.cob_perdido 0
scoreboard players add @a bp.cob_res 0

# Inicializa el nivel del cobrador a 1 si es 0
scoreboard players add @a[scores={bp.cob_nivel=0}] bp.cob_nivel 1

# Inicializa timer si está en mora, el timer es 0 y todavía no quedó "listo" para
# aparecer (bp.cob_listo=0 evita que esto se re-dispare cada tick mientras se espera
# la próxima mañana, ver más abajo — y no hay cobrador activo)
execute as @a[scores={bp.mora=1..,bp.cob_ticks=0,bp.cob_active=0,bp.cob_listo=0}] run scoreboard players operation @s bp.cob_ticks = $const bp.cob_base

# Si está en mora y no hay cobrador activo, baja el tiempo
scoreboard players remove @a[scores={bp.mora=1..,bp.cob_active=0,bp.cob_ticks=1..}] bp.cob_ticks 1

# Aviso de advertencia un día MC (24000 ticks) antes de que el cobrador esté listo para
# aparecer, una sola vez por cuenta regresiva (bp.cob_avisado se resetea junto con
# bp.cob_ticks en despawn/embargo/victoria).
execute as @a[scores={bp.mora=1..,bp.cob_active=0,bp.cob_avisado=0,bp.cob_ticks=1..24000}] run function banco_prestamos:cobrador/avisar

# AJUSTE: en vez de spawnear apenas se acaba el tiempo (lo que antes lo hacía aparecer
# a cualquier hora, incluida la madrugada, si el jugador no dormía), se marca "listo" una
# sola vez y el spawn real espera a que amanezca (ver más abajo) — así "El Cobrador"
# siempre aparece de mañana, haya dormido el jugador o no.
execute as @a[scores={bp.cob_ticks=..0,bp.mora=1..,bp.cob_active=0,bp.cob_listo=0}] run scoreboard players set @s bp.cob_listo 1

# Hora del día global (0 = amanecer). AJUSTE: rango 0..100 en vez de solo 0 para no
# perder el disparo si algún otro datapack/mod desfasa el tick exacto del amanecer.
execute store result score $const bp.daytime run time query daytime
# No aparece si el jugador tiene 5 corazones o menos (incluye a los derribados de Hardcore
# Revival, con 1 de vida): seria un embargo inmediato sin pelea. Espera otra manana.
execute as @a[scores={bp.cob_listo=1}] store result score @s bp.vida run data get entity @s Health
execute if score $const bp.daytime matches 0..100 as @a[gamemode=!creative,gamemode=!spectator,scores={bp.cob_listo=1,bp.mora=1..,bp.cob_active=0,bp.vida=11..}] run function banco_prestamos:cobrador/spawn

# Cada deudor vigila solo a SU Cobrador (ver cobrador/vigilar). Los que nadie reclama
# (deuda resuelta, deudor desconectado o que escapo) se retiran.
tag @e[tag=bp.parte] add bp.huerfano
execute as @a[scores={bp.cob_active=1}] at @s run function banco_prestamos:cobrador/vigilar
execute as @e[tag=bp.huerfano] at @s run function banco_prestamos:cobrador/retirar

execute as @a run function banco_prestamos:actualizar_repu

# Al cambiar la seleccion, muestra cuanto vale.
execute as @a unless score @s bp.item = @s bp.itemv run function banco_prestamos:mercado/seleccion
execute as @a unless score @s bp.cant = @s bp.cantv run function banco_prestamos:mercado/seleccion

execute as @a[scores={bp.pedir=1..}] run function banco_prestamos:procesar_pedido
execute as @a[scores={bp.vender=1..}] run function banco_prestamos:mercado/vender
execute as @a[scores={bp.comprar=1..}] run function banco_prestamos:mercado/comprar
execute as @a[scores={bp.mercado=1..}] run function banco_prestamos:mercado/menu
execute as @a[scores={bp.historial=1..}] run function banco_prestamos:historial
execute as @a[scores={bp.pagar=1..}] run function banco_prestamos:procesar_pago
execute as @a[scores={bp.estado=1..}] run function banco_prestamos:estado

# Reloj personal de la deuda: 24000 ticks conectado = 1 dia. No usa los dias del mundo
# porque el servidor sigue corriendo cuando el jugador no esta.
scoreboard players add @a[scores={bp.deuda=1..}] bp.reloj 1
execute as @a[scores={bp.deuda=1..,bp.reloj=24000..}] run function banco_prestamos:nuevo_dia

# Reloj del mercado: solo avanza con alguien conectado. 24000 ticks = 20 min.
execute if entity @a run scoreboard players add $mercado bp.m 1
execute if score $mercado bp.m matches 24000.. run function banco_prestamos:mercado/dia
