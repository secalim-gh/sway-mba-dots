vim.g.have_nerd_font = true
require "secalim.remap"
require "secalim.plugins"
require "secalim.options"
require "secalim.autocommands"
-- vim.cmd[[colorscheme tokyonight]]
vim.api.nvim_set_hl(0, "Normal",  { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat",  { bg = "none" })
vim.api.nvim_set_hl(0, "NeoTreeNormal",  { bg = "none" })

