local util = require("vespers.util")

local M = {}

---Core palette strictly matching omarchy-vespers-theme/colors.toml.
M.base = {
  accent = "#C8A36D",
  selection = "#50412E",
  muted = "#968D7B",

  bg = "#1B1B17",
  bg_dark = "#151512",
  bg_darker = "#10110F",
  bg_light = "#2A2820",

  fg = "#E8DEC7",
  fg_dark = "#968D7B",
  fg_light = "#BFB39A",
  fg_bright = "#FFF2D8",

  red = "#DD8877",
  yellow = "#C8A36D",
  orange = "#D7976D",
  green = "#A9B185",
  cyan = "#97B7AE",
  blue = "#94ADBA",
  magenta = "#BCA1B1",
  brown = "#876A4E",

  bright_red = "#F1A28F",
  bright_yellow = "#E8C68A",
  bright_green = "#C4CC9D",
  bright_cyan = "#B3D1C7",
  bright_blue = "#B2C9D4",
  bright_magenta = "#D9BCCC",

  cursor = "#E8DEC7",
  selection_fg = "#FFF2D8",
  selection_bg = "#50412E",

  none = "NONE",
}

---Build the complete semantic color table for a given config.
---@param config VespersConfig
---@return table
function M.setup(config)
  local c = vim.deepcopy(M.base)

  -- Aliases matching colors.toml field names for user on_colors convenience
  c.background = c.bg
  c.dark_background = c.bg_dark
  c.darker_background = c.bg_darker
  c.lighter_background = c.bg_light
  c.foreground = c.fg
  c.dark_foreground = c.fg_dark
  c.light_foreground = c.fg_light
  c.bright_foreground = c.fg_bright

  -- Subtle derived UI surfaces blended strictly from the base palette
  c.bg_highlight = c.bg_light
  c.bg_visual = c.selection
  c.bg_search = util.blend(c.accent, c.bg, 0.28)
  c.bg_incsearch = c.accent
  c.bg_statusline = c.bg_dark
  c.bg_popup = c.bg_dark
  c.bg_sidebar = config.styles.sidebars == "transparent" and c.none
    or config.styles.sidebars == "dark" and c.bg_dark
    or c.bg
  c.bg_float = config.styles.floats == "transparent" and c.none
    or config.styles.floats == "dark" and c.bg_dark
    or c.bg

  c.border = util.blend(c.brown, c.bg, 0.55)
  c.border_highlight = c.accent
  c.gutter = util.blend(c.muted, c.bg, 0.55)
  c.indent_guide = util.blend(c.muted, c.bg, 0.22)
  c.indent_guide_active = util.blend(c.accent, c.bg, 0.55)
  c.bg_fold = util.blend(c.bg_light, c.bg, 0.70)

  -- Semantic git & diff tones
  c.git = {
    add = c.green,
    change = c.blue,
    delete = c.red,
    ignore = c.muted,
  }

  c.diff = {
    add = util.blend(c.green, c.bg, 0.16),
    delete = util.blend(c.red, c.bg, 0.16),
    change = util.blend(c.blue, c.bg, 0.14),
    text = util.blend(c.accent, c.bg, 0.28),
  }

  -- Semantic diagnostic colors and soft virtual-text backgrounds
  c.error = c.red
  c.warning = c.yellow
  c.info = c.blue
  c.hint = c.cyan
  c.ok = c.green

  c.diag_bg = {
    error = util.blend(c.error, c.bg, 0.12),
    warning = util.blend(c.warning, c.bg, 0.12),
    info = util.blend(c.info, c.bg, 0.12),
    hint = util.blend(c.hint, c.bg, 0.12),
    ok = util.blend(c.ok, c.bg, 0.12),
  }

  -- ANSI terminal colors 0..15 matching colors.toml
  c.terminal = {
    [0] = c.bg,
    [1] = c.red,
    [2] = c.green,
    [3] = c.yellow,
    [4] = c.blue,
    [5] = c.magenta,
    [6] = c.cyan,
    [7] = c.fg,
    [8] = c.muted,
    [9] = c.bright_red,
    [10] = c.bright_green,
    [11] = c.bright_yellow,
    [12] = c.bright_blue,
    [13] = c.bright_magenta,
    [14] = c.bright_cyan,
    [15] = c.fg_bright,
  }

  if config.on_colors then
    config.on_colors(c)
  end

  return c
end

return M
