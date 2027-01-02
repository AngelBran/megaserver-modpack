# bp.nivel guarda el precio como (% de la base) x lote, para que una venta pequena tambien
# cuente: 1 unidad vendida = -1. Precio = base x nivel / lote / 100 monedas.

# 1. Hierro: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i1 bp.nivel = $i1 bp.nivel run scoreboard players operation $i1 bp.lotev = $i1 bp.lote
execute unless score $i1 bp.nivel = $i1 bp.nivel run scoreboard players set $i1 bp.vend 0
execute unless score $i1 bp.nivel = $i1 bp.nivel run scoreboard players operation $nuevo bp.m = $i1 bp.lote
execute unless score $i1 bp.nivel = $i1 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i1 bp.nivel = $i1 bp.nivel run scoreboard players operation $i1 bp.nivel = $nuevo bp.m
scoreboard players operation $i1 bp.nivel *= $i1 bp.lote
scoreboard players operation $i1 bp.nivel /= $i1 bp.lotev
scoreboard players operation $i1 bp.lotev = $i1 bp.lote
scoreboard players operation $i1 bp.smin = $i1 bp.pmin
scoreboard players operation $i1 bp.smin *= $i1 bp.lote
scoreboard players operation $i1 bp.smax = $i1 bp.ptope
scoreboard players operation $i1 bp.smax *= $i1 bp.lote
scoreboard players operation $i1 bp.nivel > $i1 bp.smin
scoreboard players operation $i1 bp.nivel < $i1 bp.smax

# 2. Oro: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i2 bp.nivel = $i2 bp.nivel run scoreboard players operation $i2 bp.lotev = $i2 bp.lote
execute unless score $i2 bp.nivel = $i2 bp.nivel run scoreboard players set $i2 bp.vend 0
execute unless score $i2 bp.nivel = $i2 bp.nivel run scoreboard players operation $nuevo bp.m = $i2 bp.lote
execute unless score $i2 bp.nivel = $i2 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i2 bp.nivel = $i2 bp.nivel run scoreboard players operation $i2 bp.nivel = $nuevo bp.m
scoreboard players operation $i2 bp.nivel *= $i2 bp.lote
scoreboard players operation $i2 bp.nivel /= $i2 bp.lotev
scoreboard players operation $i2 bp.lotev = $i2 bp.lote
scoreboard players operation $i2 bp.smin = $i2 bp.pmin
scoreboard players operation $i2 bp.smin *= $i2 bp.lote
scoreboard players operation $i2 bp.smax = $i2 bp.ptope
scoreboard players operation $i2 bp.smax *= $i2 bp.lote
scoreboard players operation $i2 bp.nivel > $i2 bp.smin
scoreboard players operation $i2 bp.nivel < $i2 bp.smax

# 3. Cobre: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i3 bp.nivel = $i3 bp.nivel run scoreboard players operation $i3 bp.lotev = $i3 bp.lote
execute unless score $i3 bp.nivel = $i3 bp.nivel run scoreboard players set $i3 bp.vend 0
execute unless score $i3 bp.nivel = $i3 bp.nivel run scoreboard players operation $nuevo bp.m = $i3 bp.lote
execute unless score $i3 bp.nivel = $i3 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i3 bp.nivel = $i3 bp.nivel run scoreboard players operation $i3 bp.nivel = $nuevo bp.m
scoreboard players operation $i3 bp.nivel *= $i3 bp.lote
scoreboard players operation $i3 bp.nivel /= $i3 bp.lotev
scoreboard players operation $i3 bp.lotev = $i3 bp.lote
scoreboard players operation $i3 bp.smin = $i3 bp.pmin
scoreboard players operation $i3 bp.smin *= $i3 bp.lote
scoreboard players operation $i3 bp.smax = $i3 bp.ptope
scoreboard players operation $i3 bp.smax *= $i3 bp.lote
scoreboard players operation $i3 bp.nivel > $i3 bp.smin
scoreboard players operation $i3 bp.nivel < $i3 bp.smax

