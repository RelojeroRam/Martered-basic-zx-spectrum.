' MARTERED ZX v3 - area encuadrada + colonos fieles al original
' Boriel ZX Basic. QAOP cursor, ESPACIO marca, M salir.
' UDG 144..155. Todo bicolor: tinta 0 / paper 2, negro sobre rojo.

DIM udg AS UINTEGER = 65368
' 144 A colono paso0 / 145 B paso1 / 146 C picando
POKE udg+0,28: POKE udg+1,0:  POKE udg+2,92:  POKE udg+3,126
POKE udg+4,126:POKE udg+5,62: POKE udg+6,62:  POKE udg+7,32
POKE udg+8,28: POKE udg+9,0:  POKE udg+10,92: POKE udg+11,126
POKE udg+12,126:POKE udg+13,62:POKE udg+14,62:POKE udg+15,4
POKE udg+16,28:POKE udg+17,0: POKE udg+18,92: POKE udg+19,126
POKE udg+20,126:POKE udg+21,62:POKE udg+22,62:POKE udg+23,36
' 147 D roca (motas negras) / 148 E roca marcada (cuadro negro)
POKE udg+24,0: POKE udg+25,104:POKE udg+26,0: POKE udg+27,36
POKE udg+28,0:POKE udg+29,66: POKE udg+30,16:POKE udg+31,0
POKE udg+32,255:POKE udg+33,165:POKE udg+34,195:POKE udg+35,129
POKE udg+36,189:POKE udg+37,129:POKE udg+38,165:POKE udg+39,255
' 149 F veta (rombo) / 150 G veta marcada
POKE udg+40,16:POKE udg+41,56:POKE udg+42,124:POKE udg+43,254
POKE udg+44,252:POKE udg+45,120:POKE udg+46,48:POKE udg+47,0
POKE udg+48,255:POKE udg+49,153:POKE udg+50,255:POKE udg+51,255
POKE udg+52,255:POKE udg+53,255:POKE udg+54,153:POKE udg+55,255
' 151 H ojo de la nave (rojo sobre negro)
POKE udg+56,60:POKE udg+57,126:POKE udg+58,219:POKE udg+59,219
POKE udg+60,126:POKE udg+61,60:POKE udg+62,0:POKE udg+63,0
' 152 I / 153 J Kuatros, pokes de Jose, tinta negra fondo rojo
POKE udg+64,8: POKE udg+65,126: POKE udg+66,94: POKE udg+67,126
POKE udg+68,126:POKE udg+69,255:POKE udg+70,255:POKE udg+71,169
POKE udg+72,126: POKE udg+73,94: POKE udg+74,126: POKE udg+75,126
POKE udg+76,126:POKE udg+77,126:POKE udg+78,85:POKE udg+79,149
' 154 K abono: el cuadrado negro de Malevich
POKE udg+80,255:POKE udg+81,255:POKE udg+82,255:POKE udg+83,255
POKE udg+84,255:POKE udg+85,255:POKE udg+86,255:POKE udg+87,255
' 155 L oquedad: rayas rojas sobre negro
POKE udg+88,0: POKE udg+89,0: POKE udg+90,102:POKE udg+91,0
POKE udg+92,0: POKE udg+93,60:POKE udg+94,0:POKE udg+95,0


' 156 sol / 157 piedra / 158 metal / 159 racion / 160 nave, iconos HUD
POKE udg+96,146:POKE udg+97,84:POKE udg+98,56:POKE udg+99,254
POKE udg+100,56:POKE udg+101,84:POKE udg+102,146:POKE udg+103,0
POKE udg+104,0:POKE udg+105,60:POKE udg+106,126:POKE udg+107,255
POKE udg+108,255:POKE udg+109,126:POKE udg+110,60:POKE udg+111,0
POKE udg+112,24:POKE udg+113,60:POKE udg+114,126:POKE udg+115,255
POKE udg+116,255:POKE udg+117,126:POKE udg+118,60:POKE udg+119,24
POKE udg+120,60:POKE udg+121,126:POKE udg+122,126:POKE udg+123,60
POKE udg+124,60:POKE udg+125,60:POKE udg+126,60:POKE udg+127,0
POKE udg+128,255:POKE udg+129,129:POKE udg+130,189:POKE udg+131,189
POKE udg+132,129:POKE udg+133,255:POKE udg+134,0:POKE udg+135,0

