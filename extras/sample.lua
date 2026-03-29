-- Belafonte: A warm, muted color theme
local M = {}

local DEFAULT_OPTIONS = {
  variant = "auto",
  terminal_colors = true,
  transparent = false,
}

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", DEFAULT_OPTIONS, opts or {})
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end

  vim.g.colors_name = "belafonte"
  vim.o.termguicolors = true

  local palette = require("belafonte.palette")
  local variant = M.config.variant

  if variant == "auto" then
    variant = vim.o.background == "light" and "light" or "dark"
  end

  local colors = variant == "light" and palette.light or palette.dark

  for group, hl in pairs(colors) do
    vim.api.nvim_set_hl(0, group, hl)
  end

  return true
end

return M