# 4. Redstone: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i4 bp.nivel = $i4 bp.nivel run scoreboard players operation $i4 bp.lotev = $i4 bp.lote
execute unless score $i4 bp.nivel = $i4 bp.nivel run scoreboard players set $i4 bp.vend 0
execute unless score $i4 bp.nivel = $i4 bp.nivel run scoreboard players operation $nuevo bp.m = $i4 bp.lote
execute unless score $i4 bp.nivel = $i4 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i4 bp.nivel = $i4 bp.nivel run scoreboard players operation $i4 bp.nivel = $nuevo bp.m
scoreboard players operation $i4 bp.nivel *= $i4 bp.lote
scoreboard players operation $i4 bp.nivel /= $i4 bp.lotev
scoreboard players operation $i4 bp.lotev = $i4 bp.lote
scoreboard players operation $i4 bp.smin = $i4 bp.pmin
scoreboard players operation $i4 bp.smin *= $i4 bp.lote
scoreboard players operation $i4 bp.smax = $i4 bp.ptope
scoreboard players operation $i4 bp.smax *= $i4 bp.lote
scoreboard players operation $i4 bp.nivel > $i4 bp.smin
scoreboard players operation $i4 bp.nivel < $i4 bp.smax

# 5. Diamante: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i5 bp.nivel = $i5 bp.nivel run scoreboard players operation $i5 bp.lotev = $i5 bp.lote
execute unless score $i5 bp.nivel = $i5 bp.nivel run scoreboard players set $i5 bp.vend 0
execute unless score $i5 bp.nivel = $i5 bp.nivel run scoreboard players operation $nuevo bp.m = $i5 bp.lote
execute unless score $i5 bp.nivel = $i5 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i5 bp.nivel = $i5 bp.nivel run scoreboard players operation $i5 bp.nivel = $nuevo bp.m
scoreboard players operation $i5 bp.nivel *= $i5 bp.lote
scoreboard players operation $i5 bp.nivel /= $i5 bp.lotev
scoreboard players operation $i5 bp.lotev = $i5 bp.lote
scoreboard players operation $i5 bp.smin = $i5 bp.pmin
scoreboard players operation $i5 bp.smin *= $i5 bp.lote
scoreboard players operation $i5 bp.smax = $i5 bp.ptope
scoreboard players operation $i5 bp.smax *= $i5 bp.lote
scoreboard players operation $i5 bp.nivel > $i5 bp.smin
scoreboard players operation $i5 bp.nivel < $i5 bp.smax

# 6. Esmeralda: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i6 bp.nivel = $i6 bp.nivel run scoreboard players operation $i6 bp.lotev = $i6 bp.lote
execute unless score $i6 bp.nivel = $i6 bp.nivel run scoreboard players set $i6 bp.vend 0
execute unless score $i6 bp.nivel = $i6 bp.nivel run scoreboard players operation $nuevo bp.m = $i6 bp.lote
execute unless score $i6 bp.nivel = $i6 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i6 bp.nivel = $i6 bp.nivel run scoreboard players operation $i6 bp.nivel = $nuevo bp.m
scoreboard players operation $i6 bp.nivel *= $i6 bp.lote
scoreboard players operation $i6 bp.nivel /= $i6 bp.lotev
scoreboard players operation $i6 bp.lotev = $i6 bp.lote
scoreboard players operation $i6 bp.smin = $i6 bp.pmin
scoreboard players operation $i6 bp.smin *= $i6 bp.lote
scoreboard players operation $i6 bp.smax = $i6 bp.ptope
scoreboard players operation $i6 bp.smax *= $i6 bp.lote
scoreboard players operation $i6 bp.nivel > $i6 bp.smin
scoreboard players operation $i6 bp.nivel < $i6 bp.smax

