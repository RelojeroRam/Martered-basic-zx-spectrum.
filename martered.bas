' MARTERED ZX - prototipo 2, graficos UDG
' Espacio = tormenta, Q = salir

DIM cx(5) AS UBYTE
DIM cy(5) AS UBYTE
DIM mapa(20,13) AS UBYTE

' UDG en 65368: A colono, B roca, C nave ojo, D bicho
DIM udg AS UINTEGER = 65368
' A colono paso0 original piernas cortitas
POKE udg+0, 28:  POKE udg+1, 28:  POKE udg+2, 0:   POKE udg+3, 126
POKE udg+4, 126: POKE udg+5, 126: POKE udg+6, 36:  POKE udg+7, 36
' B roca
POKE udg+8, 0:   POKE udg+9, 60:  POKE udg+10, 126: POKE udg+11, 255
POKE udg+12, 255: POKE udg+13, 126: POKE udg+14, 60: POKE udg+15, 0
' C ojo nave
POKE udg+16, 60: POKE udg+17, 126: POKE udg+18, 219: POKE udg+19, 219
POKE udg+20, 126: POKE udg+21, 60: POKE udg+22, 0:  POKE udg+23, 0
' D bicho
POKE udg+24, 129: POKE udg+25, 66: POKE udg+26, 36: POKE udg+27, 24
POKE udg+28, 24:  POKE udg+29, 36: POKE udg+30, 66: POKE udg+31, 129
' E colono paso1 original piernas juntas
POKE udg+32, 28:  POKE udg+33, 28:  POKE udg+34, 0:   POKE udg+35, 126
POKE udg+36, 126: POKE udg+37, 126: POKE udg+38, 24:  POKE udg+39, 24

BORDER 2
PAPER 2: INK 0: CLS

FOR y = 5 TO 7
    FOR x = 0 TO 2
        PRINT AT y, x; PAPER 0; " "
    NEXT x
NEXT y
PRINT AT 6, 1; PAPER 0; INK 2; CHR$(146)

FOR i = 1 TO 5
    cx(i) = 4 + i
    cy(i) = 8
NEXT i

PRINT AT 21, 0; PAPER 2; INK 0; "MARTERED ZX  ESPACIO=TORMENTA"

DIM tecla AS STRING
DIM frame AS UBYTE = 0
DO
    tecla = INKEY$
    IF tecla = "q" OR tecla = "Q" THEN EXIT DO
    IF tecla = " " OR (frame MOD 200) = 199 THEN
        FOR n = 1 TO 12
            DIM rx AS UBYTE: rx = 6 + INT(RND * 14)
            DIM ry AS UBYTE: ry = INT(RND * 13)
            IF mapa(rx, ry) = 0 THEN
                mapa(rx, ry) = 1
                PRINT AT ry, rx; PAPER 2; INK 0; CHR$(145)
            END IF
        NEXT n
    END IF
    FOR i = 1 TO 5
        PRINT AT cy(i), cx(i); PAPER 2; " "
        DIM dx AS BYTE: dx = INT(RND * 3) - 1
        DIM dy AS BYTE: dy = INT(RND * 3) - 1
        DIM nx AS BYTE: nx = cx(i) + dx
        DIM ny AS BYTE: ny = cy(i) + dy
        IF nx >= 3 AND nx < 20 AND ny >= 0 AND ny < 13 THEN
            IF mapa(nx, ny) = 0 THEN
                cx(i) = nx: cy(i) = ny
            END IF
        END IF
        PRINT AT cy(i), cx(i); PAPER 2; INK 0; CHR$(144 + (frame MOD 2) * 4)
    NEXT i
    frame = frame + 1
    PAUSE 10
LOOP
