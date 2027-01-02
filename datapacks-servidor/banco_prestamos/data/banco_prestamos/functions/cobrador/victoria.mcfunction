# Victoria sobre el Cobrador
scoreboard players add @s bp.cob_nivel 1

# Resetear timer al valor base ($const bp.cob_base), y flags de "listo"/"avisado"
scoreboard players operation @s bp.cob_ticks = $const bp.cob_base
scoreboard players set @s bp.cob_listo 0
scoreboard players set @s bp.cob_avisado 0

tellraw @s {"text":"Has derrotado al Cobrador... por ahora. La próxima vez no será tan fácil.","color":"green"}