# 7. Bola de Slime: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i7 bp.nivel = $i7 bp.nivel run scoreboard players operation $i7 bp.lotev = $i7 bp.lote
execute unless score $i7 bp.nivel = $i7 bp.nivel run scoreboard players set $i7 bp.vend 0
execute unless score $i7 bp.nivel = $i7 bp.nivel run scoreboard players operation $nuevo bp.m = $i7 bp.lote
execute unless score $i7 bp.nivel = $i7 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i7 bp.nivel = $i7 bp.nivel run scoreboard players operation $i7 bp.nivel = $nuevo bp.m
scoreboard players operation $i7 bp.nivel *= $i7 bp.lote
scoreboard players operation $i7 bp.nivel /= $i7 bp.lotev
scoreboard players operation $i7 bp.lotev = $i7 bp.lote
scoreboard players operation $i7 bp.smin = $i7 bp.pmin
scoreboard players operation $i7 bp.smin *= $i7 bp.lote
scoreboard players operation $i7 bp.smax = $i7 bp.ptope
scoreboard players operation $i7 bp.smax *= $i7 bp.lote
scoreboard players operation $i7 bp.nivel > $i7 bp.smin
scoreboard players operation $i7 bp.nivel < $i7 bp.smax

# 8. Perla de Ender: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i8 bp.nivel = $i8 bp.nivel run scoreboard players operation $i8 bp.lotev = $i8 bp.lote
execute unless score $i8 bp.nivel = $i8 bp.nivel run scoreboard players set $i8 bp.vend 0
execute unless score $i8 bp.nivel = $i8 bp.nivel run scoreboard players operation $nuevo bp.m = $i8 bp.lote
execute unless score $i8 bp.nivel = $i8 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i8 bp.nivel = $i8 bp.nivel run scoreboard players operation $i8 bp.nivel = $nuevo bp.m
scoreboard players operation $i8 bp.nivel *= $i8 bp.lote
scoreboard players operation $i8 bp.nivel /= $i8 bp.lotev
scoreboard players operation $i8 bp.lotev = $i8 bp.lote
scoreboard players operation $i8 bp.smin = $i8 bp.pmin
scoreboard players operation $i8 bp.smin *= $i8 bp.lote
scoreboard players operation $i8 bp.smax = $i8 bp.ptope
scoreboard players operation $i8 bp.smax *= $i8 bp.lote
scoreboard players operation $i8 bp.nivel > $i8 bp.smin
scoreboard players operation $i8 bp.nivel < $i8 bp.smax

# 9. Pólvora: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i9 bp.nivel = $i9 bp.nivel run scoreboard players operation $i9 bp.lotev = $i9 bp.lote
execute unless score $i9 bp.nivel = $i9 bp.nivel run scoreboard players set $i9 bp.vend 0
execute unless score $i9 bp.nivel = $i9 bp.nivel run scoreboard players operation $nuevo bp.m = $i9 bp.lote
execute unless score $i9 bp.nivel = $i9 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i9 bp.nivel = $i9 bp.nivel run scoreboard players operation $i9 bp.nivel = $nuevo bp.m
scoreboard players operation $i9 bp.nivel *= $i9 bp.lote
scoreboard players operation $i9 bp.nivel /= $i9 bp.lotev
scoreboard players operation $i9 bp.lotev = $i9 bp.lote
scoreboard players operation $i9 bp.smin = $i9 bp.pmin
scoreboard players operation $i9 bp.smin *= $i9 bp.lote
scoreboard players operation $i9 bp.smax = $i9 bp.ptope
scoreboard players operation $i9 bp.smax *= $i9 bp.lote
scoreboard players operation $i9 bp.nivel > $i9 bp.smin
scoreboard players operation $i9 bp.nivel < $i9 bp.smax