' 161 mordedor frame1 / 162 frame2, pokes Jose editor
POKE udg+136,0:POKE udg+137,16:POKE udg+138,32:POKE udg+139,63
POKE udg+140,87:POKE udg+141,255:POKE udg+142,254:POKE udg+143,84
POKE udg+144,8:POKE udg+145,16:POKE udg+146,63:POKE udg+147,87
POKE udg+148,255:POKE udg+149,255:POKE udg+150,82:POKE udg+151,137
' 163 comepiedras frame1 / 164 frame2, pokes Jose editor
POKE udg+152,0:POKE udg+153,0:POKE udg+154,0:POKE udg+155,189
POKE udg+156,239:POKE udg+157,189:POKE udg+158,189:POKE udg+159,149
POKE udg+160,0:POKE udg+161,60:POKE udg+162,44:POKE udg+163,255
POKE udg+164,189:POKE udg+165,169:POKE udg+166,169:POKE udg+167,169
' ---- encuadre: el campo 20x13 vive centrado, marco negro alrededor
CONST OX = 6
CONST OY = 5          ' esquina del area de juego
CONST PX = 1
CONST PY = 8          ' puerta de la nave
CONST CH_C0 = 144
CONST CH_C1 = 145
CONST CH_CW = 146
CONST CH_ROC = 147
CONST CH_ROCM = 148
CONST CH_VET = 149
CONST CH_VETM = 150
CONST CH_OJO = 151
CONST CH_B0 = 152
CONST CH_B1 = 153
CONST CH_ABO = 154
CONST CH_CUE = 155

DIM mapa(19,12) AS UBYTE
DIM mx(4) AS BYTE
DIM my(4) AS BYTE
DIM mhp(4) AS UBYTE
DIM mdu(4) AS BYTE
DIM nm AS UBYTE = 0
DIM cx(5) AS BYTE
DIM cy(5) AS BYTE
DIM cst(5) AS UBYTE
DIM cmi(5) AS UBYTE
DIM clp(5) AS UBYTE
DIM clm(5) AS UBYTE
DIM co2(5) AS UBYTE
DIM csl(5) AS UBYTE
DIM chg(5) AS UBYTE
DIM cvi(5) AS UBYTE
DIM cmt(5) AS UBYTE
DIM cfl(5) AS UBYTE
DIM oxp(5) AS BYTE
DIM oyp(5) AS BYTE
DIM nal AS UBYTE = 3
DIM ex(3) AS BYTE
DIM ey(3) AS BYTE
DIM eon(3) AS UBYTE
DIM eox(3) AS BYTE
DIM eoy(3) AS BYTE
DIM ean(3) AS UBYTE
DIM etp(3) AS UBYTE
DIM edir(3) AS UBYTE
DIM nen AS UBYTE = 0
DIM piedra AS UBYTE = 0
DIM metal AS UBYTE = 0
DIM racion AS UBYTE = 50
DIM nave AS UBYTE = 150
DIM frame AS UINTEGER = 0
DIM kx AS BYTE = 10
DIM sel AS UBYTE = 0
DIM cdx(5) AS BYTE
DIM cdy(5) AS BYTE
DIM ky AS BYTE = 6
DIM kox AS BYTE
DIM koy AS BYTE
DIM i AS UBYTE
DIM j AS UBYTE
DIM tecla AS STRING
DIM anim AS UBYTE
DIM sol AS UBYTE
DIM terminar AS UBYTE = 0
DIM k AS UBYTE
DIM ax AS BYTE
DIM hp AS UBYTE
DIM hm AS UBYTE
DIM hr AS UBYTE
DIM hn AS UBYTE
DIM hs AS UBYTE
DIM h1 AS UBYTE = 0
DIM ch AS UBYTE
DIM ay AS BYTE

FUNCTION espejo(v AS UBYTE) AS UBYTE
    DIM r AS UBYTE = 0
    DIM b AS UBYTE
    FOR b = 0 TO 7
        IF v BAND (128 >> b) THEN r = r + (1 << b)
    NEXT b
    RETURN r
END FUNCTION

FUNCTION marcada(x AS BYTE, y AS BYTE) AS UBYTE
    DIM kk AS UBYTE
    IF nm = 0 THEN RETURN 0
    FOR kk = 0 TO nm - 1
        IF mx(kk) = x AND my(kk) = y THEN RETURN kk + 1
    NEXT kk
    RETURN 0
