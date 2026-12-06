local config = require("vespers.config")
local palette = require("vespers.palette")
local theme = require("vespers.theme")
local util = require("vespers.util")

local M = {}

---@param opts? VespersConfig
function M.setup(opts)
  config.setup(opts)
end

---Return the resolved Vespers palette table for the active configuration.
---@param opts? VespersConfig
---@return table
function M.colors(opts)
  return palette.setup(config.extend(opts))
end

---@param opts? VespersConfig
function M.load(opts)
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = "vespers"

  local active_config = config.extend(opts)
  local colors = palette.setup(active_config)
  local highlights = theme.build(colors, active_config)

  util.apply_highlights(highlights)

  if active_config.terminal_colors then
    theme.apply_terminal(colors)
  end
end

return M
