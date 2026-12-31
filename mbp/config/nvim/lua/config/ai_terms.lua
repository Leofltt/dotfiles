-- Persistent zero-plugin CLI agent side splits & floats (Antigravity, Pi)

local agents = {
  agy = {
    lhs = "<leader>ag",
    float_lhs = "<leader>aG",
    cmd = "agy",
    desc = "Toggle Antigravity (agy) side split",
    float_desc = "Toggle Antigravity (agy) floating window",
    mention_prefix = "@",
  },
  pi = {
    lhs = "<leader>ap",
    float_lhs = "<leader>aP",
    cmd = "pi",
    desc = "Toggle Pi agent side split",
    float_desc = "Toggle Pi agent floating window",
    mention_prefix = "@",
  },
}

local state = {}
local last_agent = nil

local function is_alive(s)
  return s and s.job and vim.fn.jobwait({ s.job }, 0)[1] == -1
end

local function is_float_win(win)
  return win and vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_config(win).relative ~= ""
end

local function clear_win_state(win)
  for _, s in pairs(state) do
    if s.win == win then
      s.win = nil
    end
  end
end

local function parse_file_location(raw)
  if not raw or raw == "" then
    return nil
  end

  local s = raw
  -- Extract target from markdown links: [text](target)
  local md_target = s:match("%[.-%]%((.-)%)")
  if md_target then
    s = md_target
  end

  -- Strip surrounding quotes, backticks, parentheses, brackets, or trailing punctuation
  s = s:gsub("^[`'\"%(%[%{<]+", "")
  s = s:gsub("[`'\"%)%]%}>,.;]+$", "")

  -- Strip leading file://, @, or git diff a/ b/ prefixes
  s = s:gsub("^file://", "")
  s = s:gsub("^@", "")
  s = s:gsub("^[ab]/", "")

  local path = s
  local line, col

  -- Parse #L123 or #L123-L145
  local p, l = s:match("^(.-)#L(%d+)%-L%d+$")
  if not p then
    p, l = s:match("^(.-)#L(%d+)$")
  end
  if p then
    path = p
    line = tonumber(l)
  else
    -- Parse :123:45, :123-145, or :123
    local p2, l2, c2 = s:match("^(.-):(%d+):(%d+)$")
    if p2 then
      path = p2
      line = tonumber(l2)
      col = tonumber(c2)
    else
      local p3, l3 = s:match("^(.-):(%d+)%-%d+$")
      if not p3 then
        p3, l3 = s:match("^(.-):(%d+)$")
      end
      if p3 then
        path = p3
        line = tonumber(l3)
      end
    end
  end

  if not path or path == "" then
    return nil
  end

  local expanded = vim.fn.expand(path)
  if vim.fn.filereadable(expanded) == 1 then
    return expanded, line, col
  end

  local cwd_path = vim.fn.getcwd() .. "/" .. path
  if vim.fn.filereadable(cwd_path) == 1 then
    return cwd_path, line, col
  end

  return nil
end

local function find_code_win(cur_win)
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if win ~= cur_win and not is_float_win(win) then
      local buf = vim.api.nvim_win_get_buf(win)
      if vim.bo[buf].buftype == "" and vim.bo[buf].filetype ~= "NvimTree" then
        return win
      end
    end
  end
  return nil
end

local function jump_to_file_under_cursor()
  local path, line, col = parse_file_location(vim.fn.expand("<cWORD>"))
  if not path then
    path, line, col = parse_file_location(vim.fn.expand("<cfile>"))
  end

  if not path then
    vim.notify("No file path under cursor", vim.log.levels.INFO)
    return
  end

  local cur_win = vim.api.nvim_get_current_win()
  local target_win = find_code_win(cur_win)

  if is_float_win(cur_win) then
    clear_win_state(cur_win)
    pcall(vim.api.nvim_win_close, cur_win, true)
  end

  if target_win and vim.api.nvim_win_is_valid(target_win) then
    vim.api.nvim_set_current_win(target_win)
  else
    vim.cmd("topleft vsplit")
  end

  vim.cmd("edit " .. vim.fn.fnameescape(path))
  if line then
    local max_line = vim.api.nvim_buf_line_count(0)
    local target_line = math.min(line, max_line)
    local target_col = math.max(0, (col or 1) - 1)
    pcall(vim.api.nvim_win_set_cursor, 0, { target_line, target_col })
    vim.cmd("normal! zz")
  end
end

local function configure_term_win(win, buf, mode)
  vim.wo[win].number = false
  vim.wo[win].relativenumber = false
  vim.wo[win].signcolumn = "no"
  if mode == "split" then
    vim.wo[win].winfixwidth = true
  end

  -- Keep <Esc> free for agent TUIs; Ctrl+h closes float or jumps back to code split
  vim.keymap.set("t", "<C-h>", function()
    local cur = vim.api.nvim_get_current_win()
    if is_float_win(cur) then
      vim.cmd("stopinsert")
      clear_win_state(cur)
      pcall(vim.api.nvim_win_close, cur, true)
    else
      vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes([[<C-\><C-n><C-w>h]], true, false, true), "n", false)
    end
  end, {
    buffer = buf,
    noremap = true,
    silent = true,
    desc = "Focus code split (or close float) from AI terminal",
  })

  -- In Terminal-Normal mode, <CR> jumps to file under cursor in a code window
  vim.keymap.set("n", "<CR>", jump_to_file_under_cursor, {
    buffer = buf,
    noremap = true,
    silent = true,
    desc = "Jump to file under cursor in code window",
  })
end

