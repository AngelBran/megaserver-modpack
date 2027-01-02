# Solo para operadores: /execute as <jugador> run function banco_prestamos:reset_player
# Resetea todos los scores del jugador al estado inicial.
scoreboard players set @s bp.deuda 0
scoreboard players set @s bp.mora 0
scoreboard players set @s bp.repu_puntos 0
scoreboard players set @s bp.repu 1
scoreboard players set @s bp.diainicio -1
scoreboard players set @s bp.tlimite -1
scoreboard players set @s bp.tbase 0

# Saldo, registro e historial
scoreboard players set @s bp.saldo 0
scoreboard players set @s bp.htotal 0
scoreboard players set @s bp.p1 0
scoreboard players set @s bp.p2 0
scoreboard players set @s bp.p3 0
scoreboard players set @s bp.p4 0
scoreboard players set @s bp.p5 0
scoreboard players set @s bp.p7 0
scoreboard players set @s bp.p8 0
scoreboard players set @s bp.p10 0
scoreboard players set @s bp.p12 0
scoreboard players set @s bp.p13 0
scoreboard players set @s bp.p14 0
scoreboard players set @s bp.p15 0
scoreboard players set @s bp.intacum 0
scoreboard players set @s bp.h1 0
scoreboard players set @s bp.h2 0
scoreboard players set @s bp.h3 0
scoreboard players set @s bp.h4 0
scoreboard players set @s bp.h5 0
scoreboard players set @s bp.h7 0
scoreboard players set @s bp.h8 0
scoreboard players set @s bp.h10 0
scoreboard players set @s bp.h12 0
scoreboard players set @s bp.h13 0
scoreboard players set @s bp.h14 0
scoreboard players set @s bp.h15 0

# Reloj personal y Cobrador
scoreboard players set @s bp.reloj 0
scoreboard players set @s bp.dia 0
scoreboard players set @s bp.cdia 0
scoreboard players set @s bp.cob_ticks 0
scoreboard players set @s bp.cob_listo 0
scoreboard players set @s bp.cob_avisado 0
scoreboard players set @s bp.cob_active 0
scoreboard players set @s bp.cob_id 0
scoreboard players set @s bp.cob_nivel 1

# Limpiar selecciones
scoreboard players set @s bp.item 0
scoreboard players set @s bp.cant 0

tellraw @s [{"text":"[Banco] Tu cuenta ha sido reseteada por completo.","color":"green"}]
