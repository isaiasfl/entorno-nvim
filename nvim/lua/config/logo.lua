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

-- Estado visible: filas ya «estampadas» y si los cursores estan encendidos.
local state = { rows = #fox, cursor = true }
local timer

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
  local mono_grid = state.cursor and mono or mono_hidden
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
  state.rows, state.cursor = #fox, true
end

--- Animacion de arranque: estampado fila a fila y tres parpadeos de cursor.
--- `redraw` repinta la pantalla de inicio; `visible` indica si sigue abierta.
function M.animate(redraw, visible)
  if #vim.api.nvim_list_uis() == 0 or vim.env.ENTORNO_ANIMACION == "0" then
    return
  end
  stop()
  state.rows, state.cursor = 0, true
  local tick = 0
  timer = vim.uv.new_timer()
  timer:start(0, 40, vim.schedule_wrap(function()
    if not timer then
      return
    end
    if not visible() then
      return stop()
    end
    tick = tick + 1
    if state.rows < #fox then
      state.rows = state.rows + 1
    else
      -- Tras el estampado, cada 13 pasos (~0,5 s) cambia el cursor: 3 parpadeos.
      local phase = math.floor((tick - #fox) / 13)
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