# 10. Hilo: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i10 bp.nivel = $i10 bp.nivel run scoreboard players operation $i10 bp.lotev = $i10 bp.lote
execute unless score $i10 bp.nivel = $i10 bp.nivel run scoreboard players set $i10 bp.vend 0
execute unless score $i10 bp.nivel = $i10 bp.nivel run scoreboard players operation $nuevo bp.m = $i10 bp.lote
execute unless score $i10 bp.nivel = $i10 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i10 bp.nivel = $i10 bp.nivel run scoreboard players operation $i10 bp.nivel = $nuevo bp.m
scoreboard players operation $i10 bp.nivel *= $i10 bp.lote
scoreboard players operation $i10 bp.nivel /= $i10 bp.lotev
scoreboard players operation $i10 bp.lotev = $i10 bp.lote
scoreboard players operation $i10 bp.smin = $i10 bp.pmin
scoreboard players operation $i10 bp.smin *= $i10 bp.lote
scoreboard players operation $i10 bp.smax = $i10 bp.ptope
scoreboard players operation $i10 bp.smax *= $i10 bp.lote
scoreboard players operation $i10 bp.nivel > $i10 bp.smin
scoreboard players operation $i10 bp.nivel < $i10 bp.smax

# 11. Pluma: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i11 bp.nivel = $i11 bp.nivel run scoreboard players operation $i11 bp.lotev = $i11 bp.lote
execute unless score $i11 bp.nivel = $i11 bp.nivel run scoreboard players set $i11 bp.vend 0
execute unless score $i11 bp.nivel = $i11 bp.nivel run scoreboard players operation $nuevo bp.m = $i11 bp.lote
execute unless score $i11 bp.nivel = $i11 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i11 bp.nivel = $i11 bp.nivel run scoreboard players operation $i11 bp.nivel = $nuevo bp.m
scoreboard players operation $i11 bp.nivel *= $i11 bp.lote
scoreboard players operation $i11 bp.nivel /= $i11 bp.lotev
scoreboard players operation $i11 bp.lotev = $i11 bp.lote
scoreboard players operation $i11 bp.smin = $i11 bp.pmin
scoreboard players operation $i11 bp.smin *= $i11 bp.lote
scoreboard players operation $i11 bp.smax = $i11 bp.ptope
scoreboard players operation $i11 bp.smax *= $i11 bp.lote
scoreboard players operation $i11 bp.nivel > $i11 bp.smin
scoreboard players operation $i11 bp.nivel < $i11 bp.smax

# 12. Cuarzo: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i12 bp.nivel = $i12 bp.nivel run scoreboard players operation $i12 bp.lotev = $i12 bp.lote
execute unless score $i12 bp.nivel = $i12 bp.nivel run scoreboard players set $i12 bp.vend 0
execute unless score $i12 bp.nivel = $i12 bp.nivel run scoreboard players operation $nuevo bp.m = $i12 bp.lote
execute unless score $i12 bp.nivel = $i12 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i12 bp.nivel = $i12 bp.nivel run scoreboard players operation $i12 bp.nivel = $nuevo bp.m
scoreboard players operation $i12 bp.nivel *= $i12 bp.lote
scoreboard players operation $i12 bp.nivel /= $i12 bp.lotev
scoreboard players operation $i12 bp.lotev = $i12 bp.lote
scoreboard players operation $i12 bp.smin = $i12 bp.pmin
scoreboard players operation $i12 bp.smin *= $i12 bp.lote
scoreboard players operation $i12 bp.smax = $i12 bp.ptope
scoreboard players operation $i12 bp.smax *= $i12 bp.lote
scoreboard players operation $i12 bp.nivel > $i12 bp.smin
scoreboard players operation $i12 bp.nivel < $i12 bp.smax

# 13. Carbón: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i13 bp.nivel = $i13 bp.nivel run scoreboard players operation $i13 bp.lotev = $i13 bp.lote
execute unless score $i13 bp.nivel = $i13 bp.nivel run scoreboard players set $i13 bp.vend 0
execute unless score $i13 bp.nivel = $i13 bp.nivel run scoreboard players operation $nuevo bp.m = $i13 bp.lote
execute unless score $i13 bp.nivel = $i13 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i13 bp.nivel = $i13 bp.nivel run scoreboard players operation $i13 bp.nivel = $nuevo bp.m
scoreboard players operation $i13 bp.nivel *= $i13 bp.lote
scoreboard players operation $i13 bp.nivel /= $i13 bp.lotev
scoreboard players operation $i13 bp.lotev = $i13 bp.lote
scoreboard players operation $i13 bp.smin = $i13 bp.pmin
scoreboard players operation $i13 bp.smin *= $i13 bp.lote
scoreboard players operation $i13 bp.smax = $i13 bp.ptope
scoreboard players operation $i13 bp.smax *= $i13 bp.lote
scoreboard players operation $i13 bp.nivel > $i13 bp.smin
scoreboard players operation $i13 bp.nivel < $i13 bp.smax

