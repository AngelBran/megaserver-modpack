# Despawn del Cobrador (cuando se paga la deuda)
# Resetear timer (y flags de "listo"/"avisado" para la próxima cuenta regresiva)
scoreboard players operation @s bp.cob_ticks = $const bp.cob_base
scoreboard players set @s bp.cob_listo 0
scoreboard players set @s bp.cob_avisado 0

tellraw @s {"text":"Tu deuda ha sido saldada. El Cobrador se retira por ahora.","color":"aqua"}
