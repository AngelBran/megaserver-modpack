# Paso un dia en el reloj personal de este deudor.
scoreboard players set @s bp.reloj 0
scoreboard players add @s bp.dia 1
scoreboard players add @s bp.cdia 1

# Mora: se revisa a diario para entrar justo al vencer el plazo.
execute if score @s bp.mora matches 0 if score @s bp.dia > @s bp.tlimite run function banco_prestamos:entrar_mora

execute if score @s bp.cdia >= $const bp.ciclo run function banco_prestamos:aplicar_interes
