local M = {}

local c = {
  -- Soft dark / gray / amethyst base (from monoish)
  black               = "#000000",
  float_bg            = "#18181C",
  dark_gray1          = "#222222",
  dark_gray2          = "#333333",
  cursorline_bg       = "#34303C",
  amethyst_bg         = "#2D2638",
  amethyst_bg_hi      = "#45385A",
  med_gray1           = "#555555",
  hint_underline      = "#7C808C",
  subtle_gray         = "#8A8E9A",
  comment             = "#9EA2AE",
  med_gray2           = "#888888",
  dim_silver          = "#8F929E",
  light_gray1         = "#C0C0C0",
  cool_silver         = "#C6C8D6",
  silver_lavender     = "#B4AACB",
  light_gray2         = "#D2D4DC",
  off_white           = "#EAEAEA",
  white               = "#ECEEF2",

  -- Soft pastel amethyst / lilac (from monoish)
  dusky_plum          = "#8A7FA8",
  smoky_amethyst      = "#B0A4CF",
  heather_mist        = "#9899B7",
  rosy_lavender       = "#A698B7",
  muted_lavender      = "#9B8FB8",
  wisteria_orchid     = "#CBB1DF",
  lilac               = "#D3B1E6",
  muted_lilac3        = "#DEBFFF",

  -- Softened steel-silvery blues (from neuromancer)
  muted_blue          = "#7A91B0",
  slate_blue          = "#859BB8",
  steel_blue          = "#8FA6C4",
  silver_orchid       = "#B6AED1",
  cool_mist           = "#AEBBC2",

  -- Softened weathered ambers / ochre (from neuromancer)
  warm_stone          = "#B5AEA0",
  soft_ochre          = "#C4B48E",
  soft_amber          = "#CEBE96",

  -- Diagnostics / status accents
  red                 = "#CC5555",
  yellow              = "#C4B48E",
  green               = "#60D060",
  muted_green         = "#8FBC8F",

  -- Terminal ANSI extras
  ansi_black          = "#282828",
  ansi_bright_black   = "#383838",
  ansi_white          = "#E8E8E8",
  ansi_cyan           = "#D8D8D8",
  ansi_bright_magenta = "#D0D0D0",
  ansi_bright_cyan    = "#E0E0E0",
  ansi_bright_white   = "#F0F0F0",
  selection_fg        = "#1C1C1C",
}

M.colors = c

-- Semantic syntax roles: 60-30-10 neutral base + 3 non-overlapping accents (amethyst, steel blue, soft amber)
M.syntax = {
  variable         = c.light_gray2,
  variable_builtin = c.cool_silver,
  parameter        = c.cool_silver,
  member           = c.light_gray1,
  func             = c.smoky_amethyst,
  func_call        = c.silver_lavender,
  func_builtin     = c.cool_silver,
  macro            = c.warm_stone,
  type             = c.steel_blue,
  type_builtin     = c.muted_blue,
  module           = c.slate_blue,
  keyword          = c.heather_mist,
  operator         = c.dim_silver,
  constant         = c.soft_amber,
  string           = c.cool_mist,
  number           = c.soft_ochre,
  special          = c.lilac,
  comment          = c.comment,
  delimiter        = c.dim_silver,
}

-- Semantic UI roles (monoish pastel amethyst)
M.ui = {
  fg             = c.light_gray2,
  fg_bright      = c.white,
  fg_dim         = c.comment,
  fg_subtle      = c.subtle_gray,
  fg_muted       = c.dim_silver,
  line_nr        = c.med_gray2,
  float_bg       = c.float_bg,
  bg_subtle      = c.dark_gray1,
  bg_surface     = c.dark_gray2,
  border         = c.med_gray1,
  separator      = c.dark_gray2,
  cursorline_bg  = c.cursorline_bg,
  accent_bg      = c.amethyst_bg,
  accent_bg_hi   = c.amethyst_bg_hi,
  accent         = c.smoky_amethyst,
  accent_bright  = c.lilac,
  accent_alt     = c.steel_blue,
  accent_soft    = c.soft_amber,
  accent_muted   = c.heather_mist,
  match_paren_fg = c.muted_lilac3,
}

-- Semantic diagnostic / diff roles
M.diag = {
  error          = c.red,
  warn           = c.soft_ochre,
  info           = c.muted_blue,
  hint           = c.comment,
  hint_underline = c.hint_underline,
  ok             = c.muted_green,
  add            = c.muted_green,
  change         = c.soft_ochre,
  change_ui      = c.muted_blue,
  delete         = c.red,
}

M.terminal = {
  background   = c.black,
  foreground   = c.ansi_bright_cyan,
  selection_bg = c.ansi_bright_white,
  selection_fg = c.selection_fg,
  palette = {
    [0]  = c.ansi_black,
    [1]  = c.red,
    [2]  = c.muted_green,
    [3]  = c.soft_amber,
    [4]  = c.muted_blue,
    [5]  = c.smoky_amethyst,
    [6]  = c.cool_mist,
    [7]  = c.ansi_white,
    [8]  = c.ansi_bright_black,
    [9]  = c.red,
    [10] = c.green,
    [11] = c.soft_ochre,
    [12] = c.steel_blue,
    [13] = c.lilac,
    [14] = c.ansi_bright_cyan,
    [15] = c.ansi_bright_white,
  },
}

M.tmux = {
  status_bg             = c.dark_gray2,
  status_fg             = c.light_gray2,
  message_bg            = c.black,
  message_fg            = c.white,
  pane_border_fg        = c.dark_gray2,
  pane_active_border_fg = c.smoky_amethyst,
}

return M
