# Calcula lo que muestra el menu: precio con un decimal (bp.ent y bp.dec) y flecha respecto a la base.

scoreboard players operation $i1 bp.ent = $i1 bp.base
scoreboard players operation $i1 bp.ent *= $i1 bp.nivel
scoreboard players operation $i1 bp.ent /= $i1 bp.lote
scoreboard players operation $i1 bp.ent /= $const bp.10
scoreboard players operation $i1 bp.dec = $i1 bp.ent
scoreboard players operation $i1 bp.dec %= $const bp.10
scoreboard players operation $i1 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i1 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i1 set value "="
execute if score $i1 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i1 set value "▲"
execute if score $i1 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i1 set value "▼"

scoreboard players operation $i2 bp.ent = $i2 bp.base
scoreboard players operation $i2 bp.ent *= $i2 bp.nivel
scoreboard players operation $i2 bp.ent /= $i2 bp.lote
scoreboard players operation $i2 bp.ent /= $const bp.10
scoreboard players operation $i2 bp.dec = $i2 bp.ent
scoreboard players operation $i2 bp.dec %= $const bp.10
scoreboard players operation $i2 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i2 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i2 set value "="
execute if score $i2 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i2 set value "▲"
execute if score $i2 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i2 set value "▼"

scoreboard players operation $i3 bp.ent = $i3 bp.base
scoreboard players operation $i3 bp.ent *= $i3 bp.nivel
scoreboard players operation $i3 bp.ent /= $i3 bp.lote
scoreboard players operation $i3 bp.ent /= $const bp.10
scoreboard players operation $i3 bp.dec = $i3 bp.ent
scoreboard players operation $i3 bp.dec %= $const bp.10
scoreboard players operation $i3 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i3 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i3 set value "="
execute if score $i3 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i3 set value "▲"
execute if score $i3 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i3 set value "▼"

scoreboard players operation $i4 bp.ent = $i4 bp.base
scoreboard players operation $i4 bp.ent *= $i4 bp.nivel
scoreboard players operation $i4 bp.ent /= $i4 bp.lote
scoreboard players operation $i4 bp.ent /= $const bp.10
scoreboard players operation $i4 bp.dec = $i4 bp.ent
scoreboard players operation $i4 bp.dec %= $const bp.10
scoreboard players operation $i4 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i4 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i4 set value "="
execute if score $i4 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i4 set value "▲"
execute if score $i4 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i4 set value "▼"

scoreboard players operation $i5 bp.ent = $i5 bp.base
scoreboard players operation $i5 bp.ent *= $i5 bp.nivel
scoreboard players operation $i5 bp.ent /= $i5 bp.lote
scoreboard players operation $i5 bp.ent /= $const bp.10
scoreboard players operation $i5 bp.dec = $i5 bp.ent
scoreboard players operation $i5 bp.dec %= $const bp.10
scoreboard players operation $i5 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i5 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i5 set value "="
execute if score $i5 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i5 set value "▲"
execute if score $i5 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i5 set value "▼"

scoreboard players operation $i6 bp.ent = $i6 bp.base
scoreboard players operation $i6 bp.ent *= $i6 bp.nivel
scoreboard players operation $i6 bp.ent /= $i6 bp.lote
scoreboard players operation $i6 bp.ent /= $const bp.10
scoreboard players operation $i6 bp.dec = $i6 bp.ent
scoreboard players operation $i6 bp.dec %= $const bp.10
scoreboard players operation $i6 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i6 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i6 set value "="
execute if score $i6 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i6 set value "▲"
execute if score $i6 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i6 set value "▼"

scoreboard players operation $i7 bp.ent = $i7 bp.base
scoreboard players operation $i7 bp.ent *= $i7 bp.nivel
scoreboard players operation $i7 bp.ent /= $i7 bp.lote
scoreboard players operation $i7 bp.ent /= $const bp.10
scoreboard players operation $i7 bp.dec = $i7 bp.ent
scoreboard players operation $i7 bp.dec %= $const bp.10
scoreboard players operation $i7 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i7 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i7 set value "="
execute if score $i7 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i7 set value "▲"
execute if score $i7 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i7 set value "▼"

scoreboard players operation $i8 bp.ent = $i8 bp.base
scoreboard players operation $i8 bp.ent *= $i8 bp.nivel
scoreboard players operation $i8 bp.ent /= $i8 bp.lote
scoreboard players operation $i8 bp.ent /= $const bp.10
scoreboard players operation $i8 bp.dec = $i8 bp.ent
scoreboard players operation $i8 bp.dec %= $const bp.10
scoreboard players operation $i8 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i8 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i8 set value "="
execute if score $i8 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i8 set value "▲"
execute if score $i8 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i8 set value "▼"

