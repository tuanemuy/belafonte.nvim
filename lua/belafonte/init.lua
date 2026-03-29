local M = {}

M.config = {
  variant = "auto", -- "auto", "dark", "light"
  terminal_colors = true,
}

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

function M.load()
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
  end

  vim.g.colors_name = "belafonte"
  vim.o.termguicolors = true

  local palette = require("belafonte.palette")
  local highlights = require("belafonte.highlights")

  local variant = M.config.variant
  if variant == "auto" then
    variant = vim.o.background == "light" and "light" or "dark"
  end

  local p = variant == "light" and palette.light or palette.dark
  vim.o.background = variant == "light" and "light" or "dark"

  local hl_groups = highlights.setup(p)
  for group, opts in pairs(hl_groups) do
    vim.api.nvim_set_hl(0, group, opts)
  end

  if M.config.terminal_colors then
    vim.g.terminal_color_0 = p.black
    vim.g.terminal_color_1 = p.red
    vim.g.terminal_color_2 = p.green
    vim.g.terminal_color_3 = p.yellow
    vim.g.terminal_color_4 = p.blue
    vim.g.terminal_color_5 = p.magenta
    vim.g.terminal_color_6 = p.cyan
    vim.g.terminal_color_7 = p.white
    vim.g.terminal_color_8 = p.bright_black
    vim.g.terminal_color_9 = p.bright_red
    vim.g.terminal_color_10 = p.bright_green
    vim.g.terminal_color_11 = p.bright_yellow
    vim.g.terminal_color_12 = p.bright_blue
    vim.g.terminal_color_13 = p.bright_magenta
    vim.g.terminal_color_14 = p.bright_cyan
    vim.g.terminal_color_15 = p.bright_white
  end
end

return M