# 14. Fragmento de Netherita: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i14 bp.nivel = $i14 bp.nivel run scoreboard players operation $i14 bp.lotev = $i14 bp.lote
execute unless score $i14 bp.nivel = $i14 bp.nivel run scoreboard players set $i14 bp.vend 0
execute unless score $i14 bp.nivel = $i14 bp.nivel run scoreboard players operation $nuevo bp.m = $i14 bp.lote
execute unless score $i14 bp.nivel = $i14 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i14 bp.nivel = $i14 bp.nivel run scoreboard players operation $i14 bp.nivel = $nuevo bp.m
scoreboard players operation $i14 bp.nivel *= $i14 bp.lote
scoreboard players operation $i14 bp.nivel /= $i14 bp.lotev
scoreboard players operation $i14 bp.lotev = $i14 bp.lote
scoreboard players operation $i14 bp.smin = $i14 bp.pmin
scoreboard players operation $i14 bp.smin *= $i14 bp.lote
scoreboard players operation $i14 bp.smax = $i14 bp.ptope
scoreboard players operation $i14 bp.smax *= $i14 bp.lote
scoreboard players operation $i14 bp.nivel > $i14 bp.smin
scoreboard players operation $i14 bp.nivel < $i14 bp.smax

# 15. Plantilla de Netherita: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i15 bp.nivel = $i15 bp.nivel run scoreboard players operation $i15 bp.lotev = $i15 bp.lote
execute unless score $i15 bp.nivel = $i15 bp.nivel run scoreboard players set $i15 bp.vend 0
execute unless score $i15 bp.nivel = $i15 bp.nivel run scoreboard players operation $nuevo bp.m = $i15 bp.lote
execute unless score $i15 bp.nivel = $i15 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i15 bp.nivel = $i15 bp.nivel run scoreboard players operation $i15 bp.nivel = $nuevo bp.m
scoreboard players operation $i15 bp.nivel *= $i15 bp.lote
scoreboard players operation $i15 bp.nivel /= $i15 bp.lotev
scoreboard players operation $i15 bp.lotev = $i15 bp.lote
scoreboard players operation $i15 bp.smin = $i15 bp.pmin
scoreboard players operation $i15 bp.smin *= $i15 bp.lote
scoreboard players operation $i15 bp.smax = $i15 bp.ptope
scoreboard players operation $i15 bp.smax *= $i15 bp.lote
scoreboard players operation $i15 bp.nivel > $i15 bp.smin
scoreboard players operation $i15 bp.nivel < $i15 bp.smax

# 16. Lapislázuli: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i16 bp.nivel = $i16 bp.nivel run scoreboard players operation $i16 bp.lotev = $i16 bp.lote
execute unless score $i16 bp.nivel = $i16 bp.nivel run scoreboard players set $i16 bp.vend 0
execute unless score $i16 bp.nivel = $i16 bp.nivel run scoreboard players operation $nuevo bp.m = $i16 bp.lote
execute unless score $i16 bp.nivel = $i16 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i16 bp.nivel = $i16 bp.nivel run scoreboard players operation $i16 bp.nivel = $nuevo bp.m
scoreboard players operation $i16 bp.nivel *= $i16 bp.lote
scoreboard players operation $i16 bp.nivel /= $i16 bp.lotev
scoreboard players operation $i16 bp.lotev = $i16 bp.lote
scoreboard players operation $i16 bp.smin = $i16 bp.pmin
scoreboard players operation $i16 bp.smin *= $i16 bp.lote
scoreboard players operation $i16 bp.smax = $i16 bp.ptope
scoreboard players operation $i16 bp.smax *= $i16 bp.lote
scoreboard players operation $i16 bp.nivel > $i16 bp.smin
scoreboard players operation $i16 bp.nivel < $i16 bp.smax