scoreboard players operation $i9 bp.ent = $i9 bp.base
scoreboard players operation $i9 bp.ent *= $i9 bp.nivel
scoreboard players operation $i9 bp.ent /= $i9 bp.lote
scoreboard players operation $i9 bp.ent /= $const bp.10
scoreboard players operation $i9 bp.dec = $i9 bp.ent
scoreboard players operation $i9 bp.dec %= $const bp.10
scoreboard players operation $i9 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i9 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i9 set value "="
execute if score $i9 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i9 set value "▲"
execute if score $i9 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i9 set value "▼"

scoreboard players operation $i10 bp.ent = $i10 bp.base
scoreboard players operation $i10 bp.ent *= $i10 bp.nivel
scoreboard players operation $i10 bp.ent /= $i10 bp.lote
scoreboard players operation $i10 bp.ent /= $const bp.10
scoreboard players operation $i10 bp.dec = $i10 bp.ent
scoreboard players operation $i10 bp.dec %= $const bp.10
scoreboard players operation $i10 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i10 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i10 set value "="
execute if score $i10 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i10 set value "▲"
execute if score $i10 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i10 set value "▼"

scoreboard players operation $i11 bp.ent = $i11 bp.base
scoreboard players operation $i11 bp.ent *= $i11 bp.nivel
scoreboard players operation $i11 bp.ent /= $i11 bp.lote
scoreboard players operation $i11 bp.ent /= $const bp.10
scoreboard players operation $i11 bp.dec = $i11 bp.ent
scoreboard players operation $i11 bp.dec %= $const bp.10
scoreboard players operation $i11 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i11 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i11 set value "="
execute if score $i11 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i11 set value "▲"
execute if score $i11 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i11 set value "▼"

scoreboard players operation $i12 bp.ent = $i12 bp.base
scoreboard players operation $i12 bp.ent *= $i12 bp.nivel
scoreboard players operation $i12 bp.ent /= $i12 bp.lote
scoreboard players operation $i12 bp.ent /= $const bp.10
scoreboard players operation $i12 bp.dec = $i12 bp.ent
scoreboard players operation $i12 bp.dec %= $const bp.10
scoreboard players operation $i12 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i12 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i12 set value "="
execute if score $i12 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i12 set value "▲"
execute if score $i12 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i12 set value "▼"

scoreboard players operation $i13 bp.ent = $i13 bp.base
scoreboard players operation $i13 bp.ent *= $i13 bp.nivel
scoreboard players operation $i13 bp.ent /= $i13 bp.lote
scoreboard players operation $i13 bp.ent /= $const bp.10
scoreboard players operation $i13 bp.dec = $i13 bp.ent
scoreboard players operation $i13 bp.dec %= $const bp.10
scoreboard players operation $i13 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i13 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i13 set value "="
execute if score $i13 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i13 set value "▲"
execute if score $i13 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i13 set value "▼"

scoreboard players operation $i14 bp.ent = $i14 bp.base
scoreboard players operation $i14 bp.ent *= $i14 bp.nivel
scoreboard players operation $i14 bp.ent /= $i14 bp.lote
scoreboard players operation $i14 bp.ent /= $const bp.10
scoreboard players operation $i14 bp.dec = $i14 bp.ent
scoreboard players operation $i14 bp.dec %= $const bp.10
scoreboard players operation $i14 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i14 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i14 set value "="
execute if score $i14 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i14 set value "▲"
execute if score $i14 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i14 set value "▼"

scoreboard players operation $i15 bp.ent = $i15 bp.base
scoreboard players operation $i15 bp.ent *= $i15 bp.nivel
scoreboard players operation $i15 bp.ent /= $i15 bp.lote
scoreboard players operation $i15 bp.ent /= $const bp.10
scoreboard players operation $i15 bp.dec = $i15 bp.ent
scoreboard players operation $i15 bp.dec %= $const bp.10
scoreboard players operation $i15 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i15 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i15 set value "="
execute if score $i15 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i15 set value "▲"
execute if score $i15 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i15 set value "▼"

scoreboard players operation $i16 bp.ent = $i16 bp.base
scoreboard players operation $i16 bp.ent *= $i16 bp.nivel
scoreboard players operation $i16 bp.ent /= $i16 bp.lote
scoreboard players operation $i16 bp.ent /= $const bp.10
scoreboard players operation $i16 bp.dec = $i16 bp.ent
scoreboard players operation $i16 bp.dec %= $const bp.10
scoreboard players operation $i16 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i16 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i16 set value "="
execute if score $i16 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i16 set value "▲"
execute if score $i16 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i16 set value "▼"

scoreboard players operation $i17 bp.ent = $i17 bp.base
scoreboard players operation $i17 bp.ent *= $i17 bp.nivel
scoreboard players operation $i17 bp.ent /= $i17 bp.lote
scoreboard players operation $i17 bp.ent /= $const bp.10
scoreboard players operation $i17 bp.dec = $i17 bp.ent
scoreboard players operation $i17 bp.dec %= $const bp.10
scoreboard players operation $i17 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i17 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i17 set value "="
execute if score $i17 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i17 set value "▲"
execute if score $i17 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i17 set value "▼"