END FUNCTION

FUNCTION libre(x AS BYTE, y AS BYTE) AS UBYTE
    IF x < 0 OR x > 19 OR y < 0 OR y > 12 THEN RETURN 0
    IF mapa(x, y) = 0 THEN RETURN 1
    RETURN 0
END FUNCTION

SUB pintaSuelo(x AS BYTE, y AS BYTE)
    IF x < 0 OR x > 19 OR y < 0 OR y > 12 THEN RETURN
DIM v AS UBYTE = mapa(x, y)
    DIM ch AS UBYTE = 32
    IF v = 3 THEN
        PRINT AT OY+y, OX+x; PAPER 0; INK 2; FLASH 0; CHR$(CH_CUE)
    ELSEIF v = 4 THEN
        IF x = 1 AND y = 6 THEN
            PRINT AT OY+y, OX+x; PAPER 0; INK 2; FLASH 0; CHR$(CH_OJO)
        ELSE
            PRINT AT OY+y, OX+x; PAPER 0; INK 2; FLASH 0; " "
        END IF
    ELSE
        IF v = 1 THEN ch = CH_ROC: IF marcada(x,y) > 0 THEN ch = CH_ROCM
        IF v = 2 THEN ch = CH_VET: IF marcada(x,y) > 0 THEN ch = CH_VETM
        PRINT AT OY+y, OX+x; PAPER 2; INK 0; FLASH 0; CHR$(ch)
    END IF
END SUB

SUB quitaMarca(kk AS UBYTE)
DIM d AS UBYTE = kk - 1
DIM u AS UBYTE
    IF nm > 1 THEN
    FOR u = d TO nm - 2
        mx(u) = mx(u+1): my(u) = my(u+1)
        mhp(u) = mhp(u+1): mdu(u) = mdu(u+1)
    NEXT u
    END IF
    nm = nm - 1
    FOR u = 1 TO 3
        IF cst(u) = 2 THEN cst(u) = 0
    NEXT u
END SUB

FUNCTION avanza(tx AS BYTE, ty AS BYTE) AS UBYTE
    IF ax = tx AND ay = ty THEN RETURN 1
DIM dx AS BYTE = 0
DIM dy AS BYTE = 0
    IF tx > ax THEN dx = 1
    IF tx < ax THEN dx = -1
    IF ty > ay THEN dy = 1
    IF ty < ay THEN dy = -1
    IF dx <> 0 AND libre(ax + dx, ay) = 1 THEN ax = ax + dx: RETURN 0
    IF dy <> 0 AND libre(ax, ay + dy) = 1 THEN ay = ay + dy: RETURN 0
    IF libre(ax + 1, ay) = 1 THEN ax = ax + 1: RETURN 0
    IF libre(ax - 1, ay) = 1 THEN ax = ax - 1: RETURN 0
    RETURN 0
END FUNCTION

' fuente pequena 4x6, letras y numeros en 60000
DIM fnt AS UINTEGER = 60000
' A-Z 0-9 : espacio, 6 bytes por caracter, 4 bits utiles
DIM fd(189) AS UBYTE => {7, 5, 7, 5, 5, 6, 5, 6, 5, 6, 3, 4, 4, 4, 3, 6, 5, 5, 5, 6, 7, 4, 6, 4, 7, 7, 4, 6, 4, 4, 3, 4, 5, 5, 3, 5, 5, 7, 5, 5, 7, 2, 2, 2, 7, 1, 1, 1, 5, 2, 5, 6, 4, 6, 5, 4, 4, 4, 4, 7, 5, 7, 7, 5, 5, 5, 7, 7, 7, 5, 2, 5, 5, 5, 2, 6, 5, 6, 4, 4, 2, 5, 5, 6, 3, 6, 5, 6, 5, 5, 3, 4, 2, 1, 6, 7, 2, 2, 2, 2, 5, 5, 5, 5, 7, 5, 5, 5, 5, 2, 5, 5, 7, 7, 5, 5, 2, 2, 2, 5, 5, 5, 2, 2, 2, 7, 1, 2, 4, 7, 2, 5, 5, 5, 2, 2, 6, 2, 2, 7, 2, 5, 2, 4, 7, 6, 1, 2, 1, 6, 5, 5, 7, 1, 1, 7, 4, 6, 1, 6, 3, 4, 6, 5, 2, 7, 1, 2, 2, 2, 2, 5, 2, 5, 2, 2, 5, 3, 1, 6, 0, 2, 0, 2, 0, 0, 0, 0, 0, 0}
FOR i = 0 TO 189: POKE fnt + i, fd(i): NEXT i

