# CATALOGO: la unica tabla de ajuste del mercado. Tras editarla, /reload.
#   bp.base  = precio base de venta, en monedas por unidad
#   bp.pmin / bp.ptope = precio minimo y maximo, en % de la base (segun la rareza)
#   bp.lote  = unidades vendidas que bajan el precio un 1 % de la base (o lo suben, al comprar)
#   bp.tanda = unidades maximas por compra o prestamo
#   bp.prest = 1 si el banco lo presta; 0 si solo se vende y se compra
# El precio actual (bp.nivel) no se toca: /reload no reinicia el mercado.

# 1. Hierro (minecraft:iron_ingot)
scoreboard players set $i1 bp.base 5
scoreboard players set $i1 bp.pmin 40
scoreboard players set $i1 bp.ptope 150
scoreboard players set $i1 bp.lote 64
scoreboard players set $i1 bp.tanda 1024
scoreboard players set $i1 bp.prest 1

# 2. Oro (minecraft:gold_ingot)
scoreboard players set $i2 bp.base 12
scoreboard players set $i2 bp.pmin 40
scoreboard players set $i2 bp.ptope 175
scoreboard players set $i2 bp.lote 32
scoreboard players set $i2 bp.tanda 512
scoreboard players set $i2 bp.prest 1

# 3. Cobre (minecraft:copper_ingot)
scoreboard players set $i3 bp.base 2
scoreboard players set $i3 bp.pmin 40
scoreboard players set $i3 bp.ptope 150
scoreboard players set $i3 bp.lote 64
scoreboard players set $i3 bp.tanda 1024
scoreboard players set $i3 bp.prest 1

# 4. Redstone (minecraft:redstone)
scoreboard players set $i4 bp.base 2
scoreboard players set $i4 bp.pmin 40
scoreboard players set $i4 bp.ptope 150
scoreboard players set $i4 bp.lote 64
scoreboard players set $i4 bp.tanda 1024
scoreboard players set $i4 bp.prest 1

# 5. Diamante (minecraft:diamond)
scoreboard players set $i5 bp.base 100
scoreboard players set $i5 bp.pmin 50
scoreboard players set $i5 bp.ptope 200
scoreboard players set $i5 bp.lote 8
scoreboard players set $i5 bp.tanda 256
scoreboard players set $i5 bp.prest 1

# 6. Esmeralda (minecraft:emerald)
scoreboard players set $i6 bp.base 30
scoreboard players set $i6 bp.pmin 50
scoreboard players set $i6 bp.ptope 200
scoreboard players set $i6 bp.lote 8
scoreboard players set $i6 bp.tanda 256
scoreboard players set $i6 bp.prest 0

# 7. Bola de Slime (minecraft:slime_ball)
scoreboard players set $i7 bp.base 8
scoreboard players set $i7 bp.pmin 40
scoreboard players set $i7 bp.ptope 175
scoreboard players set $i7 bp.lote 32
scoreboard players set $i7 bp.tanda 512
scoreboard players set $i7 bp.prest 1

# 8. Perla de Ender (minecraft:ender_pearl)
scoreboard players set $i8 bp.base 20
scoreboard players set $i8 bp.pmin 50
scoreboard players set $i8 bp.ptope 200
scoreboard players set $i8 bp.lote 8
scoreboard players set $i8 bp.tanda 256
scoreboard players set $i8 bp.prest 1

# 9. Pólvora (minecraft:gunpowder)
scoreboard players set $i9 bp.base 6
scoreboard players set $i9 bp.pmin 40
scoreboard players set $i9 bp.ptope 175
scoreboard players set $i9 bp.lote 32
scoreboard players set $i9 bp.tanda 512
scoreboard players set $i9 bp.prest 0

# 10. Hilo (minecraft:string)
scoreboard players set $i10 bp.base 3
scoreboard players set $i10 bp.pmin 40
scoreboard players set $i10 bp.ptope 150
scoreboard players set $i10 bp.lote 64
scoreboard players set $i10 bp.tanda 1024
scoreboard players set $i10 bp.prest 1

# 11. Pluma (minecraft:feather)
scoreboard players set $i11 bp.base 3
scoreboard players set $i11 bp.pmin 40
scoreboard players set $i11 bp.ptope 150
scoreboard players set $i11 bp.lote 64
scoreboard players set $i11 bp.tanda 1024
scoreboard players set $i11 bp.prest 0

# 12. Cuarzo (minecraft:quartz)
scoreboard players set $i12 bp.base 6
scoreboard players set $i12 bp.pmin 40
scoreboard players set $i12 bp.ptope 175
scoreboard players set $i12 bp.lote 32
scoreboard players set $i12 bp.tanda 512
scoreboard players set $i12 bp.prest 1

