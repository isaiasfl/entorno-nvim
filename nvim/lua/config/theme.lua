local M = {}

local default_id = "catppuccin"

-- before(): ajustes previos al colorscheme para las variantes que lo necesitan.
local themes = {
  catppuccin = {
    label = "Catppuccin Mocha",
    plugin = "catppuccin",
    colorscheme = "catppuccin-mocha",
  },
  catppuccin_macchiato = { label = "Catppuccin Macchiato", plugin = "catppuccin", colorscheme = "catppuccin-macchiato" },
  catppuccin_frappe = { label = "Catppuccin Frappé", plugin = "catppuccin", colorscheme = "catppuccin-frappe" },
  tokyo = {
    label = "Tokyo Night",
    plugin = "tokyonight.nvim",
    colorscheme = "tokyonight-night",
  },
  tokyo_storm = { label = "Tokyo Night Storm", plugin = "tokyonight.nvim", colorscheme = "tokyonight-storm" },
  tokyo_moon = { label = "Tokyo Night Moon", plugin = "tokyonight.nvim", colorscheme = "tokyonight-moon" },
  kanagawa = {
    label = "Kanagawa Wave",
    plugin = "kanagawa.nvim",
    colorscheme = "kanagawa-wave",
  },
  kanagawa_dragon = { label = "Kanagawa Dragon", plugin = "kanagawa.nvim", colorscheme = "kanagawa-dragon" },

  gruvbox = {
    label = "Gruvbox Dark", plugin = "gruvbox.nvim", colorscheme = "gruvbox",
    before = function() require("gruvbox").setup({ contrast = "" }) end,
  },
  gruvbox_soft = {
    label = "Gruvbox Soft", plugin = "gruvbox.nvim", colorscheme = "gruvbox",
    before = function() require("gruvbox").setup({ contrast = "soft" }) end,
  },
  rosepine = { label = "Rosé Pine", plugin = "rose-pine", colorscheme = "rose-pine" },
  rosepine_moon = { label = "Rosé Pine Moon", plugin = "rose-pine", colorscheme = "rose-pine-moon" },
  everforest = { label = "Everforest Dark", plugin = "everforest-nvim", colorscheme = "everforest" },
  nightfox = { label = "Nightfox", plugin = "nightfox.nvim", colorscheme = "nightfox" },
  onedark = {
    label = "One Dark", plugin = "onedark.nvim", colorscheme = "onedark",
    before = function() require("onedark").setup({ style = "dark" }) end,
  },
  onedark_darker = {
    label = "One Dark Darker", plugin = "onedark.nvim", colorscheme = "onedark",
    before = function() require("onedark").setup({ style = "darker" }) end,
  },
  vscode = {
    label = "VS Code Dark", plugin = "vscode.nvim", colorscheme = "vscode",
    before = function() require("vscode").setup({ style = "dark" }) end,
  },

  dracula = { label = "Dracula", plugin = "dracula.nvim", colorscheme = "dracula" },
  nord = { label = "Nord", plugin = "nord.nvim", colorscheme = "nord" },
  solarized = { label = "Solarized Dark", plugin = "solarized.nvim", colorscheme = "solarized" },
  monokai = { label = "Monokai Pro", plugin = "monokai-pro.nvim", colorscheme = "monokai-pro" },
  ayu = { label = "Ayu Dark", plugin = "ayu", colorscheme = "ayu-dark" },
  ayu_mirage = { label = "Ayu Mirage", plugin = "ayu", colorscheme = "ayu-mirage" },
  material = {
    label = "Material Deep Ocean", plugin = "material.nvim", colorscheme = "material",
    before = function() vim.g.material_style = "deep ocean" end,
  },
  nordic = { label = "Nordic", plugin = "nordic.nvim", colorscheme = "nordic" },
  cyberdream = { label = "Cyberdream", plugin = "cyberdream.nvim", colorscheme = "cyberdream" },
  flexoki = { label = "Flexoki Dark", plugin = "flexoki", colorscheme = "flexoki-dark" },
  oxocarbon = { label = "Oxocarbon", plugin = "oxocarbon.nvim", colorscheme = "oxocarbon" },

  -- Claros (light = true fija vim.o.background antes del colorscheme).
  catppuccin_latte = { label = "Catppuccin Latte (claro)", plugin = "catppuccin", colorscheme = "catppuccin-latte", light = true },
  tokyo_day = { label = "Tokyo Night Day (claro)", plugin = "tokyonight.nvim", colorscheme = "tokyonight-day", light = true },
  kanagawa_lotus = { label = "Kanagawa Lotus (claro)", plugin = "kanagawa.nvim", colorscheme = "kanagawa-lotus", light = true },
  rosepine_dawn = { label = "Rosé Pine Dawn (claro)", plugin = "rose-pine", colorscheme = "rose-pine-dawn", light = true },
  gruvbox_light = {
    label = "Gruvbox Light (claro)", plugin = "gruvbox.nvim", colorscheme = "gruvbox", light = true,
    before = function() require("gruvbox").setup({ contrast = "" }) end,
  },
  everforest_light = { label = "Everforest Light (claro)", plugin = "everforest-nvim", colorscheme = "everforest", light = true },
  dayfox = { label = "Dayfox (claro)", plugin = "nightfox.nvim", colorscheme = "dayfox", light = true },
  onedark_light = {
    label = "One Light (claro)", plugin = "onedark.nvim", colorscheme = "onedark", light = true,
    before = function() require("onedark").setup({ style = "light" }) end,
  },
  vscode_light = {
    label = "VS Code Light (claro)", plugin = "vscode.nvim", colorscheme = "vscode", light = true,
    before = function() require("vscode").setup({ style = "light" }) end,
  },
  solarized_light = { label = "Solarized Light (claro)", plugin = "solarized.nvim", colorscheme = "solarized", light = true },
  ayu_light = { label = "Ayu Light (claro)", plugin = "ayu", colorscheme = "ayu-light", light = true },
  flexoki_light = { label = "Flexoki Light (claro)", plugin = "flexoki", colorscheme = "flexoki-light", light = true },
}

