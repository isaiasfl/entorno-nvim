-- Logo de la pantalla de inicio: zorro (mascota) y «if" (marca Ifuru) en pixel art.
-- Cada celda «▀» pinta dos pixeles: arriba con el color de letra, abajo con el fondo.
local M = {}

-- O naranja, C crema, E tinta fija (ojos y nariz), K color de letra del tema, . fondo.
local fox = {
  ".O................O.",
  ".OO..............OO.",
  ".OCO............OCO.",
  ".OCCO..........OCCO.",
  ".OCCOOOOOOOOOOOOCCO.",
  ".OOOOOOOOOOOOOOOOOO.",
  "OOOOOOOOOOOOOOOOOOOO",
  "OOOOEEOOOOOOOOEEOOOO",
  "OOOOEEOOOOOOOOEEOOOO",
  "OCCCEECCCCCCCCEECCCO",
  ".CCCCCCCCCCCCCCCCCC.",
  "..CCCCCCCEECCCCCCC..",
  "...CCCCCCCCCCCCCC...",
  ".....CCCCCCCCCC.....",
  ".......CCCCCC.......",
  ".........CC.........",
}

local mono = {
  "OOO.....KKKKKK.",
  "OOO....KKKKKKK.",
  "OOO....KKK.....",
  ".......KKK.....",
  "KKK..KKKKKKKK..",
  "KKK..KKKKKKKK..",
  "KKK....KKK.....",
  "KKK....KKK.....",
  "KKK....KKK.....",
  "KKK....KKK.....",
  "KKK....KKK.....",
  "KKK....KKK.....",
  "KKK....KKK.....",
  "KKK....KKK.....",
  "KKK....KKK.....",
  "KKK....KKK.....",
}

local GAP = 6
M.width = #fox[1] + GAP + #mono[1]
M.height = #fox / 2