scoreboard players operation $i18 bp.ent = $i18 bp.base
scoreboard players operation $i18 bp.ent *= $i18 bp.nivel
scoreboard players operation $i18 bp.ent /= $i18 bp.lote
scoreboard players operation $i18 bp.ent /= $const bp.10
scoreboard players operation $i18 bp.dec = $i18 bp.ent
scoreboard players operation $i18 bp.dec %= $const bp.10
scoreboard players operation $i18 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i18 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i18 set value "="
execute if score $i18 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i18 set value "▲"
execute if score $i18 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i18 set value "▼"

scoreboard players operation $i19 bp.ent = $i19 bp.base
scoreboard players operation $i19 bp.ent *= $i19 bp.nivel
scoreboard players operation $i19 bp.ent /= $i19 bp.lote
scoreboard players operation $i19 bp.ent /= $const bp.10
scoreboard players operation $i19 bp.dec = $i19 bp.ent
scoreboard players operation $i19 bp.dec %= $const bp.10
scoreboard players operation $i19 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i19 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i19 set value "="
execute if score $i19 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i19 set value "▲"
execute if score $i19 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i19 set value "▼"

scoreboard players operation $i20 bp.ent = $i20 bp.base
scoreboard players operation $i20 bp.ent *= $i20 bp.nivel
scoreboard players operation $i20 bp.ent /= $i20 bp.lote
scoreboard players operation $i20 bp.ent /= $const bp.10
scoreboard players operation $i20 bp.dec = $i20 bp.ent
scoreboard players operation $i20 bp.dec %= $const bp.10
scoreboard players operation $i20 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i20 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i20 set value "="
execute if score $i20 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i20 set value "▲"
execute if score $i20 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i20 set value "▼"

scoreboard players operation $i21 bp.ent = $i21 bp.base
scoreboard players operation $i21 bp.ent *= $i21 bp.nivel
scoreboard players operation $i21 bp.ent /= $i21 bp.lote
scoreboard players operation $i21 bp.ent /= $const bp.10
scoreboard players operation $i21 bp.dec = $i21 bp.ent
scoreboard players operation $i21 bp.dec %= $const bp.10
scoreboard players operation $i21 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i21 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i21 set value "="
execute if score $i21 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i21 set value "▲"
execute if score $i21 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i21 set value "▼"

scoreboard players operation $i22 bp.ent = $i22 bp.base
scoreboard players operation $i22 bp.ent *= $i22 bp.nivel
scoreboard players operation $i22 bp.ent /= $i22 bp.lote
scoreboard players operation $i22 bp.ent /= $const bp.10
scoreboard players operation $i22 bp.dec = $i22 bp.ent
scoreboard players operation $i22 bp.dec %= $const bp.10
scoreboard players operation $i22 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i22 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i22 set value "="
execute if score $i22 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i22 set value "▲"
execute if score $i22 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i22 set value "▼"

scoreboard players operation $i23 bp.ent = $i23 bp.base
scoreboard players operation $i23 bp.ent *= $i23 bp.nivel
scoreboard players operation $i23 bp.ent /= $i23 bp.lote
scoreboard players operation $i23 bp.ent /= $const bp.10
scoreboard players operation $i23 bp.dec = $i23 bp.ent
scoreboard players operation $i23 bp.dec %= $const bp.10
scoreboard players operation $i23 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i23 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i23 set value "="
execute if score $i23 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i23 set value "▲"
execute if score $i23 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i23 set value "▼"

scoreboard players operation $i24 bp.ent = $i24 bp.base
scoreboard players operation $i24 bp.ent *= $i24 bp.nivel
scoreboard players operation $i24 bp.ent /= $i24 bp.lote
scoreboard players operation $i24 bp.ent /= $const bp.10
scoreboard players operation $i24 bp.dec = $i24 bp.ent
scoreboard players operation $i24 bp.dec %= $const bp.10
scoreboard players operation $i24 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i24 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i24 set value "="
execute if score $i24 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i24 set value "▲"
execute if score $i24 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i24 set value "▼"

scoreboard players operation $i25 bp.ent = $i25 bp.base
scoreboard players operation $i25 bp.ent *= $i25 bp.nivel
scoreboard players operation $i25 bp.ent /= $i25 bp.lote
scoreboard players operation $i25 bp.ent /= $const bp.10
scoreboard players operation $i25 bp.dec = $i25 bp.ent
scoreboard players operation $i25 bp.dec %= $const bp.10
scoreboard players operation $i25 bp.ent /= $const bp.10
scoreboard players operation $t bp.m = $i25 bp.lote
scoreboard players operation $t bp.m *= $const bp.100
data modify storage banco_prestamos:m f.i25 set value "="
execute if score $i25 bp.nivel > $t bp.m run data modify storage banco_prestamos:m f.i25 set value "▲"
execute if score $i25 bp.nivel < $t bp.m run data modify storage banco_prestamos:m f.i25 set value "▼"