# 17. Polvo de Piedra Luminosa: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i17 bp.nivel = $i17 bp.nivel run scoreboard players operation $i17 bp.lotev = $i17 bp.lote
execute unless score $i17 bp.nivel = $i17 bp.nivel run scoreboard players set $i17 bp.vend 0
execute unless score $i17 bp.nivel = $i17 bp.nivel run scoreboard players operation $nuevo bp.m = $i17 bp.lote
execute unless score $i17 bp.nivel = $i17 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i17 bp.nivel = $i17 bp.nivel run scoreboard players operation $i17 bp.nivel = $nuevo bp.m
scoreboard players operation $i17 bp.nivel *= $i17 bp.lote
scoreboard players operation $i17 bp.nivel /= $i17 bp.lotev
scoreboard players operation $i17 bp.lotev = $i17 bp.lote
scoreboard players operation $i17 bp.smin = $i17 bp.pmin
scoreboard players operation $i17 bp.smin *= $i17 bp.lote
scoreboard players operation $i17 bp.smax = $i17 bp.ptope
scoreboard players operation $i17 bp.smax *= $i17 bp.lote
scoreboard players operation $i17 bp.nivel > $i17 bp.smin
scoreboard players operation $i17 bp.nivel < $i17 bp.smax

# 18. Hueso: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i18 bp.nivel = $i18 bp.nivel run scoreboard players operation $i18 bp.lotev = $i18 bp.lote
execute unless score $i18 bp.nivel = $i18 bp.nivel run scoreboard players set $i18 bp.vend 0
execute unless score $i18 bp.nivel = $i18 bp.nivel run scoreboard players operation $nuevo bp.m = $i18 bp.lote
execute unless score $i18 bp.nivel = $i18 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i18 bp.nivel = $i18 bp.nivel run scoreboard players operation $i18 bp.nivel = $nuevo bp.m
scoreboard players operation $i18 bp.nivel *= $i18 bp.lote
scoreboard players operation $i18 bp.nivel /= $i18 bp.lotev
scoreboard players operation $i18 bp.lotev = $i18 bp.lote
scoreboard players operation $i18 bp.smin = $i18 bp.pmin
scoreboard players operation $i18 bp.smin *= $i18 bp.lote
scoreboard players operation $i18 bp.smax = $i18 bp.ptope
scoreboard players operation $i18 bp.smax *= $i18 bp.lote
scoreboard players operation $i18 bp.nivel > $i18 bp.smin
scoreboard players operation $i18 bp.nivel < $i18 bp.smax

# 19. Trigo: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i19 bp.nivel = $i19 bp.nivel run scoreboard players operation $i19 bp.lotev = $i19 bp.lote
execute unless score $i19 bp.nivel = $i19 bp.nivel run scoreboard players set $i19 bp.vend 0
execute unless score $i19 bp.nivel = $i19 bp.nivel run scoreboard players operation $nuevo bp.m = $i19 bp.lote
execute unless score $i19 bp.nivel = $i19 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i19 bp.nivel = $i19 bp.nivel run scoreboard players operation $i19 bp.nivel = $nuevo bp.m
scoreboard players operation $i19 bp.nivel *= $i19 bp.lote
scoreboard players operation $i19 bp.nivel /= $i19 bp.lotev
scoreboard players operation $i19 bp.lotev = $i19 bp.lote
scoreboard players operation $i19 bp.smin = $i19 bp.pmin
scoreboard players operation $i19 bp.smin *= $i19 bp.lote
scoreboard players operation $i19 bp.smax = $i19 bp.ptope
scoreboard players operation $i19 bp.smax *= $i19 bp.lote
scoreboard players operation $i19 bp.nivel > $i19 bp.smin
scoreboard players operation $i19 bp.nivel < $i19 bp.smax

