local function assert_eq(actual, expected, msg)
  if actual ~= expected then
    error(string.format("%s: expected %s, got %s", msg, vim.inspect(expected), vim.inspect(actual)), 2)
  end
end

local function assert_true(cond, msg)
  if not cond then
    error("Assertion failed: " .. msg, 2)
  end
end

local function hl_hex(num)
  if not num then
    return nil
  end
  return string.format("#%06X", num)
end

local function rel_luminance(hex)
  local h = hex:gsub("#", "")
  local function chan(s)
    local v = tonumber(s, 16) / 255.0
    if v <= 0.03928 then
      return v / 12.92
    end
    return ((v + 0.055) / 1.055) ^ 2.4
  end
  local r, g, b = chan(h:sub(1, 2)), chan(h:sub(3, 4)), chan(h:sub(5, 6))
  return 0.2126 * r + 0.7152 * g + 0.0722 * b
end

local function contrast_ratio(hex1, hex2)
  local l1, l2 = rel_luminance(hex1), rel_luminance(hex2)
  if l1 < l2 then
    l1, l2 = l2, l1
  end
  return (l1 + 0.05) / (l2 + 0.05)
end

-- 1. Default colorscheme load
vim.cmd("colorscheme vespers")
assert_eq(vim.g.colors_name, "vespers", "colors_name")
assert_eq(vim.o.background, "dark", "background")

local vespers = require("vespers")
local c = vespers.colors()

-- 2. Strict palette fidelity to omarchy-vespers-theme/colors.toml
local expected_palette = {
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
}

for k, hex in pairs(expected_palette) do
  assert_eq(c[k], hex, "palette." .. k)
end

-- 3. WCAG AA (>= 4.5:1) contrast check for all primary foreground & syntax colors on bg
local syntax_fgs = {
  "fg", "fg_light", "fg_bright", "muted",
  "red", "yellow", "orange", "green", "cyan", "blue", "magenta",
  "bright_red", "bright_yellow", "bright_green", "bright_cyan", "bright_blue", "bright_magenta",
}
for _, name in ipairs(syntax_fgs) do
  local ratio = contrast_ratio(c[name], c.bg)
  assert_true(ratio >= 4.5, string.format("contrast ratio for %s (%s) on bg is %.2f (< 4.5)", name, c[name], ratio))
end

-- 4. Core highlight group checks
local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
assert_eq(hl_hex(normal.fg), "#E8DEC7", "Normal.fg")
assert_eq(hl_hex(normal.bg), "#1B1B17", "Normal.bg")

local comment = vim.api.nvim_get_hl(0, { name = "Comment" })
assert_eq(hl_hex(comment.fg), "#968D7B", "Comment.fg")
assert_eq(comment.italic, true, "Comment.italic default")

local str = vim.api.nvim_get_hl(0, { name = "String" })
assert_eq(hl_hex(str.fg), "#A9B185", "String.fg")

local func = vim.api.nvim_get_hl(0, { name = "Function" })
assert_eq(hl_hex(func.fg), "#94ADBA", "Function.fg")

local kw = vim.api.nvim_get_hl(0, { name = "Keyword" })
assert_eq(hl_hex(kw.fg), "#BCA1B1", "Keyword.fg")
assert_true(not kw.italic, "Keyword.italic default should be disabled")

local ts_ret = vim.api.nvim_get_hl(0, { name = "@keyword.return" })
assert_eq(hl_hex(ts_ret.fg), "#DD8877", "@keyword.return.fg")

local diag_err = vim.api.nvim_get_hl(0, { name = "DiagnosticError" })
assert_eq(hl_hex(diag_err.fg), "#DD8877", "DiagnosticError.fg")

local lsp_fn = vim.api.nvim_get_hl(0, { name = "@lsp.type.function" })
assert_eq(lsp_fn.link, "@function", "@lsp.type.function link")

local telescope = vim.api.nvim_get_hl(0, { name = "TelescopeSelection" })
assert_eq(hl_hex(telescope.bg), "#50412E", "TelescopeSelection.bg")

local gitsigns = vim.api.nvim_get_hl(0, { name = "GitSignsAdd" })
assert_eq(hl_hex(gitsigns.fg), "#A9B185", "GitSignsAdd.fg")

local blink = vim.api.nvim_get_hl(0, { name = "BlinkCmpLabelMatch" })
assert_eq(hl_hex(blink.fg), "#E8C68A", "BlinkCmpLabelMatch.fg")

-- 5. Terminal ANSI colors 0..15
local expected_ansi = {
  [0] = "#1B1B17", [1] = "#DD8877", [2] = "#A9B185", [3] = "#C8A36D",
  [4] = "#94ADBA", [5] = "#BCA1B1", [6] = "#97B7AE", [7] = "#E8DEC7",
  [8] = "#968D7B", [9] = "#F1A28F", [10] = "#C4CC9D", [11] = "#E8C68A",
  [12] = "#B2C9D4", [13] = "#D9BCCC", [14] = "#B3D1C7", [15] = "#FFF2D8",
}
for i = 0, 15 do
  assert_eq(vim.g["terminal_color_" .. i], expected_ansi[i], "terminal_color_" .. i)
