# Entradas del jugador (trigger: usable sin permisos de operador, a diferencia de /function).
scoreboard objectives add bp.item trigger
scoreboard objectives add bp.cant trigger
scoreboard objectives add bp.pedir trigger
scoreboard objectives add bp.pagar trigger
scoreboard objectives add bp.estado trigger
scoreboard objectives add bp.mercado trigger
scoreboard objectives add bp.vender trigger
scoreboard objectives add bp.comprar trigger
scoreboard objectives add bp.historial trigger
# Sin trigger de reinicio: en multijugador cualquiera borraria su deuda. Un operador puede
# usar: /execute as <jugador> run function banco_prestamos:reset_player

# Estado de la cuenta.
scoreboard objectives add bp.deuda dummy
scoreboard objectives add bp.diainicio dummy
scoreboard objectives add bp.tbase dummy
scoreboard objectives add bp.tlimite dummy
scoreboard objectives add bp.mora dummy
scoreboard objectives add bp.repu dummy
scoreboard objectives add bp.repu_puntos dummy

# El Cobrador (Mini-boss)
scoreboard objectives add bp.cob_nivel dummy
scoreboard objectives add bp.cob_ticks dummy
scoreboard objectives add bp.cob_active dummy
# Vida actual (se lee del NBT; solo para quien tiene al Cobrador encima o por llegar).
scoreboard objectives add bp.vida dummy
# Cada Cobrador lleva un numero unico, igual al de su deudor: asi puede haber varios a la
# vez. bp.cob_perdido = ticks seguidos sin encontrarlo; bp.cob_res = desenlace del tick.
scoreboard objectives add bp.cob_id dummy
scoreboard objectives add bp.cob_perdido dummy
scoreboard objectives add bp.cob_res dummy
scoreboard players add $siguiente bp.cob_id 0
# bp.cob_listo: cooldown de bp.cob_ticks ya cumplido, esperando la próxima mañana para
# aparecer (ver tick.mcfunction). bp.cob_avisado: ya se mandó el aviso de "un día antes"
# para esta cuenta regresiva (cobrador/avisar.mcfunction), evita repetirlo cada tick.
scoreboard objectives add bp.cob_listo dummy
scoreboard objectives add bp.cob_avisado dummy
# Hora del día global (0 = amanecer), leída una vez por tick para el gateo de "aparece
# justo en la mañana" (world clock, no depende del jugador — se guarda en $const).
scoreboard objectives add bp.daytime dummy
# Sorteo de mob en elegir_mob.mcfunction (temporales, se pisan en cada spawn)
scoreboard objectives add bp.roll_a dummy
scoreboard objectives add bp.roll_b dummy
scoreboard objectives add bp.mob_pick dummy
# Sorteo de distancia de aparición en spawn.mcfunction (5/7/10 bloques frente al
# jugador, para no aparecer pegado a él — temporal, se pisa en cada spawn)
scoreboard objectives add bp.dist_pick dummy

# Cuenta en monedas: bp.deuda es lo que se debe y bp.saldo lo que se tiene.
scoreboard objectives add bp.saldo dummy
scoreboard objectives add bp.credito dummy
scoreboard objectives add bp.intacum dummy
scoreboard objectives add bp.htotal dummy
scoreboard objectives add bp.itemv dummy
scoreboard objectives add bp.cantv dummy

# Registro de items pedidos: bp.pN = prestamo actual, bp.hN = historial (N = indice del catalogo).
scoreboard objectives add bp.p1 dummy
scoreboard objectives add bp.p2 dummy
scoreboard objectives add bp.p3 dummy
scoreboard objectives add bp.p4 dummy
scoreboard objectives add bp.p5 dummy
scoreboard objectives add bp.p7 dummy
scoreboard objectives add bp.p8 dummy
scoreboard objectives add bp.p10 dummy
scoreboard objectives add bp.p12 dummy
scoreboard objectives add bp.p13 dummy
scoreboard objectives add bp.p14 dummy
scoreboard objectives add bp.p15 dummy
scoreboard objectives add bp.h1 dummy
scoreboard objectives add bp.h2 dummy
scoreboard objectives add bp.h3 dummy
scoreboard objectives add bp.h4 dummy
scoreboard objectives add bp.h5 dummy
scoreboard objectives add bp.h7 dummy
scoreboard objectives add bp.h8 dummy
scoreboard objectives add bp.h10 dummy
scoreboard objectives add bp.h12 dummy
scoreboard objectives add bp.h13 dummy
scoreboard objectives add bp.h14 dummy
scoreboard objectives add bp.h15 dummy