# 13. Carbón (minecraft:coal)
scoreboard players set $i13 bp.base 2
scoreboard players set $i13 bp.pmin 40
scoreboard players set $i13 bp.ptope 150
scoreboard players set $i13 bp.lote 64
scoreboard players set $i13 bp.tanda 1024
scoreboard players set $i13 bp.prest 1

# 14. Fragmento de Netherita (minecraft:netherite_scrap)
scoreboard players set $i14 bp.base 400
scoreboard players set $i14 bp.pmin 60
scoreboard players set $i14 bp.ptope 250
scoreboard players set $i14 bp.lote 1
scoreboard players set $i14 bp.tanda 64
scoreboard players set $i14 bp.prest 1

# 15. Plantilla de Netherita (minecraft:netherite_upgrade_smithing_template)
scoreboard players set $i15 bp.base 500
scoreboard players set $i15 bp.pmin 60
scoreboard players set $i15 bp.ptope 130
scoreboard players set $i15 bp.lote 1
scoreboard players set $i15 bp.tanda 4
scoreboard players set $i15 bp.prest 1

# 16. Lapislázuli (minecraft:lapis_lazuli)
scoreboard players set $i16 bp.base 4
scoreboard players set $i16 bp.pmin 40
scoreboard players set $i16 bp.ptope 150
scoreboard players set $i16 bp.lote 64
scoreboard players set $i16 bp.tanda 1024
scoreboard players set $i16 bp.prest 0

# 17. Polvo de Piedra Luminosa (minecraft:glowstone_dust)
scoreboard players set $i17 bp.base 4
scoreboard players set $i17 bp.pmin 40
scoreboard players set $i17 bp.ptope 150
scoreboard players set $i17 bp.lote 64
scoreboard players set $i17 bp.tanda 1024
scoreboard players set $i17 bp.prest 0

# 18. Hueso (minecraft:bone)
scoreboard players set $i18 bp.base 2
scoreboard players set $i18 bp.pmin 40
scoreboard players set $i18 bp.ptope 150
scoreboard players set $i18 bp.lote 64
scoreboard players set $i18 bp.tanda 1024
scoreboard players set $i18 bp.prest 0

# 19. Trigo (minecraft:wheat)
scoreboard players set $i19 bp.base 2
scoreboard players set $i19 bp.pmin 40
scoreboard players set $i19 bp.ptope 150
scoreboard players set $i19 bp.lote 64
scoreboard players set $i19 bp.tanda 1024
scoreboard players set $i19 bp.prest 0

# 20. Verruga del Nether (minecraft:nether_wart)
scoreboard players set $i20 bp.base 3
scoreboard players set $i20 bp.pmin 40
scoreboard players set $i20 bp.ptope 150
scoreboard players set $i20 bp.lote 64
scoreboard players set $i20 bp.tanda 1024
scoreboard players set $i20 bp.prest 0

# 21. Amatista (minecraft:amethyst_shard)
scoreboard players set $i21 bp.base 5
scoreboard players set $i21 bp.pmin 40
scoreboard players set $i21 bp.ptope 175
scoreboard players set $i21 bp.lote 32
scoreboard players set $i21 bp.tanda 512
scoreboard players set $i21 bp.prest 0

# 22. Cuero (minecraft:leather)
scoreboard players set $i22 bp.base 6
scoreboard players set $i22 bp.pmin 40
scoreboard players set $i22 bp.ptope 175
scoreboard players set $i22 bp.lote 32
scoreboard players set $i22 bp.tanda 512
scoreboard players set $i22 bp.prest 0

# 23. Obsidiana (minecraft:obsidian)
scoreboard players set $i23 bp.base 10
scoreboard players set $i23 bp.pmin 40
scoreboard players set $i23 bp.ptope 175
scoreboard players set $i23 bp.lote 32
scoreboard players set $i23 bp.tanda 512
scoreboard players set $i23 bp.prest 0

# 24. Vara de Blaze (minecraft:blaze_rod)
scoreboard players set $i24 bp.base 20
scoreboard players set $i24 bp.pmin 50
scoreboard players set $i24 bp.ptope 200
scoreboard players set $i24 bp.lote 8
scoreboard players set $i24 bp.tanda 256
scoreboard players set $i24 bp.prest 0

# 25. Lágrima de Ghast (minecraft:ghast_tear)
scoreboard players set $i25 bp.base 40
scoreboard players set $i25 bp.pmin 50
scoreboard players set $i25 bp.ptope 200
scoreboard players set $i25 bp.lote 8
scoreboard players set $i25 bp.tanda 256
scoreboard players set $i25 bp.prest 0

function banco_prestamos:mercado/aplicar_catalogo