local order = {
  "catppuccin", "catppuccin_macchiato", "catppuccin_frappe", "tokyo", "tokyo_storm", "tokyo_moon",
  "kanagawa", "kanagawa_dragon", "gruvbox", "gruvbox_soft", "rosepine", "rosepine_moon", "everforest",
  "nightfox", "onedark", "onedark_darker", "vscode", "dracula", "nord", "solarized", "monokai", "ayu",
  "ayu_mirage", "material", "nordic", "cyberdream", "flexoki", "oxocarbon",
  "catppuccin_latte", "tokyo_day", "kanagawa_lotus", "rosepine_dawn", "gruvbox_light", "everforest_light",
  "dayfox", "onedark_light", "vscode_light", "solarized_light", "ayu_light", "flexoki_light",
}

function M.state_path()
  local override = vim.env.ENTORNO_NVIM_THEME_STATE
  if override and override ~= "" then
    return override
  end

  local state_home = vim.env.XDG_STATE_HOME
  if not state_home or state_home == "" then
    state_home = vim.fs.dirname(vim.fn.stdpath("state"))
  end
  return vim.fs.joinpath(state_home, "entorno-nvim", "theme")
end

local function normalized_id(value)
  if type(value) ~= "string" then
    return default_id
  end
  local id = vim.trim(value)
  return themes[id] and id or default_id
end

function M.read()
  local ok, lines = pcall(vim.fn.readfile, M.state_path(), "", 1)
  if not ok or not lines[1] then
    return default_id
  end
  return normalized_id(lines[1])
end

function M.persist(id)
  id = normalized_id(id)
  local path = M.state_path()
  vim.fn.mkdir(vim.fs.dirname(path), "p")
  local ok, error_message = pcall(vim.fn.writefile, { id }, path)
  if not ok then
    vim.notify("No se pudo guardar el tema: " .. tostring(error_message), vim.log.levels.ERROR)
    return false
  end
  return true
end

function M.apply(id, options)
  options = options or {}
  id = normalized_id(id)
  local theme = themes[id]

  require("lazy").load({ plugins = { theme.plugin } })
  vim.o.background = theme.light and "light" or "dark"
  if theme.before then theme.before() end
  vim.cmd.colorscheme(theme.colorscheme)
  -- Los temas sin integracion propia heredan colores legibles del editor.
  for group, fallback in pairs({
    FzfLuaNormal = "NormalFloat", FzfLuaBorder = "FloatBorder",
    NvimTreeNormal = "Normal", NvimTreeFolderName = "Directory", NvimTreeRootFolder = "Title",
  }) do
    if next(vim.api.nvim_get_hl(0, { name = group, link = false })) == nil then
      vim.api.nvim_set_hl(0, group, { link = fallback })
    end
  end
  M.current = id

  if options.persist then
    M.persist(id)
  end
  return id
end

-- Selector con vista previa en vivo: al moverse por la lista se aplica cada tema;
-- Esc restaura el anterior y Enter conserva y guarda el elegido.
local function select_live(fzf)
  local previous, chosen = M.current or M.read(), false
  local labels, by_label = {}, {}
  -- El tema activo va primero: la lista no cambia el aspecto al abrirse.
  local ids = { previous }
  for _, id in ipairs(order) do
    if id ~= previous then ids[#ids + 1] = id end
  end
  for _, id in ipairs(ids) do
    labels[#labels + 1] = themes[id].label
    by_label[themes[id].label] = id
  end

  fzf.fzf_exec(labels, {
    prompt = "> ",
    winopts = {
      title = " Temas ",
      title_pos = "center",
      border = "rounded",
      width = 0.34,
      height = math.min(#labels + 4, math.floor(vim.o.lines * 0.7)),
      row = 0.25,
      preview = { hidden = true },
      on_close = function()
        if not chosen then M.apply(previous) end
      end,
    },
    fzf_opts = { ["--no-info"] = true, ["--preview-window"] = "nohidden:right:0" },
    header = false,
    preview = function(selected)
      local id = selected and by_label[selected[1]]
      if id then M.apply(id) end
      return ""
    end,
    actions = {
      ["enter"] = function(selected)
        local id = selected and by_label[selected[1]]
        if id then
          chosen = true
          M.apply(id, { persist = true })
        end
      end,
    },
  })
end

function M.select()
  local ok, fzf = pcall(require, "fzf-lua")
  if ok then
    return select_live(fzf)
  end

  local choices = {}
  for _, id in ipairs(order) do
    choices[#choices + 1] = { id = id, label = themes[id].label }
  end

  vim.ui.select(choices, {
    prompt = "Tema visual",
    format_item = function(item)
      return item.label
    end,
  }, function(choice)
    if choice then
      M.apply(choice.id, { persist = true })
    end
  end)
end

function M.setup()
  if not require("config.lazy").available then
    vim.cmd.colorscheme("habamax")
    return
  end
  M.apply(M.read())
  vim.keymap.set("n", "<leader>ut", M.select, {
    desc = "Seleccionar tema visual",
    silent = true,
  })
end

M.default = default_id
M.themes = themes
M.order = order

return M
