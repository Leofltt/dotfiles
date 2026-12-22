local M = {}

function M.apply(name, palette)
  vim.cmd("hi clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.g.colors_name = name
  vim.opt.background = "dark"
  vim.opt.termguicolors = true

  local s = palette.syntax
  local u = palette.ui
  local d = palette.diag

  local function hl(group, spec)
    vim.api.nvim_set_hl(0, group, spec)
  end

  -- Basic Code Elements (Normal bg NONE for terminal transparency)
  hl("Normal",       { fg = s.variable })
  hl("Comment",      { fg = s.comment, italic = true })
  hl("Identifier",   { fg = s.variable })
  hl("Function",     { fg = s.func, bold = true })
  hl("Statement",    { fg = s.keyword, bold = true })
  hl("Keyword",      { link = "Statement" })
  hl("Structure",    { link = "Statement" })
  hl("PreProc",      { fg = s.macro })
  hl("Type",         { fg = s.type })
  hl("StorageClass", { link = "Type" })
  hl("Label",        { link = "Type" })

  -- Literals
  hl("Constant",   { fg = s.constant })
  hl("String",     { fg = s.string })
  hl("Character",  { fg = s.string })
  hl("Number",     { fg = s.number })
  hl("Float",      { fg = s.number })
  hl("Boolean",    { fg = s.number, italic = true })

  -- Special Syntax Elements
  hl("Special",    { fg = s.special, bold = true })
  hl("SpecialKey", { fg = s.comment, italic = true })
  hl("NonText",    { fg = s.comment })
  hl("Delimiter",  { fg = s.delimiter })
  hl("Operator",   { fg = s.operator })

  -- Specific Language Elements
  hl("rubySymbol",   { link = "String" })
  hl("htmlTagN",     { link = "Normal" })
  hl("cucumberTags", { link = "Statement" })

  -- Treesitter Highlight Groups
  hl("@variable",              { fg = s.variable })
  hl("@variable.builtin",      { fg = s.variable_builtin, italic = true })
  hl("@variable.parameter",    { fg = s.parameter, italic = true })
  hl("@variable.member",       { fg = s.member })
  hl("@property",              { link = "@variable.member" })

  hl("@function",              { fg = s.func, bold = true })
  hl("@function.method",       { fg = s.func, bold = true })
  hl("@function.call",         { fg = s.func_call })
  hl("@function.method.call",  { fg = s.func_call })
  hl("@function.builtin",      { fg = s.func_builtin, italic = true })
  hl("@function.macro",        { fg = s.macro })

  hl("@constructor",           { fg = s.type })
  hl("@type",                  { fg = s.type })
  hl("@type.builtin",          { fg = s.type_builtin })
  hl("@type.qualifier",        { fg = s.keyword, italic = true })
  hl("@module",                { fg = s.module })
  hl("@namespace",             { link = "@module" })

  hl("@keyword",               { fg = s.keyword, bold = true })
  hl("@keyword.function",      { link = "@keyword" })
  hl("@keyword.return",        { link = "@keyword" })
  hl("@keyword.conditional",   { link = "@keyword" })
  hl("@keyword.repeat",        { link = "@keyword" })
  hl("@keyword.modifier",      { fg = s.keyword, italic = true })
  hl("@keyword.operator",      { fg = s.operator })
  hl("@keyword.import",        { fg = s.macro })
  hl("@keyword.directive",     { fg = s.macro })
  hl("@attribute",             { fg = s.macro, italic = true })

  hl("@constant",              { fg = s.constant })
  hl("@constant.builtin",      { link = "@constant" })
  hl("@string",                { fg = s.string })
  hl("@string.escape",         { fg = s.special })
  hl("@string.special",        { link = "@string.escape" })
  hl("@number",                { fg = s.number })
  hl("@number.float",          { link = "@number" })
  hl("@boolean",               { fg = s.number, italic = true })
  hl("@operator",              { fg = s.operator })
  hl("@punctuation.delimiter", { fg = s.delimiter })
  hl("@punctuation.bracket",   { fg = s.delimiter })
  hl("@punctuation.special",   { fg = s.variable_builtin })
  hl("@comment",               { fg = s.comment, italic = true })

  -- LSP Semantic Tokens
  hl("@lsp.type.variable",              { link = "@variable" })
  hl("@lsp.type.parameter",             { link = "@variable.parameter" })
  hl("@lsp.type.property",              { link = "@variable.member" })
  hl("@lsp.type.function",              { link = "@function.call" })
  hl("@lsp.type.method",                { link = "@function.method.call" })
  hl("@lsp.typemod.function.declaration", { link = "@function" })
  hl("@lsp.typemod.function.definition",  { link = "@function" })
  hl("@lsp.typemod.method.declaration",   { link = "@function.method" })
  hl("@lsp.typemod.method.definition",    { link = "@function.method" })
  hl("@lsp.type.macro",                 { link = "@function.macro" })
  hl("@lsp.type.type",                  { link = "@type" })
  hl("@lsp.type.class",                 { link = "@type" })
  hl("@lsp.type.struct",                { link = "@type" })
  hl("@lsp.type.enum",                  { link = "@type" })
  hl("@lsp.type.interface",             { link = "@type" })
  hl("@lsp.type.typeParameter",         { link = "@type" })
  hl("@lsp.type.enumMember",            { link = "@constant" })
  hl("@lsp.type.namespace",             { link = "@module" })
  hl("@lsp.type.keyword",               { link = "@keyword" })
  hl("@lsp.type.operator",              { link = "@operator" })
  hl("@lsp.type.decorator",             { link = "@attribute" })
  hl("LspInlayHint",                    { fg = u.fg_subtle, italic = true })

  -- Diagnostics & Todos
  hl("Error",      { fg = d.error, bold = true })
  hl("ErrorMsg",   { fg = u.fg_bright, bg = d.error, bold = true })
  hl("WarningMsg", { fg = d.warn, bold = true })
  hl("Todo",       { fg = d.warn, bold = true })

  hl("DiagnosticError", { fg = d.error, bold = true })
  hl("DiagnosticWarn",  { fg = d.warn, bold = true })
  hl("DiagnosticInfo",  { fg = d.info })
  hl("DiagnosticHint",  { fg = d.hint, italic = true })
  hl("DiagnosticOk",    { fg = d.ok })
  hl("OkMsg",           { fg = d.ok })

  hl("DiagnosticUnderlineError", { undercurl = true, sp = d.error })
  hl("DiagnosticUnderlineWarn",  { undercurl = true, sp = d.warn })
  hl("DiagnosticUnderlineInfo",  { undercurl = true, sp = d.info })
  hl("DiagnosticUnderlineHint",  { undercurl = true, sp = d.hint_underline })
  hl("DiagnosticUnderlineOk",    { undercurl = true, sp = d.ok })
  hl("DiagnosticDeprecated",     { strikethrough = true, sp = d.error })

  hl("SpellBad",   { undercurl = true, sp = d.error })
  hl("SpellCap",   { undercurl = true, sp = d.warn })
  hl("SpellRare",  { undercurl = true, sp = d.info })
  hl("SpellLocal", { undercurl = true, sp = d.ok })

  -- Diff, QuickFix & GitSigns
  hl("DiffAdd",    { fg = d.add })
  hl("DiffDelete", { fg = d.delete })
  hl("DiffChange", { fg = d.change })
  hl("DiffText",   { fg = u.fg_bright, bg = u.bg_surface, bold = true })

  hl("Added",       { fg = d.add })
  hl("Removed",     { fg = d.delete })
  hl("Changed",     { fg = d.change_ui })
  hl("@diff.plus",  { link = "Added" })
  hl("@diff.minus", { link = "Removed" })
  hl("@diff.delta", { link = "Changed" })

  hl("QuickFixLine", { bg = u.cursorline_bg, bold = true })
  hl("qfFileName",   { fg = u.accent_bright })
  hl("qfLineNr",     { fg = u.line_nr })
  hl("qfSeparator1", { fg = u.fg_muted })
  hl("qfSeparator2", { fg = u.fg_muted })
  hl("qfError",      { fg = d.error, bold = true })
  hl("qfWarning",    { fg = d.warn, bold = true })
  hl("qfNote",       { fg = d.info, italic = true })
  hl("qfInfo",       { fg = u.accent })

  hl("GitSignsAdd",    { fg = d.add })
  hl("GitSignsChange", { fg = u.accent })
  hl("GitSignsDelete", { fg = d.delete })

  -- Interface Elements
  hl("Cursor",       { reverse = true })
  hl("CursorLine",   { bg = u.cursorline_bg })
  hl("CursorLineNr", { fg = u.accent_bright, bold = true })
  hl("CursorColumn", { link = "CursorLine" })
  hl("Visual",       { reverse = true })
  hl("VisualNOS",    { link = "Visual" })

  hl("Search",            { fg = u.accent_bright, bg = u.accent_bg, bold = true })
  hl("CurSearch",         { fg = u.fg_bright, bg = u.accent_bg_hi, bold = true })
  hl("IncSearch",         { fg = u.fg_bright, bg = u.accent_bg_hi, bold = true })
  hl("Substitute",        { link = "IncSearch" })
  hl("MatchParen",        { fg = u.match_paren_fg, bg = u.accent_bg, bold = true })
  hl("LspReferenceText",  { bg = u.accent_bg })
  hl("LspReferenceRead",  { bg = u.accent_bg })
  hl("LspReferenceWrite", { bg = u.accent_bg, underline = true })

  hl("Pmenu",      { fg = u.fg, bg = u.bg_surface })
  hl("PmenuSel",   { fg = u.fg_bright, bg = u.accent_bg_hi, bold = true })
  hl("PmenuSbar",  { fg = u.border, bg = u.bg_subtle })
  hl("PmenuThumb", { fg = u.fg_dim, bg = u.border })

  hl("NormalFloat", { fg = u.fg, bg = u.float_bg })
  hl("FloatBorder", { fg = u.border })
  hl("FloatTitle",  { fg = u.accent, bold = true })

  hl("StatusLine",   { reverse = true })
  hl("StatusLineNC", { fg = u.fg_dim, bg = u.bg_subtle })
  hl("TabLine",      { fg = u.fg_dim, bg = u.bg_subtle })
  hl("TabLineFill",  { fg = u.fg_dim, bg = u.bg_subtle })
  hl("TabLineSel",   { reverse = true })

  hl("VertSplit",    { fg = u.separator })
  hl("WinSeparator", { fg = u.separator })
  hl("LineNr",       { fg = u.line_nr })
  hl("Folded",       { fg = u.fg_dim, bg = u.bg_subtle })

  hl("ModeMsg",  { fg = u.fg_bright, bold = true })
  hl("MoreMsg",  { fg = d.ok, bold = true })
  hl("Question", { fg = d.ok, bold = true })
  hl("WildMenu", { reverse = true })

  -- Plugin UI (Telescope, blink.cmp, nvim-tree, notifications, neotest, render-markdown)
  hl("TelescopeBorder",         { fg = u.border })
  hl("TelescopePromptTitle",    { fg = u.accent, bold = true })
  hl("TelescopeResultsTitle",   { fg = u.accent, bold = true })
  hl("TelescopePreviewTitle",   { fg = u.accent, bold = true })
  hl("TelescopeMatching",       { fg = u.accent_bright, bold = true })
  hl("TelescopeSelection",      { fg = u.fg_bright, bg = u.accent_bg, bold = true })
  hl("TelescopeSelectionCaret", { fg = u.accent_bright, bg = u.accent_bg, bold = true })

  hl("BlinkCmpMenu",                { fg = u.fg, bg = u.float_bg })
  hl("BlinkCmpMenuBorder",          { fg = u.border })
  hl("BlinkCmpDocBorder",           { fg = u.border })
  hl("BlinkCmpSignatureHelpBorder", { fg = u.border })
  hl("BlinkCmpGhostText",           { fg = u.fg_subtle, italic = true })

  hl("NvimTreeGitNewIcon",     { fg = d.add })
  hl("NvimTreeGitStagedIcon",  { fg = d.add })
  hl("NvimTreeGitDeletedIcon", { fg = d.delete })
  hl("NvimTreeGitMergeIcon",   { fg = d.delete })
  hl("NvimTreeGitDirtyIcon",   { fg = d.change })
  hl("NvimTreeGitRenamedIcon", { fg = d.change })

  hl("NotificationInfo",    { fg = u.fg, bg = u.float_bg })
  hl("NotificationWarning", { fg = d.warn, bg = u.float_bg })
  hl("NotificationError",   { fg = d.error, bg = u.float_bg })

  hl("NeotestPassed",  { fg = d.ok })
  hl("NeotestFailed",  { fg = d.error })
  hl("NeotestRunning", { fg = d.warn })
  hl("NeotestSkipped", { fg = d.info })

  hl("RenderMarkdownH1",         { fg = u.fg_bright, bold = true })
  hl("RenderMarkdownH1Bg",       { fg = u.fg_bright, bg = u.accent_bg_hi, bold = true })
  hl("RenderMarkdownH2",         { fg = u.accent_bright, bold = true })
  hl("RenderMarkdownH2Bg",       { fg = u.accent_bright, bg = u.accent_bg, bold = true })
  hl("RenderMarkdownH3",         { fg = u.accent, bold = true })
  hl("RenderMarkdownH3Bg",       { fg = u.accent, bg = u.float_bg, bold = true })
  hl("RenderMarkdownH4",         { fg = u.accent_alt, bold = true })
  hl("RenderMarkdownH4Bg",       { fg = u.accent_alt, bg = u.float_bg })
  hl("RenderMarkdownH5",         { fg = u.accent_soft })
  hl("RenderMarkdownH5Bg",       { fg = u.accent_soft, bg = u.float_bg })
  hl("RenderMarkdownH6",         { fg = u.accent_muted })
  hl("RenderMarkdownH6Bg",       { fg = u.accent_muted, bg = u.float_bg })
  hl("RenderMarkdownCode",       { bg = u.float_bg })
  hl("RenderMarkdownCodeInline", { fg = u.accent_bright, bg = u.accent_bg })
  hl("RenderMarkdownBullet",     { fg = u.accent })
  hl("RenderMarkdownTableHead",  { fg = u.accent, bold = true })
  hl("RenderMarkdownTableRow",   { fg = u.fg_muted })
  hl("RenderMarkdownDash",       { fg = u.separator })
  hl("RenderMarkdownQuote",      { fg = u.fg_dim, italic = true })

  -- Embedded Terminal Palette (Ghostty match)
  for i = 0, 15 do
    vim.g["terminal_color_" .. i] = palette.terminal.palette[i]
  end

  -- Other
  hl("Directory",  { fg = u.accent_bright })
  hl("Title",      { fg = u.fg_bright, bold = true })
  hl("Underlined", { fg = u.accent, underline = true })
  hl("Ignore",     { fg = u.fg_dim })
end

return M
