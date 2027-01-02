# El deudor se alejo, cambio de dimension o se desconecto: no es victoria ni sube de nivel, y
# el Cobrador vuelve en la mitad del tiempo normal.
scoreboard players operation @s bp.cob_ticks = $const bp.cob_base
scoreboard players operation @s bp.cob_ticks /= $const bp.2
scoreboard players set @s bp.cob_listo 0
scoreboard players set @s bp.cob_avisado 0

tellraw @s {"text":"Has escapado del Cobrador, pero sigue buscándote. Volverá antes de lo normal.","color":"yellow"}
