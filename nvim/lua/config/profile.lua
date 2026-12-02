local M = { missing = {} }

local profiles = {
  inicial = { web = true, diagnostics = false },
  -- Perfil único del alumnado: cada servidor solo arranca al abrir su tipo
  -- de archivo, así que tenerlo todo no ralentiza. dwec y si se conservan
  -- como nombres antiguos equivalentes.
  alumno = { web = true, bash = true, python = true, docker = true, diagnostics = true },
  dwec = { web = true, bash = true, python = true, docker = true, diagnostics = true },
  si = { web = true, bash = true, python = true, docker = true, diagnostics = true },
  profesor = { web = true, python = true, bash = true, docker = true, lua = true, pdf = true, diagnostics = true },
}

-- El entorno personal conserva sus funciones; los perfiles docentes son optativos.
M.name = vim.env.ENTORNO_PERFIL or "profesor"
assert(profiles[M.name], "Perfil desconocido: " .. M.name)
M.modules = vim.deepcopy(profiles[M.name])
M.modules.ai = vim.env.ENTORNO_IA == "1"
  or (vim.env.ENTORNO_IA == nil and M.name == "profesor")

function M.has(module)
  return M.modules[module] == true
end

function M.unavailable(component, instruction)
  M.missing[component] = instruction
end

function M.info()
  local v = vim.version()
  local lines = { string.format("Neovim: %d.%d.%d", v.major, v.minor, v.patch), "Perfil: " .. M.name, "IA: " .. (M.has("ai") and "habilitada" or "desactivada") }
  local modules = {}
  for name, enabled in pairs(M.modules) do
    if enabled then
      modules[#modules + 1] = name
    end
  end
  table.sort(modules)
  lines[#lines + 1] = "Modulos: " .. table.concat(modules, ", ")
  for _, component in ipairs(vim.fn.sort(vim.tbl_keys(M.missing))) do
    lines[#lines + 1] = component .. ": " .. M.missing[component]
  end
  if M.name == "si" then
    lines[#lines + 1] = "Zsh, Docker y Kubernetes: integraciones avanzadas pendientes."
  end
  vim.list_extend(lines, M.checks())
  return lines
end

--- Comprobacion real de lo que el perfil necesita: ✓ instalado, ✗ falta.
function M.checks()
  local paths = require("config.paths")
  local lines, failed = { "", "COMPROBACION" }, 0
  local function check(label, ok)
    lines[#lines + 1] = (ok and "  ✓ " or "  ✗ ") .. label
    if not ok then failed = failed + 1 end
  end
  local function bin(dir, name) return vim.fn.executable(vim.fs.joinpath(dir, name)) == 1 end
  local function parser(lang) return pcall(vim.treesitter.language.add, lang) and vim.treesitter.language.add(lang) == true end
  local expected = vim.fn.matchstr(table.concat(vim.fn.readfile(
    vim.fs.joinpath(paths.repository(), "scripts", "lib", "versiones.sh")), "\n"), [[ENTORNO_NVIM_VERSION=\zs[0-9.]\+]])
  check("Neovim " .. expected .. " del entorno", string.format("%d.%d.%d", vim.version().major, vim.version().minor, vim.version().patch) == expected)
  check("Plugins", require("config.lazy").available)
  if M.has("web") then
    local web = paths.web_lsp_bin()
    check("HTML", bin(web, "vscode-html-language-server"))
    check("CSS", bin(web, "vscode-css-language-server"))
    check("JavaScript, TypeScript y React", bin(web, "typescript-language-server"))
    check("Tailwind (colores y clases)", bin(web, "tailwindcss-language-server"))
    check("Prettier (formato)", bin(web, "prettier"))
    check("Cierre automatico de etiquetas (analizador HTML)", parser("html"))
    check("Analizadores JS/TSX/CSS", parser("javascript") and parser("tsx") and parser("css"))
  end
  if M.has("python") then check("Python", bin(paths.python_lsp_bin(), "pyright-langserver")) end
  if M.has("bash") then check("Bash", bin(paths.bash_lsp_bin(), "bash-language-server")) end
  if M.has("docker") then check("Docker", bin(paths.docker_lsp_bin(), "docker-langserver")) end
  for _, tool in ipairs({ "git", "tmux", "rg", "fzf", "lazygit" }) do check(tool, vim.fn.executable(tool) == 1) end
  check("fd", vim.fn.executable("fd") == 1 or vim.fn.executable("fdfind") == 1)
  lines[#lines + 1] = failed == 0 and "TODO CORRECTO (100%)"
    or ("FALTAN " .. failed .. ": repite el comando de instalacion y vuelve a mirar :EntornoInfo")
  return lines
end

function M.setup()
  vim.api.nvim_create_user_command("EntornoInfo", function()
    vim.notify(table.concat(M.info(), "\n"), vim.log.levels.INFO, { title = "Entorno docente" })
  end, { desc = "Mostrar perfil y funciones pendientes de preparar" })
end

return M