# 20. Verruga del Nether: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i20 bp.nivel = $i20 bp.nivel run scoreboard players operation $i20 bp.lotev = $i20 bp.lote
execute unless score $i20 bp.nivel = $i20 bp.nivel run scoreboard players set $i20 bp.vend 0
execute unless score $i20 bp.nivel = $i20 bp.nivel run scoreboard players operation $nuevo bp.m = $i20 bp.lote
execute unless score $i20 bp.nivel = $i20 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i20 bp.nivel = $i20 bp.nivel run scoreboard players operation $i20 bp.nivel = $nuevo bp.m
scoreboard players operation $i20 bp.nivel *= $i20 bp.lote
scoreboard players operation $i20 bp.nivel /= $i20 bp.lotev
scoreboard players operation $i20 bp.lotev = $i20 bp.lote
scoreboard players operation $i20 bp.smin = $i20 bp.pmin
scoreboard players operation $i20 bp.smin *= $i20 bp.lote
scoreboard players operation $i20 bp.smax = $i20 bp.ptope
scoreboard players operation $i20 bp.smax *= $i20 bp.lote
scoreboard players operation $i20 bp.nivel > $i20 bp.smin
scoreboard players operation $i20 bp.nivel < $i20 bp.smax

# 21. Amatista: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i21 bp.nivel = $i21 bp.nivel run scoreboard players operation $i21 bp.lotev = $i21 bp.lote
execute unless score $i21 bp.nivel = $i21 bp.nivel run scoreboard players set $i21 bp.vend 0
execute unless score $i21 bp.nivel = $i21 bp.nivel run scoreboard players operation $nuevo bp.m = $i21 bp.lote
execute unless score $i21 bp.nivel = $i21 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i21 bp.nivel = $i21 bp.nivel run scoreboard players operation $i21 bp.nivel = $nuevo bp.m
scoreboard players operation $i21 bp.nivel *= $i21 bp.lote
scoreboard players operation $i21 bp.nivel /= $i21 bp.lotev
scoreboard players operation $i21 bp.lotev = $i21 bp.lote
scoreboard players operation $i21 bp.smin = $i21 bp.pmin
scoreboard players operation $i21 bp.smin *= $i21 bp.lote
scoreboard players operation $i21 bp.smax = $i21 bp.ptope
scoreboard players operation $i21 bp.smax *= $i21 bp.lote
scoreboard players operation $i21 bp.nivel > $i21 bp.smin
scoreboard players operation $i21 bp.nivel < $i21 bp.smax

# 22. Cuero: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i22 bp.nivel = $i22 bp.nivel run scoreboard players operation $i22 bp.lotev = $i22 bp.lote
execute unless score $i22 bp.nivel = $i22 bp.nivel run scoreboard players set $i22 bp.vend 0
execute unless score $i22 bp.nivel = $i22 bp.nivel run scoreboard players operation $nuevo bp.m = $i22 bp.lote
execute unless score $i22 bp.nivel = $i22 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i22 bp.nivel = $i22 bp.nivel run scoreboard players operation $i22 bp.nivel = $nuevo bp.m
scoreboard players operation $i22 bp.nivel *= $i22 bp.lote
scoreboard players operation $i22 bp.nivel /= $i22 bp.lotev
scoreboard players operation $i22 bp.lotev = $i22 bp.lote
scoreboard players operation $i22 bp.smin = $i22 bp.pmin
scoreboard players operation $i22 bp.smin *= $i22 bp.lote
scoreboard players operation $i22 bp.smax = $i22 bp.ptope
scoreboard players operation $i22 bp.smax *= $i22 bp.lote
scoreboard players operation $i22 bp.nivel > $i22 bp.smin
scoreboard players operation $i22 bp.nivel < $i22 bp.smax