SUB textoPeq(px AS UBYTE, py AS UBYTE, t AS STRING, tinta AS UBYTE)
    DIM n AS UBYTE
    DIM c AS UBYTE
    DIM r AS UBYTE
    DIM b AS UBYTE
    DIM bits AS UBYTE
    FOR n = 0 TO LEN(t) - 1
        c = CODE(t(n))
        IF c >= 65 AND c <= 90 THEN c = c - 65
        IF c >= 48 AND c <= 57 THEN c = c - 48 + 26
        IF c = 58 THEN c = 36
        IF c = 32 THEN c = 37
        FOR r = 0 TO 4
            bits = PEEK(fnt + c * 5 + r)
            FOR b = 0 TO 2
                IF bits BAND (4 >> b) THEN PLOT INK tinta; PAPER 0; px + n * 4 + b, 191 - py - r
            NEXT b
        NEXT r
    NEXT n
END SUB

FUNCTION rellena(t AS STRING, n AS UBYTE) AS STRING
    DIM s AS STRING = t
    WHILE LEN(s) < n
        s = s + " "
    WEND
    RETURN s
END FUNCTION

SUB mensaje(t AS STRING)
    PRINT AT 21, 0; PAPER 0; INK 7; "                                "
    textoPeq(40, 170, rellena(t, 28), 7)
END SUB

SUB retrato(c AS UBYTE)
    ' prueba 3x3 HUD derecha, casco CIRCLE, ojo/nariz/boca PLOT
    DIM px AS UBYTE = 216
    DIM py AS UBYTE = 150
    DIM o AS UBYTE = c
    PRINT AT 2, 27; PAPER 0; INK 7; "   "
    PRINT AT 3, 27; PAPER 0; INK 7; "   "
    PRINT AT 4, 27; PAPER 0; INK 7; "   "
    CIRCLE INK 7; px, py, 11
    PLOT INK 7; px-5, py+4: PLOT INK 7; px+5, py+4
    IF o = 1 THEN PLOT INK 7; px-4, py+4: PLOT INK 7; px+4, py+4
    IF o = 2 THEN PLOT INK 7; px-7, py+6: PLOT INK 7; px+7, py+6
    PLOT INK 7; px, py+1: PLOT INK 7; px, py
    IF o <> 2 THEN PLOT INK 7; px+1, py-1
    PLOT INK 7; px-4, py-6: DRAW INK 7; 8, 0
    IF o = 1 THEN PLOT INK 7; px-4, py-5: PLOT INK 7; px+4, py-5
    IF o = 3 THEN PLOT INK 7; px-4, py-7: PLOT INK 7; px+4, py-7
END SUB

SUB hud()
    sol = frame / 1500
    IF h1 = 0 THEN
        PRINT AT 19, 5; PAPER 0; INK 7; CHR$(157)
        PRINT AT 19, 8; PAPER 0; INK 7; CHR$(158)
        PRINT AT 19, 11; PAPER 0; INK 7; CHR$(159)
        PRINT AT 19, 14; PAPER 0; INK 7; CHR$(160)
        PRINT AT 19, 18; PAPER 0; INK 7; CHR$(156)
        h1 = 1: hp = 255: hm = 255: hr = 255: hn = 255: hs = 255
    END IF
    IF piedra <> hp THEN
        hp = piedra
        IF piedra < 10 THEN textoPeq(48, 154, rellena(STR(piedra), 4), 2) ELSE textoPeq(48, 154, rellena(STR(piedra), 4), 7)
    END IF
    IF metal <> hm THEN
        hm = metal
        IF metal < 5 THEN textoPeq(72, 154, rellena(STR(metal), 4), 2) ELSE textoPeq(72, 154, rellena(STR(metal), 4), 7)
    END IF
    IF racion <> hr THEN
        hr = racion
        IF racion < 15 THEN textoPeq(96, 154, rellena(STR(racion), 4), 2) ELSE textoPeq(96, 154, rellena(STR(racion), 4), 7)
    END IF
    IF nave <> hn THEN
        hn = nave
        IF nave < 60 THEN textoPeq(120, 154, rellena(STR(nave), 4), 2) ELSE textoPeq(120, 154, rellena(STR(nave), 4), 7)
    END IF
    IF sol <> hs THEN
        hs = sol
        textoPeq(152, 154, rellena(STR(sol), 4), 7)
    END IF
