# Premia reputación si NO hubo mora y la deuda duró al menos un día de juego: si no, bastaría
# pedir 1 carbón y devolverlo para subir de nivel y tener más crédito.
execute unless score @s bp.mora matches 1 if score @s bp.dia matches 1.. run scoreboard players add @s bp.repu_puntos 10
execute unless score @s bp.mora matches 1 if score @s bp.dia matches 1.. run tellraw @s [{"text":"[Banco] Reputación aumentada (+10).","color":"aqua"}]

scoreboard players set @s bp.diainicio -1
scoreboard players set @s bp.tlimite -1
scoreboard players set @s bp.tbase 0
execute if score @s bp.mora matches 1 run tellraw @s [{"text":"[Banco] Deuda saldada. Sales de mora.","color":"gold"}]
scoreboard players set @s bp.mora 0

# Vacía el registro del préstamo actual; el historial (bp.hN) se conserva.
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