# Mercado: un jugador ficticio $iN por item (ver mercado/catalogo y mercado/aplicar_catalogo).
# bp.m guarda los temporales de calculo ($item, $q, $total...) y el reloj $mercado.
scoreboard objectives add bp.base dummy
scoreboard objectives add bp.pmin dummy
scoreboard objectives add bp.ptope dummy
scoreboard objectives add bp.lote dummy
scoreboard objectives add bp.lotev dummy
scoreboard objectives add bp.tanda dummy
scoreboard objectives add bp.prest dummy
scoreboard objectives add bp.nivel dummy
scoreboard objectives add bp.smin dummy
scoreboard objectives add bp.smax dummy
scoreboard objectives add bp.vend dummy
scoreboard objectives add bp.ent dummy
scoreboard objectives add bp.dec dummy
scoreboard objectives add bp.m dummy
scoreboard players add $mercado bp.m 0

# Reloj personal: solo avanza con el jugador conectado y con deuda. bp.reloj = ticks del dia
# en curso, bp.dia = dias desde que empezo la deuda, bp.cdia = dias desde el ultimo cobro,
# bp.resta = dias que faltan para vencer (solo para mostrarlo).
scoreboard objectives add bp.reloj dummy
scoreboard objectives add bp.dia dummy
scoreboard objectives add bp.cdia dummy
scoreboard objectives add bp.resta dummy

# Temporales de cálculo (se pisan en cada uso, no persisten información entre llamadas).
scoreboard objectives add bp.entrega dummy
scoreboard objectives add bp.interes dummy
scoreboard objectives add bp.interesbase dummy
scoreboard objectives add bp.fc dummy
scoreboard objectives add bp.fcred dummy

# Constantes (jugador ficticio $const).
scoreboard objectives add bp.gracia dummy
scoreboard objectives add bp.ciclo dummy
scoreboard objectives add bp.tasanum dummy
scoreboard objectives add bp.tasaden dummy
scoreboard objectives add bp.2 dummy
scoreboard objectives add bp.3 dummy
scoreboard objectives add bp.100 dummy
scoreboard objectives add bp.200 dummy
scoreboard objectives add bp.800 dummy
scoreboard objectives add bp.escala dummy
scoreboard objectives add bp.5 dummy
scoreboard objectives add bp.10 dummy
scoreboard objectives add bp.12 dummy
scoreboard objectives add bp.15 dummy
scoreboard objectives add bp.20 dummy
scoreboard objectives add bp.cob_base dummy

# AJUSTE: ciclo = días de juego conectado entre cobros de interés (21 = ~7h reales, evita que el interés
# "diario" se dispare en una sola sesión ya que 1 día MC = 20 min reales; subido de 7 el
# 2026-09-09 porque el plazo y la mora resultaban muy ajustados incluso con automatización).
# gracia = ciclo, para no entrar en mora antes del primer cobro. tasanum/tasaden = interés
# por ciclo (5/100 = 5%).
scoreboard players set $const bp.ciclo 21
scoreboard players operation $const bp.gracia = $const bp.ciclo
# AJUSTE: deuda en monedas a partir de la cual el plazo es el maximo (3 ciclos).
scoreboard players set $const bp.escala 5000
scoreboard players set $const bp.tasanum 5
scoreboard players set $const bp.tasaden 100
scoreboard players set $const bp.2 2
scoreboard players set $const bp.3 3
scoreboard players set $const bp.100 100
scoreboard players set $const bp.200 200
scoreboard players set $const bp.800 800
scoreboard players set $const bp.5 5
scoreboard players set $const bp.10 10
scoreboard players set $const bp.12 12
scoreboard players set $const bp.15 15
scoreboard players set $const bp.20 20
scoreboard players set $const bp.cob_base 120000
function banco_prestamos:mercado/catalogo

tellraw @a [{"text":"[Banco de Prestamos] cargado. Usa /trigger bp.estado (banco) o /trigger bp.mercado (precios).","color":"gray","italic":true}]
