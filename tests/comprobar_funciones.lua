-- Al completar una función: paréntesis con un hueco por parámetro y firma visible.
local root = vim.env.ENTORNO_NVIM_ROOT
local dir = vim.fn.tempname()
vim.fn.mkdir(dir .. "/src", "p")
vim.fn.writefile(vim.fn.readfile(root .. "/tests/fixtures/lsp-web/tsconfig.json"), dir .. "/tsconfig.json")
vim.fn.writefile({ "export function data(id: number): void {}", "da" }, dir .. "/src/a.ts")
vim.cmd("edit " .. dir .. "/src/a.ts")
local bufnr = vim.api.nvim_get_current_buf()
assert(vim.wait(15000, function() return #vim.lsp.get_clients({ bufnr = bufnr, name = "ts_ls" }) == 1 end, 50), "ts_ls no conecto")
local client = vim.lsp.get_clients({ bufnr = bufnr, name = "ts_ls" })[1]
local function item()
  local res = client:request_sync("textDocument/completion", {
    textDocument = vim.lsp.util.make_text_document_params(bufnr), position = { line = 1, character = 2 },
  }, 10000, bufnr)
  for _, i in ipairs(res and res.result and (res.result.items or res.result) or {}) do
    if i.label == "data" then return i end
  end
end
local found
vim.wait(10000, function() found = item(); return found ~= nil end, 200)
assert(found, "ts_ls no ofrece data")
-- typescript-language-server añade los paréntesis al resolver el elemento.
local r = client:request_sync("completionItem/resolve", found, 10000, bufnr)
found = (r and r.result) or found
local text = (found.textEdit and found.textEdit.newText) or found.insertText or ""
assert(found.insertTextFormat == 2 and text:find("data%(%${1"), "falta la llamada con parametros: " .. vim.inspect(found.textEdit or found.insertText))

-- Firma: con el cursor entre paréntesis aparece la ventana flotante.
vim.api.nvim_buf_set_lines(bufnr, 1, 2, false, { "data()" })
vim.api.nvim_win_set_cursor(0, { 2, 5 })
vim.cmd("startinsert")
require("config.completion").signature()
assert(vim.wait(5000, function()
  for _, w in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_config(w).relative ~= "" then return true end
  end
end, 100), "no aparecio la firma")
print("OK: funciones con parametros y firma")