-- Estado visible: filas del zorro ya «estampadas», cuadricula de la «if" mientras
-- caen sus piezas (nil = completa) y si los cursores estan encendidos.
local state = { rows = #fox, mono = nil, cursor = true }
local timer

-- Piezas de la «if" en orden de caida: palote de la i, palote de la f, barra,
-- gancho y, al final, el punto naranja. Cada una es una lista de {fila, columna}.
local function piece(test)
  local cells = {}
  for r, line in ipairs(mono) do
    for c = 1, #line do
      if line:sub(c, c) ~= "." and test(r, c) then
        table.insert(cells, { r, c, line:sub(c, c) })
      end
    end
  end
  return cells
end

-- Formas de Tetris: «|» i, «|» f, «___» barra, «┌──» gancho y el punto.
local pieces = {
  piece(function(r, c) return c <= 3 and r >= 5 end),
  piece(function(r, c) return c >= 8 and c <= 10 and r >= 7 end),
  piece(function(r, c) return (r == 5 or r == 6) and c >= 6 end),
  piece(function(r, c) return r <= 4 and c >= 7 end),
  piece(function(r, c) return c <= 3 and r <= 3 end),
}

-- Color de cada pieza mientras cae, como en el Tetris: cian, amarillo, morado y
-- verde; el punto conserva su naranja.
local piece_colors = { "A", "Y", "P", "G", "O" }

-- Compone la «if" con las piezas ya colocadas y la que cae desplazada `dy` filas;
-- con `colored`, cada pieza usa su color de Tetris en vez del definitivo.
local function compose(landed, falling, dy, colored)
  local rows = {}
  for r = 1, #mono do rows[r] = {} for c = 1, #mono[1] do rows[r][c] = "." end end
  local function place(index, offset)
    for _, cell in ipairs(pieces[index]) do
      local r = cell[1] + offset
      if r >= 1 and r <= #mono then rows[r][cell[2]] = colored and piece_colors[index] or cell[3] end
    end
  end
  for index = 1, landed do place(index, 0) end
  if falling then place(falling, dy) end
  for r = 1, #mono do rows[r] = table.concat(rows[r]) end
  return rows
end
-- Las piezas, todas colocadas, deben reconstruir la «if" exacta: sin huecos ni sobras.
assert(table.concat(compose(#pieces)) == table.concat(mono), "las piezas del logo no forman la «if»")

local function cursor_off(grid, positions)
  local copy = vim.deepcopy(grid)
  for _, p in ipairs(positions) do
    local row, first, last, fill = p[1], p[2], p[3], p[4]
    copy[row] = copy[row]:sub(1, first - 1) .. fill:rep(last - first + 1) .. copy[row]:sub(last + 1)
  end
  return copy
end

local fox_closed = cursor_off(fox, {
  { 8, 5, 6, "O" }, { 8, 15, 16, "O" },
  { 9, 5, 6, "O" }, { 9, 15, 16, "O" },
  { 10, 5, 6, "C" }, { 10, 15, 16, "C" },
})
local mono_hidden = cursor_off(mono, { { 1, 1, 3, "." }, { 2, 1, 3, "." }, { 3, 1, 3, "." } })

local function hex(value, fallback)
  return value and string.format("#%06x", value) or fallback
end

local function group(top, bottom)
  return "IFLPx" .. (top == "." and "T" or top) .. (bottom == "." and "T" or bottom)
end

--- Define los grupos de color segun el tema activo (fondo y letra de Normal).
function M.define_highlights()
  local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
  local colors = {
    O = "#f39a1f",
    C = "#f4ebdd",
    E = "#1e2433",
    K = hex(normal.fg, "#e6e6e6"),
    A = "#3fc1e8",
    Y = "#f5d547",
    P = "#a970e8",
    G = "#5bd18b",
    ["."] = hex(normal.bg, "NONE"),
  }
  for top, fg in pairs(colors) do
    for bottom, bg in pairs(colors) do
      vim.api.nvim_set_hl(0, group(top, bottom), { fg = fg, bg = bg })
    end
  end
end

--- Devuelve las lineas del logo y, por linea, los tramos {inicio_byte, fin_byte, grupo}.
function M.lines()
  local fox_grid = state.cursor and fox or fox_closed
  local mono_grid = state.mono or (state.cursor and mono or mono_hidden)
  local result, spans = {}, {}
  for row = 1, M.height do
    local text, line_spans = "", {}
    local function add(grid)
      local top_line, bottom_line = grid[row * 2 - 1], grid[row * 2]
      for column = 1, #top_line do
        local top = row * 2 - 1 <= state.rows and top_line:sub(column, column) or "."
        local bottom = row * 2 <= state.rows and bottom_line:sub(column, column) or "."
        if top == "." and bottom == "." then
          text = text .. " "
        else
          table.insert(line_spans, { #text, #text + #"▀", group(top, bottom) })
          text = text .. "▀"
        end
      end
    end
    add(fox_grid)
    text = text .. string.rep(" ", GAP)
    add(mono_grid)
    result[row], spans[row] = text, line_spans
  end
  return result, spans
end

local function stop()
  if timer and not timer:is_closing() then
    timer:stop()
    timer:close()
  end
  timer = nil
  state.rows, state.mono, state.cursor = #fox, nil, true
end

local function lowest_row(cells)
  local lowest = 0
  for _, cell in ipairs(cells) do lowest = math.max(lowest, cell[1]) end
  return lowest
end

--- Animacion de arranque: el zorro se estampa, las piezas de la «if" caen una a
--- una (el punto el ultimo) y los cursores parpadean tres veces.
--- `redraw` repinta la pantalla de inicio; `visible` indica si sigue abierta.
function M.animate(redraw, visible)
  if #vim.api.nvim_list_uis() == 0 or vim.env.ENTORNO_ANIMACION == "0" then
    return
  end
  stop()
  state.rows, state.cursor, state.mono = 0, true, compose(0)
  local falling, dy, blink_tick, sweep = 1, -lowest_row(pieces[1]), 0, 0
  local colored = compose(#pieces, nil, 0, true)
  timer = vim.uv.new_timer()
  timer:start(0, 55, vim.schedule_wrap(function()
    if not timer then
      return
    end
    if not visible() then
      return stop()
    end
    if state.rows < #fox then
      state.rows = math.min(#fox, state.rows + 2)
    elseif falling <= #pieces then
      -- Cae un pixel por paso (55 ms); al tocar su sitio queda fija y sale la siguiente.
      dy = math.min(0, dy + 1)
      state.mono = compose(falling - 1, falling, dy, true)
      if dy == 0 then
        falling = falling + 1
        if pieces[falling] then dy = -lowest_row(pieces[falling]) end
      end
    elseif sweep < #mono then
      -- Onda de color de arriba abajo: cada fila pasa del color de Tetris al definitivo.
      sweep = sweep + 1
      local rows = {}
      for r = 1, #mono do rows[r] = r <= sweep and mono[r] or colored[r] end
      state.mono = rows
    else
      state.mono = nil
      -- Cada 9 pasos (~0,5 s) cambia el cursor: 3 parpadeos y fin.
      blink_tick = blink_tick + 1
      local phase = math.floor(blink_tick / 9)
      if phase >= 6 then
        stop()
        return redraw()
      end
      state.cursor = phase % 2 == 0
    end
    redraw()
  end))
end

return M
