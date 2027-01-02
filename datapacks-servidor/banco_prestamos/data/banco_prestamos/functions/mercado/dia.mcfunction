# Un dia de mercado: 20 min con alguien conectado (ver tick). Lo que casi no se vendio (menos
# de un lote) sube un 3 % de su base hasta su tope (AJUSTE: bp.3).
scoreboard players set $mercado bp.m 0

scoreboard players operation $t bp.m = $i1 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i1 bp.vend < $i1 bp.lote run scoreboard players operation $i1 bp.nivel += $t bp.m
scoreboard players operation $i1 bp.nivel < $i1 bp.smax
scoreboard players set $i1 bp.vend 0

scoreboard players operation $t bp.m = $i2 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i2 bp.vend < $i2 bp.lote run scoreboard players operation $i2 bp.nivel += $t bp.m
scoreboard players operation $i2 bp.nivel < $i2 bp.smax
scoreboard players set $i2 bp.vend 0

scoreboard players operation $t bp.m = $i3 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i3 bp.vend < $i3 bp.lote run scoreboard players operation $i3 bp.nivel += $t bp.m
scoreboard players operation $i3 bp.nivel < $i3 bp.smax
scoreboard players set $i3 bp.vend 0

scoreboard players operation $t bp.m = $i4 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i4 bp.vend < $i4 bp.lote run scoreboard players operation $i4 bp.nivel += $t bp.m
scoreboard players operation $i4 bp.nivel < $i4 bp.smax
scoreboard players set $i4 bp.vend 0

scoreboard players operation $t bp.m = $i5 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i5 bp.vend < $i5 bp.lote run scoreboard players operation $i5 bp.nivel += $t bp.m
scoreboard players operation $i5 bp.nivel < $i5 bp.smax
scoreboard players set $i5 bp.vend 0

scoreboard players operation $t bp.m = $i6 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i6 bp.vend < $i6 bp.lote run scoreboard players operation $i6 bp.nivel += $t bp.m
scoreboard players operation $i6 bp.nivel < $i6 bp.smax
scoreboard players set $i6 bp.vend 0

scoreboard players operation $t bp.m = $i7 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i7 bp.vend < $i7 bp.lote run scoreboard players operation $i7 bp.nivel += $t bp.m
scoreboard players operation $i7 bp.nivel < $i7 bp.smax
scoreboard players set $i7 bp.vend 0

scoreboard players operation $t bp.m = $i8 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i8 bp.vend < $i8 bp.lote run scoreboard players operation $i8 bp.nivel += $t bp.m
scoreboard players operation $i8 bp.nivel < $i8 bp.smax
scoreboard players set $i8 bp.vend 0

scoreboard players operation $t bp.m = $i9 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i9 bp.vend < $i9 bp.lote run scoreboard players operation $i9 bp.nivel += $t bp.m
scoreboard players operation $i9 bp.nivel < $i9 bp.smax
scoreboard players set $i9 bp.vend 0

scoreboard players operation $t bp.m = $i10 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i10 bp.vend < $i10 bp.lote run scoreboard players operation $i10 bp.nivel += $t bp.m
scoreboard players operation $i10 bp.nivel < $i10 bp.smax
scoreboard players set $i10 bp.vend 0

scoreboard players operation $t bp.m = $i11 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i11 bp.vend < $i11 bp.lote run scoreboard players operation $i11 bp.nivel += $t bp.m
scoreboard players operation $i11 bp.nivel < $i11 bp.smax
scoreboard players set $i11 bp.vend 0

scoreboard players operation $t bp.m = $i12 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i12 bp.vend < $i12 bp.lote run scoreboard players operation $i12 bp.nivel += $t bp.m
scoreboard players operation $i12 bp.nivel < $i12 bp.smax
scoreboard players set $i12 bp.vend 0

scoreboard players operation $t bp.m = $i13 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i13 bp.vend < $i13 bp.lote run scoreboard players operation $i13 bp.nivel += $t bp.m
scoreboard players operation $i13 bp.nivel < $i13 bp.smax
scoreboard players set $i13 bp.vend 0

scoreboard players operation $t bp.m = $i14 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i14 bp.vend < $i14 bp.lote run scoreboard players operation $i14 bp.nivel += $t bp.m
scoreboard players operation $i14 bp.nivel < $i14 bp.smax
scoreboard players set $i14 bp.vend 0

scoreboard players operation $t bp.m = $i15 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i15 bp.vend < $i15 bp.lote run scoreboard players operation $i15 bp.nivel += $t bp.m
scoreboard players operation $i15 bp.nivel < $i15 bp.smax
scoreboard players set $i15 bp.vend 0

scoreboard players operation $t bp.m = $i16 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i16 bp.vend < $i16 bp.lote run scoreboard players operation $i16 bp.nivel += $t bp.m
scoreboard players operation $i16 bp.nivel < $i16 bp.smax
scoreboard players set $i16 bp.vend 0

scoreboard players operation $t bp.m = $i17 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i17 bp.vend < $i17 bp.lote run scoreboard players operation $i17 bp.nivel += $t bp.m
scoreboard players operation $i17 bp.nivel < $i17 bp.smax
scoreboard players set $i17 bp.vend 0

scoreboard players operation $t bp.m = $i18 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i18 bp.vend < $i18 bp.lote run scoreboard players operation $i18 bp.nivel += $t bp.m
scoreboard players operation $i18 bp.nivel < $i18 bp.smax
scoreboard players set $i18 bp.vend 0

scoreboard players operation $t bp.m = $i19 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i19 bp.vend < $i19 bp.lote run scoreboard players operation $i19 bp.nivel += $t bp.m
scoreboard players operation $i19 bp.nivel < $i19 bp.smax
scoreboard players set $i19 bp.vend 0

scoreboard players operation $t bp.m = $i20 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i20 bp.vend < $i20 bp.lote run scoreboard players operation $i20 bp.nivel += $t bp.m
scoreboard players operation $i20 bp.nivel < $i20 bp.smax
scoreboard players set $i20 bp.vend 0

scoreboard players operation $t bp.m = $i21 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i21 bp.vend < $i21 bp.lote run scoreboard players operation $i21 bp.nivel += $t bp.m
scoreboard players operation $i21 bp.nivel < $i21 bp.smax
scoreboard players set $i21 bp.vend 0

scoreboard players operation $t bp.m = $i22 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i22 bp.vend < $i22 bp.lote run scoreboard players operation $i22 bp.nivel += $t bp.m
scoreboard players operation $i22 bp.nivel < $i22 bp.smax
scoreboard players set $i22 bp.vend 0

scoreboard players operation $t bp.m = $i23 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i23 bp.vend < $i23 bp.lote run scoreboard players operation $i23 bp.nivel += $t bp.m
scoreboard players operation $i23 bp.nivel < $i23 bp.smax
scoreboard players set $i23 bp.vend 0

scoreboard players operation $t bp.m = $i24 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i24 bp.vend < $i24 bp.lote run scoreboard players operation $i24 bp.nivel += $t bp.m
scoreboard players operation $i24 bp.nivel < $i24 bp.smax
scoreboard players set $i24 bp.vend 0

scoreboard players operation $t bp.m = $i25 bp.lote
scoreboard players operation $t bp.m *= $const bp.3
execute if score $i25 bp.vend < $i25 bp.lote run scoreboard players operation $i25 bp.nivel += $t bp.m
scoreboard players operation $i25 bp.nivel < $i25 bp.smax
scoreboard players set $i25 bp.vend 0