END SUB

SUB colono(i AS UBYTE)
    IF cvi(i) = 0 THEN RETURN
    IF cfl(i) > 0 THEN cfl(i) = cfl(i) - 1
    IF cst(i) = 5 THEN
        cmi(i) = cmi(i) - 1
        IF csl(i) > 4 THEN csl(i) = csl(i) - 4 ELSE csl(i) = 0
        IF cmt(i) = 2 AND racion > 0 THEN
            IF chg(i) > 6 THEN chg(i) = chg(i) - 6 ELSE chg(i) = 0
            IF cmi(i) MOD 4 = 0 THEN racion = racion - 1
        END IF
        co2(i) = co2(i) + 4
        cvi(i) = cvi(i) + 1: IF cvi(i) > 30 THEN cvi(i) = 30
        IF cmi(i) = 0 OR (csl(i) < 60 AND chg(i) < 90 AND co2(i) > 200) THEN
            cst(i) = 0: cx(i) = PX: cy(i) = PY
        END IF
        RETURN
    END IF
    IF co2(i) > 0 THEN co2(i) = co2(i) - 1
    csl(i) = csl(i) + 1
    chg(i) = chg(i) + 1
    IF co2(i) < 60  AND cst(i) <> 4 THEN cst(i) = 4: cmt(i) = 3
    IF csl(i) > 235 AND cst(i) <> 4 THEN cst(i) = 4: cmt(i) = 1
    IF chg(i) > 210 AND cst(i) <> 4 AND racion > 0 THEN cst(i) = 4: cmt(i) = 2
    IF cst(i) = 0 THEN
DIM bm AS BYTE = -1
DIM bd AS UINTEGER = 600
DIM d AS UINTEGER
DIM kk AS UBYTE
        IF nm > 0 THEN
        FOR kk = 0 TO nm - 1
            IF mdu(kk) = 0 THEN
                d = ABS(mx(kk)-cx(i)) + ABS(my(kk)-cy(i))
                IF d < bd THEN bd = d: bm = kk
            END IF
        NEXT kk
        END IF
        IF bm >= 0 THEN
            mdu(bm) = i: cst(i) = 1
        ELSEIF INT(RND * 4) = 0 THEN
            DIM dir2 AS UBYTE = INT(RND * 5)
            DIM nx2 AS BYTE = cx(i)
            DIM ny2 AS BYTE = cy(i)
            IF dir2 = 0 THEN ny2 = ny2 - 1
            IF dir2 = 1 THEN ny2 = ny2 + 1
            IF dir2 = 2 THEN nx2 = nx2 - 1
            IF dir2 = 3 THEN nx2 = nx2 + 1
            IF dir2 < 4 AND nx2 >= 0 AND nx2 <= 19 AND ny2 >= 0 AND ny2 <= 12 THEN
                IF mapa(nx2, ny2) = 0 THEN cx(i) = nx2: cy(i) = ny2
            END IF
        END IF
    END IF
    IF cst(i) = 1 THEN
        kk = 0
        WHILE kk < nm AND NOT (mdu(kk) = i): kk = kk + 1: WEND
        IF kk = nm THEN cst(i) = 0: RETURN
