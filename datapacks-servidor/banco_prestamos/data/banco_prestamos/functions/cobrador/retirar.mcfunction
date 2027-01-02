# Ejecuta: una pieza (mob o sello) que ningun deudor conectado reclama.
execute if entity @s[tag=bp.cobrador] run particle smoke ~ ~1 ~ 0.5 0.5 0.5 0.1 100 force
tp @s ~ -200 ~
kill @s
