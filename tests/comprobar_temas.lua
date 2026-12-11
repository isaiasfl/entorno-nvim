local root = assert(vim.env.ENTORNO_NVIM_ROOT, "falta la raiz del repositorio")
local state_file = assert(vim.env.ENTORNO_NVIM_THEME_STATE, "falta el estado temporal de temas")
local theme = require("config.theme")

local function mapping(lhs)
  return vim.fn.maparg(lhs, "n", false, true)
end

local function highlight(name)
  return vim.api.nvim_get_hl(0, { name = name, link = false })
end

local function assert_highlight(name)
  assert(next(highlight(name)) ~= nil, "highlight sin definicion: " .. name)
end

local function signature(name)
  local value = highlight(name)
  return table.concat({ value.fg or "", value.bg or "", value.sp or "", value.bold and "b" or "", value.italic and "i" or "" }, ":")
end

local function assert_semantic_variety(id)
  local treesitter_groups = {
    "@keyword",
    "@variable",
    "@variable.parameter",
    "@function",
    "@type",
    "@property",
    "@tag",
    "@tag.attribute",
    "@string",
    "@number",
    "@comment",
  }
  local distinct = {}
  for _, group in ipairs(treesitter_groups) do
    assert_highlight(group)
    distinct[signature(group)] = true
  end
  assert(vim.tbl_count(distinct) >= 6, id .. " no diferencia suficientemente los grupos Tree-sitter")

  -- Neovim 0.12 enlaza los tipos semanticos con sus capturas Tree-sitter.
  -- Los temas modernos pueden dejar un grupo LSP vacio deliberadamente para
  -- que Tree-sitter conserve la prioridad, especialmente en variables.
  local semantic_fallbacks = {
    ["@lsp.type.variable"] = "@variable",
    ["@lsp.type.parameter"] = "@variable.parameter",
    ["@lsp.type.function"] = "@function",
    ["@lsp.type.type"] = "@type",
    ["@lsp.type.interface"] = "@type",
    ["@lsp.type.property"] = "@property",
  }
  for group, fallback in pairs(semantic_fallbacks) do
    assert(vim.fn.hlexists(group) == 1, "grupo semantico inexistente: " .. group)
    local semantic = highlight(group)
    if next(semantic) == nil then
      assert_highlight(fallback)
    else
      distinct[signature(group)] = true
    end
  end

  for _, group in ipairs({
    "DiagnosticError",
    "DiagnosticWarn",
    "DiagnosticInfo",
    "DiagnosticHint",
    "DiagnosticSignError",
    "DiagnosticUnderlineError",
    "FzfLuaNormal",
    "FzfLuaBorder",
    "NvimTreeNormal",
    "NvimTreeFolderName",
    "NvimTreeRootFolder",
  }) do
    assert_highlight(group)
  end
end

assert(theme.default == "catppuccin", "el ID predeterminado no es catppuccin")
assert(theme.current == "catppuccin", "el arranque sin estado no usa catppuccin")
assert(vim.g.colors_name == "catppuccin-mocha", "el tema predeterminado no es Catppuccin Mocha")
assert(theme.state_path() == state_file, "el test no usa el estado temporal")

local theme_mapping = mapping(" ut")
assert(theme_mapping.desc == "Seleccionar tema visual", "leader+ut no tiene la descripcion esperada")
assert(type(theme_mapping.callback) == "function", "leader+ut no usa un callback")

assert(theme.read() == "catppuccin", "un estado inexistente no usa el fallback")
vim.fn.mkdir(vim.fs.dirname(state_file), "p")
vim.fn.writefile({}, state_file)
assert(theme.read() == "catppuccin", "un estado vacio no usa el fallback")
vim.fn.writefile({ "desconocido" }, state_file)
assert(theme.read() == "catppuccin", "un estado desconocido no usa el fallback")

require("lazy").load({ plugins = { "fzf-lua", "nvim-tree.lua" } })
local fzf = require("fzf-lua")
local original_exec = fzf.fzf_exec
local labels, picker
fzf.fzf_exec = function(contents, options)
  labels, picker = contents, options
end
theme_mapping.callback()
fzf.fzf_exec = original_exec

