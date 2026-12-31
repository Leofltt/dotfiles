-- Autocommands (Treesitter highlight, yank highlight, split resize, LSP attach)

-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("UserHighlightYank", { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Auto-reload buffers edited externally (e.g. by AI CLI agents in Neovim splits or tmux)
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "TermLeave" }, {
  group = vim.api.nvim_create_augroup("UserAutoRead", { clear = true }),
  callback = function()
    if vim.fn.mode() ~= "c" then
      pcall(vim.cmd, "checktime")
    end
  end,
})

-- Auto-save normal modified files on buffer/focus leave so external AI agents see latest edits
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
  group = vim.api.nvim_create_augroup("UserAutoSave", { clear = true }),
  callback = function(ev)
    if vim.g.disable_autosave or vim.fn.mode():match("^i") then
      return
    end
    local buf = ev.buf
    if
      vim.api.nvim_buf_is_valid(buf)
      and vim.bo[buf].buftype == ""
      and vim.bo[buf].modifiable
      and not vim.bo[buf].readonly
      and vim.bo[buf].modified
      and vim.api.nvim_buf_get_name(buf) ~= ""
    then
      vim.api.nvim_buf_call(buf, function()
        vim.cmd("silent! update")
      end)
    end
  end,
})

-- Highlight CMake / Ninja / compiler errors, warnings, notes, and progress in quickfix output
local qf_group = vim.api.nvim_create_augroup("UserQfHighlight", { clear = true })

local function apply_qf_syntax(buf)
  vim.api.nvim_buf_call(buf, function()
    vim.cmd([=[
      syntax match qfError /\c\<\%(fatal\s\+\)\?error\>:\?\|\<CMake Error\>\|\<FAILED:\|\<ninja: build stopped\>/ containedin=qfText
      syntax match qfWarning /\c\<warning\>:\?\|\<CMake Warning\>\|\[-W[^]]\+\]/ containedin=qfText
      syntax match qfNote /\c\<note\>:/ containedin=qfText
      syntax match qfInfo /\[\d\+\/\d\+\]/ containedin=qfText
    ]=])
  end)
end

vim.api.nvim_create_autocmd("FileType", {
  group = qf_group,
  pattern = "qf",
  callback = function(ev)
    if vim.b[ev.buf].current_syntax == "qf" then
      apply_qf_syntax(ev.buf)
    end
    vim.api.nvim_clear_autocmds({ group = qf_group, event = "Syntax", buffer = ev.buf })
    vim.api.nvim_create_autocmd("Syntax", {
      group = qf_group,
      buffer = ev.buf,
      callback = function()
        if vim.bo[ev.buf].syntax == "qf" then
          apply_qf_syntax(ev.buf)
        end
      end,
    })
  end,
})

-- Auto-close cmake-tools settings popup when it loses focus so it cannot get stranded
vim.api.nvim_create_autocmd("WinLeave", {
  group = vim.api.nvim_create_augroup("UserCmakeWindowClose", { clear = true }),
  pattern = "*cmake-tools.env-config",
  callback = function()
    vim.schedule(function()
      local ok, win = pcall(require, "cmake-tools.window")
      if ok and win.is_open() and vim.api.nvim_get_current_win() ~= win.win_id then
        win.close_menu()
      end
    end)
  end,
})

-- Equalize splits when terminal window resizes
vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("UserResizeSplits", { clear = true }),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})

-- Native Neovim 0.12 Treesitter highlighting & folding (falls back to Vim syntax / indent folding when queries are missing)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitterStart", { clear = true }),
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if lang and vim.treesitter.query.get(lang, "highlights") then
      local ok_ts = pcall(vim.treesitter.start, ev.buf, lang)
      if ok_ts and vim.treesitter.query.get(lang, "folds") then
        for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
          vim.wo[win].foldmethod = "expr"
          vim.wo[win].foldexpr = "v:lua.vim.treesitter.foldexpr()"
        end
      end
    end
  end,
})

