-- Name:      leofltt-monoish
-- Author:    LeoFltt
-- License:   MIT
-- Version:   2.0 (Lua theme backed by leofltt-monoish.palette)

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "leofltt-monoish"
vim.opt.background = "dark"
vim.opt.termguicolors = true

local palette = require("leofltt-monoish.palette")
local c = palette.colors

local function hl(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end

-- Basic Code Elements (Normal bg NONE for terminal transparency)
hl("Normal",     { fg = c.light_gray2 })
hl("Comment",    { fg = c.comment, italic = true })
hl("Identifier", { fg = c.light_gray2 })
hl("Function",   { fg = c.smoky_amethyst, bold = true })
hl("Statement",  { fg = c.heather_mist, bold = true })
hl("Keyword",    { link = "Statement" })
hl("Structure",  { link = "Statement" })
hl("PreProc",    { fg = c.warm_stone })
hl("Type",       { fg = c.wisteria_orchid })
hl("StorageClass", { link = "Type" })
hl("Label",      { link = "Type" })

-- Literals
hl("Constant",   { fg = c.lavender_dream })
hl("String",     { fg = c.cool_mist })
hl("Character",  { fg = c.cool_mist })
hl("Number",     { fg = c.dusty_lilac })
hl("Float",      { fg = c.dusty_lilac })
hl("Boolean",    { fg = c.dusty_lilac, italic = true })

-- Special Syntax Elements
hl("Special",    { fg = c.lilac, bold = true })
hl("SpecialKey", { fg = c.comment, italic = true })
hl("NonText",    { fg = c.comment })
hl("Delimiter",  { fg = c.dim_silver })
hl("Operator",   { fg = c.muted_lavender })

-- Specific Language Elements
hl("rubySymbol",   { link = "String" })
hl("htmlTagN",     { link = "Normal" })
hl("cucumberTags", { link = "Statement" })

-- Treesitter Highlight Groups
hl("@variable",             { fg = c.light_gray2 })
hl("@variable.builtin",     { fg = c.rosy_lavender, italic = true })
hl("@variable.parameter",   { fg = c.cool_silver, italic = true })
hl("@variable.member",      { fg = c.light_gray1 })
hl("@property",             { link = "@variable.member" })

hl("@function",             { fg = c.smoky_amethyst, bold = true })
hl("@function.method",      { fg = c.smoky_amethyst, bold = true })
hl("@function.call",        { fg = c.muted_wisteria })
hl("@function.method.call", { fg = c.muted_wisteria })
hl("@function.builtin",     { fg = c.dusky_plum, italic = true })
hl("@function.macro",       { fg = c.warm_stone })

hl("@constructor",          { fg = c.wisteria_orchid })
hl("@type",                 { fg = c.wisteria_orchid })
hl("@type.builtin",         { fg = c.muted_wisteria_orchid })
hl("@type.qualifier",       { fg = c.heather_mist, italic = true })
hl("@module",               { fg = c.rosy_lavender })
hl("@namespace",            { link = "@module" })

hl("@keyword",              { fg = c.heather_mist, bold = true })
hl("@keyword.function",     { link = "@keyword" })
hl("@keyword.return",       { link = "@keyword" })
hl("@keyword.conditional",  { link = "@keyword" })
hl("@keyword.repeat",       { link = "@keyword" })
hl("@keyword.modifier",     { fg = c.heather_mist, italic = true })
hl("@keyword.operator",     { fg = c.muted_lavender })
hl("@keyword.import",       { fg = c.warm_stone })
hl("@keyword.directive",    { fg = c.warm_stone })
hl("@attribute",            { fg = c.warm_stone, italic = true })

hl("@constant",             { fg = c.lavender_dream })
hl("@constant.builtin",     { link = "@constant" })
hl("@string",               { fg = c.cool_mist })
hl("@string.escape",        { fg = c.lilac })
hl("@string.special",       { link = "@string.escape" })
hl("@number",               { fg = c.dusty_lilac })
hl("@number.float",         { link = "@number" })
hl("@boolean",              { fg = c.dusty_lilac, italic = true })
hl("@operator",             { fg = c.muted_lavender })
hl("@punctuation.delimiter",{ fg = c.dim_silver })
hl("@punctuation.bracket",  { fg = c.dim_silver })
hl("@punctuation.special",  { fg = c.rosy_lavender })
hl("@comment",              { fg = c.comment, italic = true })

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
hl("LspInlayHint",                    { fg = c.subtle_gray, italic = true })

-- Diagnostics & Todos
hl("Error",      { fg = c.red, bold = true })
hl("ErrorMsg",   { fg = c.white, bg = c.red, bold = true })
hl("WarningMsg", { fg = c.yellow, bold = true })
hl("Todo",       { fg = c.yellow, bold = true })

hl("DiagnosticError", { fg = c.red, bold = true })
hl("DiagnosticWarn",  { fg = c.yellow, bold = true })
hl("DiagnosticInfo",  { fg = c.muted_blue })
hl("DiagnosticHint",  { fg = c.comment, italic = true })
hl("DiagnosticOk",    { fg = c.muted_green })
hl("OkMsg",           { fg = c.muted_green })

hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn",  { undercurl = true, sp = c.yellow })
hl("DiagnosticUnderlineInfo",  { undercurl = true, sp = c.muted_blue })
hl("DiagnosticUnderlineHint",  { undercurl = true, sp = c.hint_underline })
hl("DiagnosticUnderlineOk",    { undercurl = true, sp = c.muted_green })
hl("DiagnosticDeprecated",     { strikethrough = true, sp = c.red })

hl("SpellBad",   { undercurl = true, sp = c.red })
hl("SpellCap",   { undercurl = true, sp = c.yellow })
hl("SpellRare",  { undercurl = true, sp = c.muted_blue })
hl("SpellLocal", { undercurl = true, sp = c.muted_green })

-- Diff, QuickFix & GitSigns
hl("DiffAdd",    { fg = c.muted_green })
hl("DiffDelete", { fg = c.red })
hl("DiffChange", { fg = c.yellow })
hl("DiffText",   { fg = c.white, bg = c.dark_gray2, bold = true })

hl("Added",       { fg = c.muted_green })
hl("Removed",     { fg = c.red })
hl("Changed",     { fg = c.muted_blue })
hl("@diff.plus",  { link = "Added" })
hl("@diff.minus", { link = "Removed" })
hl("@diff.delta", { link = "Changed" })

hl("QuickFixLine", { bg = c.cursorline_bg, bold = true })
hl("qfFileName",   { fg = c.lilac })
hl("qfLineNr",     { fg = c.med_gray2 })
hl("qfSeparator1", { fg = c.dim_silver })
hl("qfSeparator2", { fg = c.dim_silver })
hl("qfError",      { fg = c.red, bold = true })
hl("qfWarning",    { fg = c.yellow, bold = true })
hl("qfNote",       { fg = c.muted_blue, italic = true })
hl("qfInfo",       { fg = c.smoky_amethyst })

hl("GitSignsAdd",    { fg = c.muted_green })
hl("GitSignsChange", { fg = c.smoky_amethyst })
hl("GitSignsDelete", { fg = c.red })

-- Interface Elements
hl("Cursor",       { reverse = true })
hl("CursorLine",   { bg = c.cursorline_bg })
hl("CursorLineNr", { fg = c.lilac, bold = true })
hl("CursorColumn", { link = "CursorLine" })
hl("Visual",       { reverse = true })
hl("VisualNOS",    { link = "Visual" })

hl("Search",            { fg = c.lilac, bg = c.amethyst_bg, bold = true })
hl("CurSearch",         { fg = c.white, bg = c.amethyst_bg_hi, bold = true })
hl("IncSearch",         { fg = c.white, bg = c.amethyst_bg_hi, bold = true })
hl("Substitute",        { link = "IncSearch" })
hl("MatchParen",        { fg = c.muted_lilac3, bg = c.amethyst_bg, bold = true })
hl("LspReferenceText",  { bg = c.amethyst_bg })
hl("LspReferenceRead",  { bg = c.amethyst_bg })
hl("LspReferenceWrite", { bg = c.amethyst_bg, underline = true })

hl("Pmenu",      { fg = c.light_gray2, bg = c.dark_gray2 })
hl("PmenuSel",   { fg = c.white, bg = c.amethyst_bg_hi, bold = true })
hl("PmenuSbar",  { fg = c.med_gray1, bg = c.dark_gray1 })
hl("PmenuThumb", { fg = c.comment, bg = c.med_gray1 })

hl("NormalFloat", { fg = c.light_gray2, bg = c.float_bg })
hl("FloatBorder", { fg = c.med_gray1 })
hl("FloatTitle",  { fg = c.smoky_amethyst, bold = true })

hl("StatusLine",   { reverse = true })
hl("StatusLineNC", { fg = c.comment, bg = c.dark_gray1 })
hl("TabLine",      { fg = c.comment, bg = c.dark_gray1 })
hl("TabLineFill",  { fg = c.comment, bg = c.dark_gray1 })
hl("TabLineSel",   { reverse = true })

hl("VertSplit",    { fg = c.dark_gray2 })
hl("WinSeparator", { fg = c.dark_gray2 })
hl("LineNr",       { fg = c.med_gray2 })
hl("Folded",       { fg = c.comment, bg = c.dark_gray1 })

hl("ModeMsg",  { fg = c.white, bold = true })
hl("MoreMsg",  { fg = c.muted_green, bold = true })
hl("Question", { fg = c.muted_green, bold = true })
hl("WildMenu", { reverse = true })

-- Plugin UI (Telescope, blink.cmp, nvim-tree, notifications, neotest, render-markdown)
hl("TelescopeBorder",         { fg = c.med_gray1 })
hl("TelescopePromptTitle",    { fg = c.smoky_amethyst, bold = true })
hl("TelescopeResultsTitle",   { fg = c.smoky_amethyst, bold = true })
hl("TelescopePreviewTitle",   { fg = c.smoky_amethyst, bold = true })
hl("TelescopeMatching",       { fg = c.lilac, bold = true })
hl("TelescopeSelection",      { fg = c.white, bg = c.amethyst_bg, bold = true })
hl("TelescopeSelectionCaret", { fg = c.lilac, bg = c.amethyst_bg, bold = true })

hl("BlinkCmpMenu",                { fg = c.light_gray2, bg = c.float_bg })
hl("BlinkCmpMenuBorder",          { fg = c.med_gray1 })
hl("BlinkCmpDocBorder",           { fg = c.med_gray1 })
hl("BlinkCmpSignatureHelpBorder", { fg = c.med_gray1 })
hl("BlinkCmpGhostText",           { fg = c.subtle_gray, italic = true })

hl("NvimTreeGitNewIcon",     { fg = c.muted_green })
hl("NvimTreeGitStagedIcon",  { fg = c.muted_green })
hl("NvimTreeGitDeletedIcon", { fg = c.red })
hl("NvimTreeGitMergeIcon",   { fg = c.red })
hl("NvimTreeGitDirtyIcon",   { fg = c.yellow })
hl("NvimTreeGitRenamedIcon", { fg = c.yellow })

hl("NotificationInfo",    { fg = c.light_gray2, bg = c.float_bg })
hl("NotificationWarning", { fg = c.yellow, bg = c.float_bg })
hl("NotificationError",   { fg = c.red, bg = c.float_bg })

hl("NeotestPassed",  { fg = c.muted_green })
hl("NeotestFailed",  { fg = c.red })
hl("NeotestRunning", { fg = c.yellow })
hl("NeotestSkipped", { fg = c.muted_blue })

hl("RenderMarkdownH1",         { fg = c.white, bold = true })
hl("RenderMarkdownH1Bg",       { fg = c.white, bg = c.amethyst_bg_hi, bold = true })
hl("RenderMarkdownH2",         { fg = c.lilac, bold = true })
hl("RenderMarkdownH2Bg",       { fg = c.lilac, bg = c.amethyst_bg, bold = true })
hl("RenderMarkdownH3",         { fg = c.smoky_amethyst, bold = true })
hl("RenderMarkdownH3Bg",       { fg = c.smoky_amethyst, bg = c.float_bg, bold = true })
hl("RenderMarkdownH4",         { fg = c.wisteria_orchid, bold = true })
hl("RenderMarkdownH4Bg",       { fg = c.wisteria_orchid, bg = c.float_bg })
hl("RenderMarkdownH5",         { fg = c.muted_wisteria })
hl("RenderMarkdownH5Bg",       { fg = c.muted_wisteria, bg = c.float_bg })
hl("RenderMarkdownH6",         { fg = c.heather_mist })
hl("RenderMarkdownH6Bg",       { fg = c.heather_mist, bg = c.float_bg })
hl("RenderMarkdownCode",       { bg = c.float_bg })
hl("RenderMarkdownCodeInline", { fg = c.lilac, bg = c.amethyst_bg })
hl("RenderMarkdownBullet",     { fg = c.smoky_amethyst })
hl("RenderMarkdownTableHead",  { fg = c.smoky_amethyst, bold = true })
hl("RenderMarkdownTableRow",   { fg = c.dim_silver })
hl("RenderMarkdownDash",       { fg = c.dark_gray2 })
hl("RenderMarkdownQuote",      { fg = c.comment, italic = true })

-- Embedded Terminal Palette (Ghostty match)
for i = 0, 15 do
  vim.g["terminal_color_" .. i] = palette.terminal.palette[i]
end

-- Other
hl("Directory",  { fg = c.lilac })
hl("Title",      { fg = c.white, bold = true })
hl("Underlined", { fg = c.smoky_amethyst, underline = true })
hl("Ignore",     { fg = c.comment })
