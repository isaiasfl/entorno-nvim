local M = {}

function M.expand()
  local snippets = require("mini.snippets")
  local ft = vim.bo.filetype
  if ft == "html" or ft == "css" then
    local col = vim.api.nvim_win_get_cursor(0)[2]
    local token = vim.api.nvim_get_current_line():sub(1, col):match("%S+$")
    -- Las plantillas propias exactas tienen prioridad (!, main, centrar...).
    -- El resto se interpreta como Emmet, sin coincidencias difusas parciales.
    local exact = token == nil
    for _, item in ipairs(snippets.expand({ match = false, insert = false }) or {}) do
      if item.prefix == token then exact = true; break end
    end
    if not exact then
      require("lazy").load({ plugins = { "emmet-vim" } })
      local keys = "<C-r>=emmet#util#closePopup()<CR><C-r>=emmet#expandAbbr(0, '')<CR>"
      vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes(keys, true, false, true), "in", false)
      return
    end
  end
  snippets.expand()
end

-- useState: mientras se escribe el nombre (hueco 1) se rellena el setter (hueco 2).
function M.sync_setter()
  local session = require("mini.snippets").session.get()
  if not session or session.cur_tabstop ~= "1" then return end
  local body = session.insert_args.snippet.body
  if type(body) == "table" then body = table.concat(body, "\n") end
  if not (body or ""):find("[${1:valor}, ${2:setValor}] = useState", 1, true) then return end
  local buf, first, second = session.buf_id, nil, nil
  for _, node in ipairs(session.nodes) do
    if node.tabstop == "1" and not first then first = node end
    if node.tabstop == "2" and not second then second = node end
  end
  if not (first and second and first.extmark_id and second.extmark_id) then return end
  local function range(node)
    local m = vim.api.nvim_buf_get_extmark_by_id(buf, vim.api.nvim_get_namespaces().MiniSnippetsNodes
      or session.ns_id, node.extmark_id, { details = true })
    return m[1], m[2], m[3].end_row, m[3].end_col
  end
  local r, c, er, ec = range(first)
  local name = table.concat(vim.api.nvim_buf_get_text(buf, r, c, er, ec, {}), "")
  local want = name == "" and "" or ("set" .. name:sub(1, 1):upper() .. name:sub(2))
  r, c, er, ec = range(second)
  if second.placeholder then
    -- El texto de ejemplo cuelga del hueco: se cubre y se retira su marca.
    local last = second.placeholder[#second.placeholder]
    if last and last.extmark_id then
      local _, _, pr, pc = range(last)
      if pr > er or (pr == er and pc > ec) then er, ec = pr, pc end
    end
  end
  if table.concat(vim.api.nvim_buf_get_text(buf, r, c, er, ec, {}), "") == want then return end
  vim.api.nvim_buf_set_text(buf, r, c, er, ec, { want })
  -- El hueco queda vacío tras reemplazar: reajustar su marca para que abarque el texto nuevo.
  local det = vim.api.nvim_buf_get_extmark_by_id(buf, session.ns_id, second.extmark_id, { details = true })
  local opts = vim.tbl_extend("force", det[3], { id = second.extmark_id, end_row = r, end_col = c + #want })
  opts.ns_id = nil
  vim.api.nvim_buf_set_extmark(buf, session.ns_id, r, c, opts)
  second.placeholder, second.text = nil, want
end

function M.setup()
  local snippets = require("mini.snippets")
  snippets.setup({
    mappings = { expand = "" },
    snippets = {
      snippets.gen_loader.from_lang({
        lang_patterns = {
          -- sh y bash comparten plantillas; Compose y React TSX/JSX usan sus JSON.
          sh = { "**/bash.json" },
          bash = { "**/bash.json" },
          tsx = { "**/typescriptreact.json" },
          jsx = { "**/javascriptreact.json" },
          ["yaml.docker-compose"] = { "**/docker-compose.json" },
        },
      }),
      -- En .jsx Tree-sitter devuelve lang="javascript" en lugar de javascriptreact.
      function(context)
        local ft = vim.bo[context.buf_id].filetype
        if ft == "javascriptreact" and context.lang ~= "javascriptreact" and context.lang ~= "jsx" then
          return snippets.gen_loader.from_lang()({ buf_id = context.buf_id, lang = "javascriptreact" })
        end
        if ft == "yaml.docker-compose" and context.lang ~= "yaml.docker-compose" then
          return snippets.gen_loader.from_lang({
            lang_patterns = { ["yaml.docker-compose"] = { "**/docker-compose.json" } },
          })({ buf_id = context.buf_id, lang = "yaml.docker-compose" })
        end
      end,
    },
    expand = {
      insert = function(snippet)
        local ft = vim.bo.filetype
        if snippet.prefix == "docfn" and (ft == "typescript" or ft == "typescriptreact"
          or ft == "javascript" or ft == "javascriptreact") then
          require("config.jsdoc").generate(snippet)
          return
        end
        snippets.default_insert(snippet, { empty_tabstop = "", empty_tabstop_final = "" })
      end,
      select = function(items, insert)
        if #items == 0 then return end
        if #items == 1 then
          insert(items[1])
          return
        end
        vim.ui.select(items, {
          prompt = "Snippets > ",
          format_item = function(item)
            return item.prefix .. " | " .. (item.desc or item.description or "")
          end,
        }, vim.schedule_wrap(function(item)
          if item then insert(item) end
        end))
      end,
    },
  })

  vim.keymap.set("i", "<C-j>", M.expand, {
    desc = "Expandir plantilla o Emmet (HTML/CSS)", silent = true,
  })

  vim.api.nvim_create_user_command("DocumentarFuncion", function()
    require("config.jsdoc").generate()
  end, { desc = "Generar JSDoc con los parametros de la funcion" })
  vim.keymap.set("n", "<leader>lj", "<cmd>DocumentarFuncion<cr>", {
    desc = "Documentar funcion (JSDoc)", silent = true,
  })

  local group = vim.api.nvim_create_augroup("entorno_nvim_snippets", { clear = true })
  vim.api.nvim_create_autocmd({ "TextChangedI", "TextChangedP" }, {
    group = group,
    desc = "useState: rellenar el setter a partir del nombre",
    -- Tras la sincronización propia de mini.snippets, que retira el texto de ejemplo.
    callback = function() vim.schedule(M.sync_setter) end,
  })
  vim.api.nvim_create_autocmd("InsertLeave", {
    group = group,
    desc = "Terminar las plantillas al salir de insertar",
    callback = function()
      while snippets.session.get() do snippets.session.stop() end
    end,
  })
end

return M