-- Buffer-local LSP keymaps & folding fallback on attach
vim.lsp.inlay_hint.enable(true)

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
  callback = function(ev)
    vim.bo[ev.buf].omnifunc = "v:lua.vim.lsp.omnifunc"

    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method("textDocument/foldingRange") then
      for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
        if vim.wo[win].foldmethod ~= "expr" then
          vim.wo[win].foldmethod = "expr"
          vim.wo[win].foldexpr = "v:lua.vim.lsp.foldexpr()"
        end
      end
    end

    local map = vim.keymap.set
    local function bopts(desc)
      return { buffer = ev.buf, noremap = true, silent = true, desc = desc }
    end

    map("n", "gD", function() vim.lsp.buf.declaration({ loclist = true }) end, bopts("Goto declaration"))
    map("n", "gd", function() vim.lsp.buf.definition({ loclist = true }) end, bopts("Goto definition"))
    map("n", "K", vim.lsp.buf.hover, bopts("Hover documentation"))
    map("n", "gi", function() vim.lsp.buf.implementation({ loclist = true }) end, bopts("Goto implementation"))
    map("n", "<leader>k", vim.lsp.buf.signature_help, bopts("Signature help"))
    map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, bopts("Add workspace folder"))
    map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, bopts("Remove workspace folder"))
    map("n", "<leader>wl", function()
      print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
    end, bopts("List workspace folders"))
    map("n", "<leader>D", function() vim.lsp.buf.type_definition({ loclist = true }) end, bopts("Goto type definition"))
    map("n", "<leader>rn", vim.lsp.buf.rename, bopts("Rename symbol"))
    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, bopts("Code action"))
    map("n", "<leader>cl", vim.lsp.codelens.run, bopts("Run code lens"))
    map("n", "gr", function()
      local ok, builtin = pcall(require, "telescope.builtin")
      if ok then
        builtin.lsp_references()
      else
        vim.lsp.buf.references()
      end
    end, bopts("Goto references"))

    map("n", "<leader>uh", function()
      vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
    end, bopts("Toggle inlay hints"))

    map("n", "<leader>fS", function()
      local ok, builtin = pcall(require, "telescope.builtin")
      if ok then
        builtin.lsp_document_symbols()
      end
    end, bopts("Document symbols"))

    map("n", "<leader>ws", function()
      local ok, builtin = pcall(require, "telescope.builtin")
      if ok then
        builtin.lsp_dynamic_workspace_symbols()
      end
    end, bopts("Workspace symbols"))
  end,
})

-- Ensure normal file buffers always show line numbers even when split from NvimTree or terminal windows
vim.api.nvim_create_autocmd("BufWinEnter", {
  group = vim.api.nvim_create_augroup("UserRestoreLineNumbers", { clear = true }),
  callback = function(ev)
    if vim.bo[ev.buf].buftype ~= "" then
      return
    end
    local win = vim.api.nvim_get_current_win()
    if vim.api.nvim_win_get_config(win).relative == "" then
      vim.wo[win].number = true
      vim.wo[win].relativenumber = true
    end
  end,
})

-- Insert command output at cursor (:Fig / :fig, :Jasc / :jasc)
local function insert_cmd_output(cmd)
  local res = vim.system(cmd, { text = true }):wait()
  if res.code ~= 0 then
    vim.notify((res.stderr and res.stderr ~= "" and res.stderr) or (cmd[1] .. " failed"), vim.log.levels.ERROR)
    return
  end
  local lines = vim.split(res.stdout or "", "\n", { plain = true })
  if lines[#lines] == "" then
    table.remove(lines)
  end
  vim.api.nvim_put(lines, "l", true, true)
end

vim.api.nvim_create_user_command("Fig", function(opts)
  insert_cmd_output({ "figlet", "-w", "80", opts.args })
end, { nargs = "+", desc = "Insert figlet ASCII banner at cursor" })

vim.api.nvim_create_user_command("Jasc", function(opts)
  local path = opts.args
  local first, last = path:sub(1, 1), path:sub(-1)
  if #path >= 2 and ((first == "'" and last == "'") or (first == '"' and last == '"')) then
    path = path:sub(2, -2)
  end
  path = vim.fn.expand(path)
  insert_cmd_output({ "jp2a", "--width=80", "--height=40", path })
end, { nargs = 1, complete = "file", desc = "Insert jp2a ASCII art at cursor" })

vim.cmd([[cnoreabbrev <expr> fig (getcmdtype() == ':' && getcmdline() ==# 'fig') ? 'Fig' : 'fig']])
vim.cmd([[cnoreabbrev <expr> jasc (getcmdtype() == ':' && getcmdline() ==# 'jasc') ? 'Jasc' : 'jasc']])
