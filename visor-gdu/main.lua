-- UDG ZX EDITOR: rejilla 8x8 + raton + ficha de datos para volcar al codigo.
-- Clic pinta, clic derecho borra, clic central invierte el pixel.
-- 1-8 slot, C limpiar, I invertir, flechas desplazar,
-- A copia ascii, B copia basic, L copia lua, E exporta udgs.bas + udgs.lua, Q salir.

local W, H = 320, 240
local GX, GY, CS = 6, 18, 16          -- rejilla: origen y tamaño de celda
local BX, BY = 140, 28                -- columna hex/dec/binario
local RX = 210                        -- columna derecha: vistas + pokes
local PY0 = 150                       -- panel inferior
local UDG0 = 65368                    -- inicio de UDGs en el ZX

-- ================= FUENTE 3x5 (la misma familia que el juego) =================
local GL = {
A={".#.","#.#","###","#.#","#.#"}, B={"##.","#.#","##.","#.#","##."},
C={".##","#..","#..","#..",".##"}, D={"##.","#.#","#.#","#.#","##."},
E={"###","#..","##.","#..","###"}, F={"###","#..","##.","#..","#.."},
G={".##","#..","#.#","#.#",".##"}, H={"#.#","#.#","###","#.#","#.#"},
I={"###",".#.",".#.",".#.","###"}, J={"..#","..#","..#","#.#",".#."},
K={"#.#","#.#","##.","#.#","#.#"}, L={"#..","#..","#..","#..","###"},
M={"#...#","##.##","#.#.#","#...#","#...#"}, N={"#...#","##..#","#.#.#","#..##","#...#"},
O={".##","#.#","#.#","#.#",".##"}, P={"##.","#.#","##.","#..","#.."},
Q={".##","#.#","#.#",".##","..#"}, R={"##.","#.#","##.","#.#","#.#"},
S={".##","#..",".##","..#","##."}, T={"###",".#.",".#.",".#.",".#."},
U={"#.#","#.#","#.#","#.#","###"}, V={"#.#","#.#","#.#","#.#",".#."},
W={"#...#","#...#","#.#.#","##.##","#...#"}, X={"#.#","#.#",".#.","#.#","#.#"},
Y={"#.#","#.#",".#.",".#.",".#."}, Z={"###","..#",".#.","#..","###"},
["0"]={".##","#.#","#.#","#.#",".##"}, ["1"]={".#.","##.",".#.",".#.","###"},
["2"]={"##.","..#",".##","#..","###"}, ["3"]={"###","..#",".##","..#","###"},
["4"]={"#.#","#.#","###","..#","..#"}, ["5"]={"###","#..","##.","..#","##."},
["6"]={".##","#..","###","#.#",".##"}, ["7"]={"###","..#","..#",".#.",".#."},
["8"]={".##","#.#",".##","#.#",".##"}, ["9"]={".##","#.#",".##","..#","..#"},
[" "]={"...","...","...","...","..."}, ["."]={"...","...","...","...",".#."},
[","]={"...","...","...",".#.",".#."}, [":"]={"...",".#.","...",".#.","..."},
["-"]={"...","...","###","...","..."}, ["+"]={"...",".#.","###",".#.","..."},
["="]={"...","###","...","###","..."}, ["("]={".#.","#..","#..","#..",".#."},
[")"]={".#.","..#","..#","..#",".#."}, ["{"]={".#.","#..","#..","#..",".#."},
["}"]={".#.","..#","..#","..#",".#."}, ["/"]={"..#","..#",".#.","#..","#.."},
["!"]={".#.",".#.",".#.","...",".#."}, ["?"]={"###","..#",".##","...",".#."},
["$"]={"#.#","###","#.#","...","..."},
}
local function norm(t)
    t = tostring(t):upper()
    return (t:gsub("Á","A"):gsub("É","E"):gsub("Í","I"):gsub("Ó","O"):gsub("Ú","U"):gsub("Ñ","N"))
end
local function fancho(t, px)
    local w = 0
    for i = 1, #t do local g = GL[t:sub(i,i)] or GL[" "] w = w + #g[1] + 1 end
    return (w > 0 and w - 1 or 0) * (px or 1)
