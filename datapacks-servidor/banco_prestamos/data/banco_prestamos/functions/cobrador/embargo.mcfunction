# Embargo del Cobrador
tellraw @s {"text":"¡El Cobrador te ha superado! Procediendo con el embargo de bienes...","color":"dark_red","bold":true}

# Duplicar tiempo de respiro, y resetear flags de "listo"/"avisado"
scoreboard players operation @s bp.cob_ticks = $const bp.cob_base
scoreboard players operation @s bp.cob_ticks *= $const bp.2
scoreboard players set @s bp.cob_listo 0
scoreboard players set @s bp.cob_avisado 0

# Cobrar la deuda con el saldo y con ítems del inventario
function banco_prestamos:cobrador/procesar_embargo