DIM sx AS BYTE
DIM sy AS BYTE
        IF cx(i) = mx(kk) THEN
            sx = mx(kk): sy = my(kk): IF cy(i) > sy THEN sy = sy + 1 ELSE sy = sy - 1
        ELSE
            sy = my(kk): sx = mx(kk): IF cx(i) > sx THEN sx = sx + 1 ELSE sx = sx - 1
        END IF
        ax = cx(i): ay = cy(i)
        IF avanza(sx, sy) = 1 THEN cst(i) = 2: cmi(i) = 0
        cx(i) = ax: cy(i) = ay
    END IF
    IF cst(i) = 2 THEN
        cmi(i) = cmi(i) + 1
        IF cmi(i) MOD 3 <> 0 THEN RETURN
        kk = 0
        WHILE kk < nm AND NOT (mdu(kk) = i): kk = kk + 1: WEND
        IF kk = nm THEN cst(i) = 0: RETURN
        mhp(kk) = mhp(kk) - 1
        IF mhp(kk) = 0 THEN
            IF mapa(mx(kk),my(kk)) = 1 THEN clp(i) = clp(i) + 3
            IF mapa(mx(kk),my(kk)) = 2 THEN clm(i) = clm(i) + 2
            mapa(mx(kk),my(kk)) = 0
            pintaSuelo(mx(kk),my(kk))
            mdu(kk) = 0: quitaMarca(kk + 1)
            cst(i) = 3: RETURN
        END IF
        IF clp(i) >= 12 OR clm(i) >= 6 THEN
            DIM kk2 AS UBYTE = 0
            WHILE kk2 < nm AND NOT (mdu(kk2) = i): kk2 = kk2 + 1: WEND
            IF kk2 < nm THEN mdu(kk2) = 0
            cst(i) = 3
        END IF
    END IF
    IF cst(i) = 3 THEN
        ax = cx(i): ay = cy(i)
        IF avanza(PX, PY) = 1 THEN
            piedra = piedra + clp(i): metal = metal + clm(i)
            clp(i) = 0: clm(i) = 0: cst(i) = 0
        END IF
        cx(i) = ax: cy(i) = ay
    END IF
    IF cst(i) = 6 THEN
        ax = cx(i): ay = cy(i)
        IF avanza(cdx(i), cdy(i)) = 1 THEN cst(i) = 0
        cx(i) = ax: cy(i) = ay
    END IF
    IF cst(i) = 4 THEN
        ax = cx(i): ay = cy(i)
        IF avanza(PX, PY) = 1 THEN cst(i) = 5: cmi(i) = 20
        cx(i) = ax: cy(i) = ay
    END IF
END SUB

SUB bicho(i AS UBYTE)
    IF eon(i) = 0 THEN RETURN
    IF etp(i) <> 2 AND INT(RND * 4) <> 0 THEN RETURN
    DIM dir AS UBYTE = INT(RND * 5)
    IF etp(i) = 2 THEN
        dir = INT(RND * 4)
        IF RND < 0.25 THEN
            DIM pc AS UBYTE = 1 + INT(RND * 3)
            IF cx(pc) < ex(i) THEN dir = 2
            IF cx(pc) > ex(i) THEN dir = 3
            IF cx(pc) = ex(i) AND cy(pc) < ey(i) THEN dir = 0
            IF cx(pc) = ex(i) AND cy(pc) > ey(i) THEN dir = 1
        END IF
    END IF
    IF etp(i) = 1 AND RND < 0.3 THEN dir = 2
    DIM nx AS BYTE = ex(i)
    DIM ny AS BYTE = ey(i)
    IF dir = 0 THEN ny = ny - 1
    IF dir = 1 THEN ny = ny + 1
    IF dir = 2 THEN nx = nx - 1
    IF dir = 3 THEN nx = nx + 1
    IF dir = 4 THEN RETURN
    IF nx < 0 OR nx > 19 OR ny < 0 OR ny > 12 THEN RETURN
    IF mapa(nx, ny) <> 0 AND NOT (etp(i) = 2 AND mapa(nx, ny) = 1) THEN RETURN
    DIM u AS UBYTE
    FOR u = 0 TO 3
        IF u <> i AND eon(u) = 1 AND ex(u) = nx AND ey(u) = ny THEN RETURN
    NEXT u
    IF etp(i) = 2 AND mapa(nx, ny) = 1 THEN mapa(nx, ny) = 0: BEEP 0.05, -18
    IF nx > ex(i) THEN edir(i) = 1
    IF nx < ex(i) THEN edir(i) = 0
    ex(i) = nx: ey(i) = ny
END SUB

SUB tormenta()
DIM kk AS UBYTE
DIM rx AS BYTE
DIM ry AS BYTE
    mensaje("TORMENTA: CAEN ROCAS")
    FOR kk = 1 TO 8
        rx = 5 + INT(RND * 11): ry = INT(RND * 13)
        IF mapa(rx, ry) = 0 AND NOT (rx = PX AND ry = PY) THEN
            IF RND < 0.75 THEN mapa(rx,ry) = 1 ELSE mapa(rx,ry) = 2
            BEEP 0.015, 24 + INT(RND * 24)
            PAUSE 35
            pintaSuelo(rx, ry)
            IF mapa(rx,ry) = 1 THEN BEEP 0.06, -12 ELSE BEEP 0.03, 30
            PAUSE 20
        END IF
    NEXT kk