end
local function fp(t, x, y, px, r, g, b)
    t = norm(t); px = px or 1
    if r then love.graphics.setColor(r, g, b, 1) end
    local cx = x
    for i = 1, #t do
        local gl = GL[t:sub(i,i)] or GL[" "]
        for fy = 1, 5 do
            local row = gl[fy]
            for fx = 1, #row do
                if row:sub(fx,fx) == "#" then
                    love.graphics.rectangle("fill", cx+(fx-1)*px, y+(fy-1)*px, px, px)
                end
            end
        end
        cx = cx + (#gl[1]+1)*px
    end
end

-- ================= DATOS =================
local function byteFila(b)
    local f = {}
    for c = 1, 8 do f[c] = math.floor(b / 2^(8-c)) % 2 end
    return f
end
local spr = {}
for s = 1, 8 do spr[s] = {} for r = 1, 8 do spr[s][r] = {0,0,0,0,0,0,0,0} end end
-- precarga: las tres poses del colono del MARTERED (paso0, paso1, picando)
local precarga = { {28,0,92,126,126,62,62,32}, {28,0,92,126,126,62,62,4}, {28,0,92,126,126,62,62,36} }
for s, bytes in ipairs(precarga) do
    for r, b in ipairs(bytes) do spr[s][r] = byteFila(b) end
end
local slot = 0
local msg, msg2 = "", ""

local function filaByte(m, r)
    local v = 0
    for c = 1, 8 do v = v * 2 + m[r][c] end
    return v
end
local function bytes(m)
    local t = {}
    for r = 1, 8 do t[r] = filaByte(m, r) end
    return t
end
local function hex2(n) return string.format("%02X", n) end
local function bits(m, r)
    local s = ""
    for c = 1, 8 do s = s .. m[r][c] end
    return s
end
local function ascii(m, r) return (bits(m, r):gsub("1", "#"):gsub("0", ".")) end
local function listaDec(m) return table.concat(bytes(m), ",") end
local function listaLua(m) return "{" .. listaDec(m) .. "}" end
local function pokeAbs(m, s)
    local t = {}
    for r = 1, 8 do t[r] = "POKE " .. (UDG0 + (s-1)*8 + r-1) .. "," .. filaByte(m, r) end
    return t
end

-- ================= PORTAPAPELES Y EXPORT =================
local function copiaAscii()
    local m = spr[slot+1]; local t = {}
    for r = 1, 8 do t[r] = ascii(m, r) end
    love.system.setClipboardText(table.concat(t, "\n"))
    msg = "COPIADO ASCII 8 LINEAS"; msg2 = ""
end
local function copiaBasic()
    local m = spr[slot+1]; local t = {}
    t[1] = "' slot " .. slot .. " = CHR$ " .. (144+slot) .. "  (UDG+" .. (slot*8) .. ")"
    for r = 1, 8 do t[r+1] = "POKE " .. (UDG0 + slot*8 + r-1) .. "," .. filaByte(m, r) end
    love.system.setClipboardText(table.concat(t, "\n"))
    msg = "COPIADO BLOQUE BASIC"; msg2 = ""
end
local function copiaLua()
    local m = spr[slot+1]; local t = {}
    t[1] = "-- CHR$ " .. (144+slot)
    for r = 1, 8 do t[r+1] = "-- " .. ascii(m, r) end
    t[10] = "local udg" .. (144+slot) .. " = " .. listaLua(m)
    love.system.setClipboardText(table.concat(t, "\n"))
    msg = "COPIADO TABLA LUA"; msg2 = ""
end
local function exporta()
    local bas, lua = {}, {}
    bas[1] = "' udgs.bas - UDG ZX EDITOR - MARTERED"
    bas[2] = "' 8 sprites en 65368 = CHR$ 144..151"
    bas[3] = "DIM udg AS UINTEGER = 65368"
    lua[1] = "-- udgs.lua - UDG ZX EDITOR - MARTERED"
    lua[2] = "-- bytes por fila de CHR$ 144..151"
    lua[3] = "local M = {"
    local nb, nl = 3, 3
    for s = 1, 8 do
        local m = spr[s]
        nb = nb+1; bas[nb] = "' slot " .. (s-1) .. " = CHR$ " .. (143+s)
        for r = 1, 8 do nb = nb+1; bas[nb] = "' " .. ascii(m, r) end
        for r = 1, 8 do nb = nb+1; bas[nb] = "POKE udg+" .. ((s-1)*8 + r-1) .. "," .. filaByte(m, r) end
        nl = nl+1; lua[nl] = "  -- CHR$ " .. (143+s)
        for r = 1, 8 do nl = nl+1; lua[nl] = "  -- " .. ascii(m, r) end
        nl = nl+1; lua[nl] = "  [" .. (143+s) .. "] = {" .. listaDec(m) .. "},"
    end
    nl = nl+1; lua[nl] = "}"
    nl = nl+1; lua[nl] = "return M"
    love.filesystem.write("udgs.bas", table.concat(bas, "\n") .. "\n")
    love.filesystem.write("udgs.lua", table.concat(lua, "\n") .. "\n")
    msg = "EXPORTADO udgs.bas Y udgs.lua"
    msg2 = love.filesystem.getSaveDirectory()
    if #msg2 > 78 then msg2 = "..." .. msg2:sub(#msg2-74) end
    print(msg, love.filesystem.getSaveDirectory())
end

-- ================= EDICION =================
local function celdaMouse(mx, my)
    local c = math.floor((mx-GX)/CS); local r = math.floor((my-GY)/CS)
    if c < 0 or c > 7 or r < 0 or r > 7 then return nil end
    return r+1, c+1
end
local function pinta(r, c, v) spr[slot+1][r][c] = v end
local function limpiar() for r = 1, 8 do spr[slot+1][r] = {0,0,0,0,0,0,0,0} end msg = "SLOT LIMPIO" end
local function invertir()
    for r = 1, 8 do for c = 1, 8 do
        spr[slot+1][r][c] = 1 - spr[slot+1][r][c]
    end end
    msg = "INVERTIDO"
end
local function desplaza(dx, dy)
    local m = spr[slot+1]; local n = {}
    for r = 1, 8 do n[r] = {}
        for c = 1, 8 do
            local sr, sc = r - dy, c - dx
            n[r][c] = (sr >= 1 and sr <= 8 and sc >= 1 and sc <= 8) and m[sr][sc] or 0
        end
    end
    spr[slot+1] = n
end

-- ================= BOTONES =================
local BTN = {
    {t="C CLR",  f=limpiar},  {t="I INV",  f=invertir}, {t="A ASCII", f=copiaAscii},
    {t="B BASIC", f=copiaBasic}, {t="L LUA", f=copiaLua}, {t="E EXPORT", f=exporta},
}
for i, b in ipairs(BTN) do b.x = 4 + (i-1)*52; b.y = 176; b.w = 50; b.h = 12 end
local TABX, TABY, TABW, TABH = 190, 3, 13, 10

-- ================= VIDEO =================
local canvas, esc, ox, oy = nil, 2, 0, 0
local function resize(w, h)
    local s = math.min(w/W, h/H)
    if s >= 1 then s = math.floor(s) end
    esc = s; ox = math.floor((w - W*s)/2); oy = math.floor((h - H*s)/2)
end
local function aLocal(x, y) return (x-ox)/esc, (y-oy)/esc end

function love.load()
    love.graphics.setDefaultFilter("nearest", "nearest")
    canvas = love.graphics.newCanvas(W, H)
    canvas:setFilter("nearest", "nearest")
    resize(love.graphics.getDimensions())
end
function love.resize(w, h) resize(w, h) end

-- ================= ENTRADA =================
local pintando = nil
function love.mousepressed(x, y, b)
    local mx, my = aLocal(x, y)
    for i = 0, 7 do
        local tx = TABX + i*15
        if mx >= tx and mx <= tx+TABW and my >= TABY and my <= TABY+TABH then
            slot = i; msg = "SLOT " .. i .. "  CHR$ " .. (144+i); return
        end
    end
    for _, btn in ipairs(BTN) do
        if mx >= btn.x and mx <= btn.x+btn.w and my >= btn.y and my <= btn.y+btn.h then
            btn.f(); return
        end
    end
    local r, c = celdaMouse(mx, my)
    if r then
        pintando = b
        if b == 1 then pinta(r, c, 1)
        elseif b == 2 then pinta(r, c, 0)
        elseif b == 3 then pinta(r, c, 1 - spr[slot+1][r][c]) end
    end
end
function love.mousemoved(x, y)
    if not pintando then return end
    local mx, my = aLocal(x, y)
    local r, c = celdaMouse(mx, my)
    if r then
        if pintando == 1 then pinta(r, c, 1)
        elseif pintando == 2 then pinta(r, c, 0)
        elseif pintando == 3 then pinta(r, c, 1 - spr[slot+1][r][c]) end
    end
end
function love.mousereleased() pintando = nil end
function love.keypressed(k)
    if k == "q" or k == "escape" then love.event.quit() end
    if k >= "1" and k <= "8" then slot = tonumber(k)-1; msg = "SLOT " .. slot end
    if k == "c" then limpiar() end
    if k == "i" then invertir() end
    if k == "a" then copiaAscii() end
    if k == "b" then copiaBasic() end
    if k == "l" then copiaLua() end
    if k == "e" then exporta() end
    if k == "left"  then desplaza(-1, 0) end
    if k == "right" then desplaza(1, 0) end
    if k == "up"    then desplaza(0, -1) end
    if k == "down"  then desplaza(0, 1) end
end

-- ================= DIBUJO =================
local function drawSpr(m, x, y, px)
    love.graphics.setColor(1, 0, 0, 1)
    love.graphics.rectangle("fill", x, y, 8*px, 8*px)
    love.graphics.setColor(0, 0, 0, 1)
    for r = 1, 8 do for c = 1, 8 do
        if m[r][c] == 1 then love.graphics.rectangle("fill", x+(c-1)*px, y+(r-1)*px, px, px) end
    end end
end
function love.draw()
    love.graphics.setCanvas(canvas)
    love.graphics.origin()
    love.graphics.clear(0, 0, 0, 1)
    local m = spr[slot+1]
    -- cabecera: titulo y slots
    fp("UDG ZX EDITOR", 4, 5, 1, 1, 0, 0)
    for i = 0, 7 do
        local tx = TABX + i*15
        if i == slot then
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.rectangle("fill", tx, TABY, TABW, TABH)
            fp(tostring(i+1), tx+5, TABY+3, 1, 0, 0, 0)
        else
            love.graphics.setColor(1, 0, 0, 1)
            love.graphics.rectangle("line", tx+0.5, TABY+0.5, TABW-1, TABH-1)
            fp(tostring(i+1), tx+5, TABY+3, 1, 1, 0, 0)
        end
    end
    -- rejilla con letras de fila y numeros de columna
    for r = 0, 7 do fp(string.char(65+r), 1, GY+r*CS+5, 1, 1, 0, 0) end
    for c = 0, 7 do fp(tostring(c+1), GX+c*CS+6, 12, 1, 1, 0, 0) end
    drawSpr(m, GX, GY, CS)
    love.graphics.setColor(0.45, 0, 0, 1)
    for i = 1, 7 do
        love.graphics.rectangle("fill", GX+i*CS, GY, 1, 8*CS)
        love.graphics.rectangle("fill", GX, GY+i*CS, 8*CS, 1)
    end
    local mx, my = aLocal(love.mouse.getPosition())
    local hr, hc = celdaMouse(mx, my)
    if hr then
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.rectangle("line", GX+(hc-1)*CS+0.5, GY+(hr-1)*CS+0.5, CS-1, CS-1)
    end
    -- columna central: hex, dec y binario fila a fila
    fp("HX DEC BINARIO", BX, 18, 1, 1, 1, 1)
    for r = 1, 8 do
        local b = filaByte(m, r)
        fp(hex2(b) .. " " .. string.format("%3d", b) .. " " .. bits(m, r), BX, BY+(r-1)*10, 1, 1, 0, 0)
    end
    for r = 1, 8 do fp(ascii(m, r), BX, 104+(r-1)*5, 1, 1, 0, 0) end
    -- columna derecha: vistas, identidad del slot y pokes
    drawSpr(m, RX, 18, 4); drawSpr(m, RX+40, 26, 2); drawSpr(m, RX+64, 34, 1)
    fp("CHR$ " .. (144+slot), RX, 60, 1, 1, 1, 1)
    fp("ADDR " .. (UDG0 + slot*8), RX, 68, 1, 1, 0, 0)
    fp("UDG+" .. (slot*8), RX, 76, 1, 1, 0, 0)
    for r = 1, 8 do
        fp("POKE " .. (UDG0 + slot*8 + r-1) .. "," .. filaByte(m, r), RX, 88+(r-1)*8, 1, 1, 0, 0)
    end
    -- panel inferior: volcados listos para pegar
    love.graphics.setColor(1, 0, 0, 1)
    love.graphics.rectangle("line", 0.5, PY0+0.5, W-1, H-PY0-1)
    fp("DEC " .. listaDec(m), 4, 154, 1, 1, 0, 0)
    fp("LUA " .. listaLua(m), 4, 162, 1, 1, 0, 0)
    for _, b in ipairs(BTN) do
        love.graphics.setColor(0, 0, 0, 1)
        love.graphics.rectangle("fill", b.x, b.y, b.w, b.h)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.rectangle("line", b.x+0.5, b.y+0.5, b.w-1, b.h-1)
        fp(b.t, b.x+math.floor((b.w-fancho(b.t,1))/2), b.y+4, 1, 1, 0, 0)
    end
    fp("CLIC PINTA DCHO BORRA FLECHAS MUEVEN 1-8 SLOT", 4, 194, 1, 1, 0, 0)
    if msg  ~= "" then fp(msg,  4, 204, 1, 1, 1, 1) end
    if msg2 ~= "" then fp(msg2, 4, 212, 1, 1, 1, 1) end
    -- a pantalla
    love.graphics.setCanvas()
    love.graphics.origin()
    love.graphics.clear(0, 0, 0, 1)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.draw(canvas, ox, oy, 0, esc, esc)
end