local function open_float_win(buf, name)
  local width = math.floor(vim.o.columns * 0.85)
  local height = math.floor((vim.o.lines - vim.o.cmdheight) * 0.85)
  local row = math.max(0, math.floor((vim.o.lines - height) / 2) - 1)
  local col = math.floor((vim.o.columns - width) / 2)
  return vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = "rounded",
    title = " " .. name .. " ",
    title_pos = "center",
  })
end

local function open_split_win(s)
  local default_w = math.max(45, math.min(math.floor(vim.o.columns * 0.40), vim.o.columns - 45))
  local width = (s.width and s.width >= 30 and s.width <= vim.o.columns - 30) and s.width or default_w
  vim.cmd("botright vsplit")
  local win = vim.api.nvim_get_current_win()
  vim.api.nvim_win_set_width(win, width)
  s.width = width
  vim.w[win].ai_term_width = width
  return win
end

local function open_agent(name, mode)
  local cfg = agents[name]
  local s = state[name] or {}
  state[name] = s
  mode = mode or s.mode or "split"

  if s.win and vim.api.nvim_win_is_valid(s.win) then
    if s.mode == mode then
      vim.api.nvim_set_current_win(s.win)
      last_agent = name
      vim.cmd("startinsert")
      return true
    end
    pcall(vim.api.nvim_win_close, s.win, true)
    s.win = nil
  end

  if s.buf and vim.api.nvim_buf_is_valid(s.buf) and is_alive(s) then
    local win
    if mode == "float" then
      win = open_float_win(s.buf, name)
    else
      win = open_split_win(s)
      vim.api.nvim_win_set_buf(win, s.buf)
    end
    configure_term_win(win, s.buf, mode)
    s.win = win
    s.mode = mode
    last_agent = name
    vim.cmd("startinsert")
    return true
  end

  if vim.fn.executable(cfg.cmd) ~= 1 then
    vim.notify("'" .. cfg.cmd .. "' not found on PATH", vim.log.levels.ERROR)
    return false
  end

  local buf = vim.api.nvim_create_buf(false, true)
  vim.bo[buf].bufhidden = "hide"

  local win
  if mode == "float" then
    win = open_float_win(buf, name)
  else
    win = open_split_win(s)
    vim.api.nvim_win_set_buf(win, buf)
  end

  local job = vim.fn.jobstart(cfg.cmd, {
    term = true,
    on_exit = function()
      vim.schedule(function()
        s.job = nil
        if s.win and vim.api.nvim_win_is_valid(s.win) then
          pcall(vim.api.nvim_win_close, s.win, true)
        end
        s.win = nil
        if s.buf and vim.api.nvim_buf_is_valid(s.buf) then
          pcall(vim.api.nvim_buf_delete, s.buf, { force = true })
        end
        s.buf = nil
      end)
    end,
  })

  if job <= 0 then
    pcall(vim.api.nvim_win_close, win, true)
    pcall(vim.api.nvim_buf_delete, buf, { force = true })
    vim.notify("Failed to start '" .. cfg.cmd .. "'", vim.log.levels.ERROR)
    return false
  end

  s.buf = buf
  s.win = win
  s.job = job
  s.mode = mode
  last_agent = name
  configure_term_win(win, buf, mode)
  vim.cmd("startinsert")
  return true
end

local function toggle_agent(name, mode)
  local s = state[name]
  mode = mode or "split"
  if s and s.win and vim.api.nvim_win_is_valid(s.win) and s.mode == mode then
    pcall(vim.api.nvim_win_close, s.win, true)
    s.win = nil
    return
  end
  open_agent(name, mode)
end

local function pick_target_agent()
  for name, s in pairs(state) do
    if s.win and vim.api.nvim_win_is_valid(s.win) and is_alive(s) then
      return name
    end
  end
  if last_agent and is_alive(state[last_agent]) then
    return last_agent
  end
  return nil
end

local function send_context()
  local target = pick_target_agent()
  if not target then
    vim.notify("No active AI CLI terminal. Open one with Space a g / p / o.", vim.log.levels.WARN)
    return
  end

  local rel = vim.fn.expand("%:.")
  if rel == "" then
    vim.notify("Current buffer has no file path.", vim.log.levels.WARN)
    return
  end

  local prefix = agents[target].mention_prefix or ""
  local mode = vim.fn.mode()
  local payload
  if mode == "v" or mode == "V" or mode == "\22" then
    local l1 = vim.fn.line("v")
    local l2 = vim.fn.line(".")
    local s_line, e_line = math.min(l1, l2), math.max(l1, l2)
    payload = string.format("%s%s:%d-%d ", prefix, rel, s_line, e_line)
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "nx", false)
  else
    payload = prefix .. rel .. " "
  end

  if open_agent(target) then
    vim.api.nvim_chan_send(state[target].job, payload)
  end
end

for name, cfg in pairs(agents) do
  vim.keymap.set("n", cfg.lhs, function()
    toggle_agent(name, "split")
  end, { noremap = true, silent = true, desc = cfg.desc })
  vim.keymap.set("n", cfg.float_lhs, function()
    toggle_agent(name, "float")
  end, { noremap = true, silent = true, desc = cfg.float_desc })
end

vim.keymap.set({ "n", "v" }, "<leader>as", send_context, {
  noremap = true,
  silent = true,
  desc = "Send file/selection to active AI CLI",
})

vim.api.nvim_create_autocmd("WinResized", {
  group = vim.api.nvim_create_augroup("UserAiTermResize", { clear = true }),
  callback = function()
    local cur = vim.api.nvim_get_current_win()
    if is_float_win(cur) then
      return
    end
    for _, s in pairs(state) do
      if s.win and s.win == cur and vim.api.nvim_win_is_valid(s.win) then
        local w = vim.api.nvim_win_get_width(s.win)
        if w >= 30 then
          s.width = w
          vim.w[s.win].ai_term_width = w
        end
      end
    end
  end,
})
