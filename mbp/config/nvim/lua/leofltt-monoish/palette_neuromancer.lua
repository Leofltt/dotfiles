local M = {}

local c = {
  -- Deep charcoal / architectural concrete grays
  black             = "#000000",
  float_bg          = "#161418",
  dark_concrete     = "#201E22",
  concrete_bg       = "#323034",
  cursorline_bg     = "#2B222D",
  plum_bg           = "#331C30",
  plum_bg_hi        = "#54244C",
  med_concrete      = "#55515A",
  hint_underline    = "#7A7480",
  subtle_concrete   = "#8A8490",
  comment           = "#9A949E",
  line_nr           = "#858088",
  dim_silver        = "#918B94",
  light_concrete    = "#BFBCB8",
  cool_silver       = "#C8C5CE",
  paper             = "#D6D4CF",
  off_white         = "#EAE8E3",
  white             = "#EEEDE9",

  -- Neuromancer cover: glass steel blues
  muted_blue        = "#6B829E",
  slate_blue        = "#7B93B0",
  steel_blue        = "#829BB8",
  glass_mist        = "#A8B7C2",
  glass_bright      = "#C8D3DC",

  -- Neuromancer cover: weathered amber / ochre stone
  warm_stone        = "#BFA984",
  ochre             = "#CBB57C",
  amber             = "#D4BA82",

  -- Neuromancer cover: crimson facade, muted sage
  crimson           = "#C43B4B",
  muted_green       = "#84A98C",
  green             = "#72B87F",

  -- Neuromancer cover: restrained plum & sparse electric magenta
  dusky_plum        = "#9E5C8A",
  muted_plum        = "#9E6B88",
  berry_plum        = "#B0688E",
  muted_rose        = "#B87A96",
  orchid            = "#D15CA8",
  magenta           = "#E366BA",
  magenta_bright    = "#E882C8",

  -- Terminal ANSI extras
  ansi_bright_black = "#3A363E",
  selection_fg      = "#161418",
}

M.colors = c

-- Semantic syntax roles: 60-30-10 concrete base + steel blue glass, amber/ochre stone, restrained plum/magenta
M.syntax = {
  variable         = c.paper,
  variable_builtin = c.cool_silver,
  parameter        = c.cool_silver,
  member           = c.light_concrete,
  func             = c.orchid,
  func_call        = c.cool_silver,
  func_builtin     = c.cool_silver,
  macro            = c.warm_stone,
  type             = c.steel_blue,
  type_builtin     = c.muted_blue,
  module           = c.slate_blue,
  keyword          = c.berry_plum,
  operator         = c.dim_silver,
  constant         = c.amber,
  string           = c.glass_mist,
  number           = c.ochre,
  special          = c.magenta,
  comment          = c.comment,
  delimiter        = c.dim_silver,
}

-- Semantic UI roles
M.ui = {
  fg             = c.paper,
  fg_bright      = c.white,
  fg_dim         = c.comment,
  fg_subtle      = c.subtle_concrete,
  fg_muted       = c.dim_silver,
  line_nr        = c.line_nr,
  float_bg       = c.float_bg,
  bg_subtle      = c.dark_concrete,
  bg_surface     = c.concrete_bg,
  border         = c.med_concrete,
  separator      = c.concrete_bg,
  cursorline_bg  = c.cursorline_bg,
  accent_bg      = c.plum_bg,
  accent_bg_hi   = c.plum_bg_hi,
  accent         = c.orchid,
  accent_bright  = c.magenta,
  accent_alt     = c.steel_blue,
  accent_soft    = c.amber,
  accent_muted   = c.berry_plum,
  match_paren_fg = c.magenta_bright,
}

-- Semantic diagnostic / diff roles
M.diag = {
  error          = c.crimson,
  warn           = c.ochre,
  info           = c.muted_blue,
  hint           = c.comment,
  hint_underline = c.hint_underline,
  ok             = c.muted_green,
  add            = c.muted_green,
  change         = c.ochre,
  change_ui      = c.muted_blue,
  delete         = c.crimson,
}

M.terminal = {
  background   = c.black,
  foreground   = c.paper,
  selection_bg = c.off_white,
  selection_fg = c.selection_fg,
  palette = {
    [0]  = c.dark_concrete,
    [1]  = c.crimson,
    [2]  = c.muted_green,
    [3]  = c.warm_stone,
    [4]  = c.muted_blue,
    [5]  = c.orchid,
    [6]  = c.glass_mist,
    [7]  = c.paper,
    [8]  = c.ansi_bright_black,
    [9]  = c.crimson,
    [10] = c.green,
    [11] = c.ochre,
    [12] = c.slate_blue,
    [13] = c.magenta,
    [14] = c.glass_bright,
    [15] = c.off_white,
  },
}

M.tmux = {
  status_bg             = c.concrete_bg,
  status_fg             = c.paper,
  message_bg            = c.black,
  message_fg            = c.white,
  pane_border_fg        = c.concrete_bg,
  pane_active_border_fg = c.orchid,
}

return M