end

-- 6. Configuration options (transparent, dim_inactive, styles, callbacks)
vespers.setup({
  transparent = true,
  dim_inactive = true,
  styles = {
    comments = { italic = false },
    keywords = { italic = true },
  },
  on_colors = function(colors)
    colors.custom_test_gold = "#E8C68A"
  end,
  on_highlights = function(highlights, colors)
    highlights.VespersCustomTest = { fg = colors.custom_test_gold, bold = true }
  end,
})
vim.cmd("colorscheme vespers")

local normal_tr = vim.api.nvim_get_hl(0, { name = "Normal" })
assert_eq(normal_tr.bg, nil, "Normal.bg when transparent=true")

local comment_no_it = vim.api.nvim_get_hl(0, { name = "Comment" })
assert_true(not comment_no_it.italic, "Comment.italic when disabled")

local kw_it = vim.api.nvim_get_hl(0, { name = "Keyword" })
assert_eq(kw_it.italic, true, "Keyword.italic when enabled")

local custom_hl = vim.api.nvim_get_hl(0, { name = "VespersCustomTest" })
assert_eq(hl_hex(custom_hl.fg), "#E8C68A", "on_highlights custom group fg")
assert_eq(custom_hl.bold, true, "on_highlights custom group bold")

-- Reset setup for remaining checks
vespers.setup({ transparent = false, dim_inactive = true })
vim.cmd("colorscheme vespers")
local normal_nc = vim.api.nvim_get_hl(0, { name = "NormalNC" })
assert_eq(hl_hex(normal_nc.bg), "#151512", "NormalNC.bg when dim_inactive=true")

-- 7. Vimscript g:vespers_* globals bridge in Neovim
require("vespers.config").options = nil
vim.g.vespers_transparent = 1
vim.g.vespers_italic_comments = 0
vim.cmd("colorscheme vespers")
assert_eq(vim.api.nvim_get_hl(0, { name = "Normal" }).bg, nil, "g:vespers_transparent bridge")
assert_true(not vim.api.nvim_get_hl(0, { name = "Comment" }).italic, "g:vespers_italic_comments bridge")
vim.g.vespers_transparent = nil
vim.g.vespers_italic_comments = nil
require("vespers.config").options = nil
vim.cmd("colorscheme vespers")

-- 8. Lualine theme
package.loaded["lualine.themes.vespers"] = nil
local lualine_theme = require("lualine.themes.vespers")
for _, mode in ipairs({ "normal", "insert", "visual", "replace", "command", "terminal", "inactive" }) do
  assert_true(type(lualine_theme[mode]) == "table", "lualine mode " .. mode)
  assert_true(type(lualine_theme[mode].a) == "table", "lualine mode " .. mode .. ".a")
  assert_true(type(lualine_theme[mode].b) == "table", "lualine mode " .. mode .. ".b")
  assert_true(type(lualine_theme[mode].c) == "table", "lualine mode " .. mode .. ".c")
end
assert_eq(lualine_theme.normal.a.bg, "#C8A36D", "lualine normal.a.bg")

-- 9. Palette parity check between lua/vespers/palette.lua and colors/vespers.vim
local vim_file = io.open("colors/vespers.vim", "r")
assert_true(vim_file ~= nil, "open colors/vespers.vim")
local vim_src = vim_file:read("*a")
vim_file:close()

local parity_checks = {
  accent = c.accent,
  selection = c.selection,
  muted = c.muted,
  bg = c.bg,
  bg_dark = c.bg_dark,
  bg_darker = c.bg_darker,
  bg_light = c.bg_light,
  fg = c.fg,
  fg_dark = c.fg_dark,
  fg_light = c.fg_light,
  fg_bright = c.fg_bright,
  red = c.red,
  yellow = c.yellow,
  orange = c.orange,
  green = c.green,
  cyan = c.cyan,
  blue = c.blue,
  magenta = c.magenta,
  brown = c.brown,
  bright_red = c.bright_red,
  bright_yellow = c.bright_yellow,
  bright_green = c.bright_green,
  bright_cyan = c.bright_cyan,
  bright_blue = c.bright_blue,
  bright_magenta = c.bright_magenta,
  bg_search = c.bg_search,
  border = c.border,
  gutter = c.gutter,
  indent_guide = c.indent_guide,
  indent_guide_active = c.indent_guide_active,
  bg_fold = c.bg_fold,
  diff_add = c.diff.add,
  diff_delete = c.diff.delete,
  diff_change = c.diff.change,
  diff_text = c.diff.text,
}

for key, expected_hex in pairs(parity_checks) do
  local pattern = "'" .. key .. "':%s*%['(#[0-9A-Fa-f]+)'"
  local found = vim_src:match(pattern)
  assert_eq(found, expected_hex, "colors/vespers.vim parity for " .. key)
end

print("ALL NEOVIM TESTS PASSED")