assert(type(labels) == "table" and #labels == #theme.order, "leader+ut no abre el selector con todos los temas")
assert(labels[1] == "Catppuccin Mocha" and labels[2] == "Catppuccin Macchiato" and vim.tbl_contains(labels, "Dracula") and vim.tbl_contains(labels, "Oxocarbon"), "nombres del selector incorrectos")
-- Vista previa en vivo: moverse aplica el tema sin guardarlo; Esc lo restaura.
picker.preview({ "Kanagawa Wave" })
assert(theme.current == "kanagawa", "la vista previa no aplico Kanagawa")
assert(vim.fn.readfile(state_file)[1] ~= "kanagawa", "la vista previa no debe guardar el tema")
picker.winopts.on_close()
assert(theme.current ~= "kanagawa", "Esc no restauro el tema anterior")
picker.preview({ "Tokyo Night" })
picker.actions.enter({ "Tokyo Night" })
picker.winopts.on_close()
assert(theme.current == "tokyo", "el selector no aplico Tokyo Night")
assert(vim.g.colors_name == "tokyonight-night", "el selector no uso la variante night")
assert(vim.fn.readfile(state_file)[1] == "tokyo", "el selector no persistio el ID tokyo")

local fixture = root .. "/tests/fixtures/treesitter/ejemplo.tsx"
vim.cmd("edit " .. vim.fn.fnameescape(fixture))
assert(vim.bo.filetype == "typescriptreact", "el fixture no se detecto como TSX")
assert(vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()], "Tree-sitter no esta activo en el fixture TSX")
local parser = vim.treesitter.get_parser(0, "tsx")
assert(parser and #parser:parse(true) > 0, "el parser TSX no genero un arbol")

local captures = {}
for row = 0, vim.api.nvim_buf_line_count(0) - 1 do
  local line = vim.api.nvim_buf_get_lines(0, row, row + 1, false)[1]
  for column = 0, #line do
    for _, capture in ipairs(vim.treesitter.get_captures_at_pos(0, row, column)) do
      captures[capture.capture] = true
    end
  end
end
for _, capture in ipairs({ "keyword", "variable", "variable.parameter", "function", "type", "tag.attribute", "string", "number", "comment" }) do
  assert(captures[capture], "el fixture TSX no ejercita @" .. capture)
end
assert(captures.property or captures["variable.member"], "el fixture TSX no ejercita una propiedad")
assert(captures.tag or captures["tag.builtin"], "el fixture TSX no ejercita una etiqueta JSX")

local expected_schemes = {
  catppuccin = "catppuccin-mocha", catppuccin_macchiato = "catppuccin-macchiato", catppuccin_frappe = "catppuccin-frappe",
  tokyo = "tokyonight-night", tokyo_storm = "tokyonight-storm", tokyo_moon = "tokyonight-moon",
  -- kanagawa-wave es el alias de entrada; el plugin registra el nombre
  -- canonico del colorscheme aplicado como "kanagawa".
  kanagawa = "kanagawa", kanagawa_dragon = "kanagawa",
  gruvbox = "gruvbox", gruvbox_soft = "gruvbox", rosepine = "rose-pine", rosepine_moon = "rose-pine",
  everforest = "everforest", nightfox = "nightfox", onedark = "onedark", onedark_darker = "onedark",
  vscode = "vscode", dracula = "dracula", nord = "nord", solarized = "solarized", monokai = "monokai-pro",
  ayu = "ayu", ayu_mirage = "ayu", material = "material", nordic = "nordic", cyberdream = "cyberdream",
  flexoki = "flexoki", oxocarbon = "oxocarbon",
  catppuccin_latte = "catppuccin-latte", tokyo_day = "tokyonight-day", kanagawa_lotus = "kanagawa",
  rosepine_dawn = "rose-pine", gruvbox_light = "gruvbox", everforest_light = "everforest", dayfox = "dayfox",
  onedark_light = "onedark", vscode_light = "vscode", solarized_light = "solarized", ayu_light = "ayu",
  flexoki_light = "flexoki",
}
local backgrounds = {}
for _, id in ipairs(theme.order) do
  assert(theme.apply(id) == id, "no se pudo aplicar " .. id)
  assert(vim.g.colors_name == expected_schemes[id], "colorscheme incorrecto para " .. id)
  -- Las variantes que comparten colorscheme deben distinguirse por su fondo.
  local bg = highlight("Normal").bg
  assert(bg and not backgrounds[bg], id .. " no se distingue de otro tema (fondo repetido)")
  backgrounds[bg] = id
  local ok, err = pcall(assert_semantic_variety, id)
  assert(ok, id .. ": " .. tostring(err))
end

-- Tras un tema claro, uno oscuro vuelve a fondo oscuro (y al revés).
theme.apply("catppuccin_latte")
assert(vim.o.background == "light", "un tema claro no deja background=light")
theme.apply("catppuccin")
assert(vim.o.background == "dark", "volver a un tema oscuro no restaura background=dark")

assert(theme.apply("invalido") == "catppuccin", "apply no protege frente a IDs desconocidos")
assert(vim.g.colors_name == "catppuccin-mocha", "apply no recupera Catppuccin ante un ID desconocido")
theme.apply("kanagawa", { persist = true })
assert(vim.fn.readfile(state_file)[1] == "kanagawa", "apply no persistio Kanagawa")