END SUB

SUB ponCursor()
    pintaSuelo(kox, koy)
    PRINT AT OY+ky, OX+kx; PAPER 2; INK 0; FLASH 1; " "
    kox = kx: koy = ky
END SUB



' espejos enemigos 165-170 generados en BASIC puro
FOR i = 0 TO 7
    POKE udg+168+i, espejo(PEEK(udg+64+i))
    POKE udg+176+i, espejo(PEEK(udg+72+i))
    POKE udg+184+i, espejo(PEEK(udg+136+i))
    POKE udg+192+i, espejo(PEEK(udg+144+i))
    POKE udg+200+i, espejo(PEEK(udg+152+i))
    POKE udg+208+i, espejo(PEEK(udg+160+i))
NEXT i
BORDER 0: PAPER 0: INK 7: CLS
LOAD "" CODE 16384
PRINT AT 21, 0; PAPER 0; INK 2; "                                "
textoPeq(88, 170, "PULSA UNA TECLA", 2)
WHILE INKEY$ = ""
    PAUSE 25
    PRINT AT 21, 0; PAPER 0; INK 2; "                                "
    PAUSE 25
    textoPeq(88, 170, "PULSA UNA TECLA", 2)
WEND
BORDER 0: PAPER 0: INK 7: CLS
FOR i = 0 TO 19
    FOR j = 0 TO 12
        mapa(i, j) = 0
    NEXT j
NEXT i
FOR j = 5 TO 7
    FOR i = 0 TO 2: mapa(i, j) = 4: NEXT i
NEXT j
FOR j = 4 TO 8: mapa(19, j) = 3: NEXT j
FOR i = 1 TO 14
    j = 5 + INT(RND * 11): k = INT(RND * 13)
    IF mapa(j, k) = 0 THEN mapa(j, k) = 1
NEXT i
FOR i = 1 TO 4
    j = 5 + INT(RND * 11): k = INT(RND * 13)
    IF mapa(j, k) = 0 THEN mapa(j, k) = 2
NEXT i
FOR i = OX-1 TO OX+20
    PRINT AT OY-1, i;  PAPER 0; INK 0; " "
    PRINT AT OY+13, i; PAPER 0; INK 0; " "
NEXT i
FOR j = OY TO OY+12
    PRINT AT j, OX-1;  PAPER 0; INK 0; " "
    PRINT AT j, OX+20; PAPER 0; INK 0; " "
NEXT j
FOR j = 0 TO 12
    FOR i = 0 TO 19: pintaSuelo(i, j): NEXT i
NEXT j
PRINT AT OY+6, OX+1; PAPER 0; INK 2; CHR$(CH_OJO)
textoPeq(90, 24, "MARTERED ZX", 7)
textoPeq(40, 32, "QAOP CURSOR ESPACIO MARCA M SALIR", 7)
retrato(1)
FOR i = 1 TO 3
    cx(i) = i: cy(i) = 8: cst(i) = 0
    co2(i) = 250: csl(i) = 40: chg(i) = 40: cvi(i) = 30
    oxp(i) = cx(i): oyp(i) = cy(i)
NEXT i
kox = kx: koy = ky
ponCursor()
hud()

DO
    tecla = INKEY$
    IF tecla = "m" OR tecla = "M" THEN terminar = 1
    IF frame MOD 4 = 0 THEN
    IF tecla = "q" AND ky > 0  THEN ky = ky - 1: ponCursor(): BEEP 0.02, 12
    IF tecla = "a" AND ky < 12 THEN ky = ky + 1: ponCursor(): BEEP 0.02, 12
    IF tecla = "o" AND kx > 0  THEN kx = kx - 1: ponCursor(): BEEP 0.02, 12
    IF tecla = "p" AND kx < 19 THEN kx = kx + 1: ponCursor(): BEEP 0.02, 12
    END IF
    IF tecla = " " THEN
DIM sc AS UBYTE = 0
        FOR i = 1 TO 3
            IF cx(i) = kx AND cy(i) = ky AND cvi(i) > 0 THEN sc = i
        NEXT i
        IF sc > 0 THEN
            sel = sc: BEEP 0.03, 18
            textoPeq(8, 140, "COLONO " + STR$(sel) + " O2 " + STR$(co2(sel)) + " VIDA " + STR$(cvi(sel)) + "   ", 7)
        ELSEIF sel > 0 AND mapa(kx, ky) = 0 THEN
            cdx(sel) = kx: cdy(sel) = ky: cst(sel) = 6: BEEP 0.03, 24
        ELSE