# 23. Obsidiana: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i23 bp.nivel = $i23 bp.nivel run scoreboard players operation $i23 bp.lotev = $i23 bp.lote
execute unless score $i23 bp.nivel = $i23 bp.nivel run scoreboard players set $i23 bp.vend 0
execute unless score $i23 bp.nivel = $i23 bp.nivel run scoreboard players operation $nuevo bp.m = $i23 bp.lote
execute unless score $i23 bp.nivel = $i23 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i23 bp.nivel = $i23 bp.nivel run scoreboard players operation $i23 bp.nivel = $nuevo bp.m
scoreboard players operation $i23 bp.nivel *= $i23 bp.lote
scoreboard players operation $i23 bp.nivel /= $i23 bp.lotev
scoreboard players operation $i23 bp.lotev = $i23 bp.lote
scoreboard players operation $i23 bp.smin = $i23 bp.pmin
scoreboard players operation $i23 bp.smin *= $i23 bp.lote
scoreboard players operation $i23 bp.smax = $i23 bp.ptope
scoreboard players operation $i23 bp.smax *= $i23 bp.lote
scoreboard players operation $i23 bp.nivel > $i23 bp.smin
scoreboard players operation $i23 bp.nivel < $i23 bp.smax

# 24. Vara de Blaze: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i24 bp.nivel = $i24 bp.nivel run scoreboard players operation $i24 bp.lotev = $i24 bp.lote
execute unless score $i24 bp.nivel = $i24 bp.nivel run scoreboard players set $i24 bp.vend 0
execute unless score $i24 bp.nivel = $i24 bp.nivel run scoreboard players operation $nuevo bp.m = $i24 bp.lote
execute unless score $i24 bp.nivel = $i24 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i24 bp.nivel = $i24 bp.nivel run scoreboard players operation $i24 bp.nivel = $nuevo bp.m
scoreboard players operation $i24 bp.nivel *= $i24 bp.lote
scoreboard players operation $i24 bp.nivel /= $i24 bp.lotev
scoreboard players operation $i24 bp.lotev = $i24 bp.lote
scoreboard players operation $i24 bp.smin = $i24 bp.pmin
scoreboard players operation $i24 bp.smin *= $i24 bp.lote
scoreboard players operation $i24 bp.smax = $i24 bp.ptope
scoreboard players operation $i24 bp.smax *= $i24 bp.lote
scoreboard players operation $i24 bp.nivel > $i24 bp.smin
scoreboard players operation $i24 bp.nivel < $i24 bp.smax

# 25. Lágrima de Ghast: crear al 100 % si es nuevo, o reescalar si cambio el lote; luego limitar.
execute unless score $i25 bp.nivel = $i25 bp.nivel run scoreboard players operation $i25 bp.lotev = $i25 bp.lote
execute unless score $i25 bp.nivel = $i25 bp.nivel run scoreboard players set $i25 bp.vend 0
execute unless score $i25 bp.nivel = $i25 bp.nivel run scoreboard players operation $nuevo bp.m = $i25 bp.lote
execute unless score $i25 bp.nivel = $i25 bp.nivel run scoreboard players operation $nuevo bp.m *= $const bp.100
execute unless score $i25 bp.nivel = $i25 bp.nivel run scoreboard players operation $i25 bp.nivel = $nuevo bp.m
scoreboard players operation $i25 bp.nivel *= $i25 bp.lote
scoreboard players operation $i25 bp.nivel /= $i25 bp.lotev
scoreboard players operation $i25 bp.lotev = $i25 bp.lote
scoreboard players operation $i25 bp.smin = $i25 bp.pmin
scoreboard players operation $i25 bp.smin *= $i25 bp.lote
scoreboard players operation $i25 bp.smax = $i25 bp.ptope
scoreboard players operation $i25 bp.smax *= $i25 bp.lote
scoreboard players operation $i25 bp.nivel > $i25 bp.smin
scoreboard players operation $i25 bp.nivel < $i25 bp.smax
