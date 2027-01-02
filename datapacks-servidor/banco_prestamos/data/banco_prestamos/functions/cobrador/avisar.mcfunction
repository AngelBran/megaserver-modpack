# Aviso de advertencia ~1 día MC antes de que El Cobrador esté listo para aparecer
# (disparado desde tick.mcfunction cuando bp.cob_ticks cae a 24000 o menos). Solo
# avisa, no cambia ningún estado de la deuda/mora.
scoreboard players set @s bp.cob_avisado 1

tellraw @s [{"text":"[Banco de Prestamos] ","color":"gray"},{"text":"El Cobrador viene a buscarte mañana por la mañana. Salda tu deuda o prepárate para pelear.","color":"red","bold":true}]