DIM v AS UBYTE = mapa(kx, ky)
DIM mk AS UBYTE = marcada(kx, ky)
        IF mk > 0 THEN
            quitaMarca(mk): pintaSuelo(kx, ky): ponCursor()
        ELSEIF (v = 1 OR v = 2) AND nm < 5 THEN
            mx(nm) = kx: my(nm) = ky: mdu(nm) = 0
            IF v = 1 THEN mhp(nm) = 3 ELSE mhp(nm) = 4
            nm = nm + 1
            pintaSuelo(kx, ky): ponCursor()
        END IF
        END IF
    END IF

    IF frame MOD 6 = 0 THEN
        anim = (frame / 8) MOD 2
        FOR i = 1 TO 3
            IF cvi(i) > 0 AND cst(i) <> 5 THEN
                oxp(i) = cx(i): oyp(i) = cy(i)
                colono(i)
                IF cx(i) <> oxp(i) OR cy(i) <> oyp(i) THEN pintaSuelo(oxp(i), oyp(i))
            END IF
        NEXT i
        FOR i = 1 TO 3
            IF cvi(i) > 0 AND cst(i) <> 5 THEN
                ch = CH_C0 + anim
                IF cst(i) = 2 THEN ch = CH_CW
                PRINT AT OY+cy(i), OX+cx(i); PAPER 2; INK 0; FLASH (cfl(i) > 0 OR (cx(i) = kx AND cy(i) = ky)); CHR$(ch)
                IF sel = i AND (frame / 12) MOD 2 = 0 THEN textoPeq((OX+cx(i))*8, (OY+cy(i))*8, "S", 0)
            END IF
        NEXT i
    END IF

    IF frame MOD 10 = 0 THEN
        FOR i = 0 TO 3
            IF eon(i) = 1 THEN
                eox(i) = ex(i): eoy(i) = ey(i)
                bicho(i)
                IF ex(i) <> eox(i) OR ey(i) <> eoy(i) THEN pintaSuelo(eox(i), eoy(i)): ean(i) = 25
                DIM ef AS UBYTE = 0
                IF ean(i) > 0 THEN ean(i) = ean(i) - 10: ef = (frame / 10) MOD 2
                PRINT AT OY+ey(i), OX+ex(i); PAPER 2; INK 0; FLASH 0; CHR$(CH_B0 + (etp(i) = 1) * 9 + (etp(i) = 2) * 11 + edir(i) * (13 - etp(i) * 2) + ef)
            END IF
        NEXT i
    END IF

    IF frame MOD 900 = 450 AND nen < 4 THEN
        FOR i = 0 TO 3
            IF eon(i) = 0 THEN
                DIM ey2 AS BYTE = 4 + INT(RND * 5)
                DIM libre2 AS UBYTE = 1
                DIM u2 AS UBYTE
                FOR u2 = 0 TO 3
                    IF eon(u2) = 1 AND ex(u2) = 18 AND ey(u2) = ey2 THEN libre2 = 0
                NEXT u2
                IF libre2 = 1 AND mapa(18, ey2) = 0 THEN
                eon(i) = 1: ex(i) = 18: ey(i) = ey2: etp(i) = INT(RND * 3)
                nen = nen + 1: mensaje("ALGO SALE DE LA OQUEDAD"): BEEP 0.03, 0: BEEP 0.03, -5: BEEP 0.03, 0
                END IF
                EXIT FOR
            END IF
        NEXT i
    END IF

    IF frame MOD 1500 = 750 THEN tormenta()
    IF frame MOD 100 = 0 THEN hud()

    frame = frame + 1
    PAUSE 1
    IF nave = 0 OR nal = 0 THEN terminar = 2
LOOP WHILE terminar = 0

PRINT AT 10, 6; PAPER 0; INK 2; FLASH 0; "                    "
PRINT AT 11, 6; PAPER 0; INK 2; " FIN DE LA COLONIA   "
PRINT AT 12, 6; PAPER 0; INK 2; "                    "
PRINT AT 13, 6; PAPER 0; INK 2; " SOL "; sol; " PULSA UNA TECLA "
WHILE INKEY$ = "": WEND

BORDER 0: PAPER 0: INK 7: CLS
PRINT "MARTERED ZX - FIN"
