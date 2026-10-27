-- In this file I set all the global options, define functions,
-- and configure the per-plugin options.
-- keybinds at the bottom
require('plugins')
require('commands')

local opt = vim.opt
local g = vim.g
local cmd = vim.cmd
local api = vim.api

-- Persist all 26 global marks (A-Z) across sessions
opt.shada = "!,'100,<50,s10,h"

-- line numbers
opt.number = true
opt.relativenumber = true

-- line wrap
opt.wrap = false

opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.expandtab = true

api.nvim_create_user_command("Tabs", function ()
  vim.o.list = not vim.o.list
  opt.listchars = { tab = '>-' }
end, {}
)

-- other stuff idk how to categorize
opt.showmatch = true
opt.incsearch = false

-- scrolling
opt.scrolloff = 12
opt.ttyfast = true -- speed up scrolling
opt.mouse = '' -- dumb that i have to set it to empty string

-- visuals/colors
opt.signcolumn = 'yes'
opt.colorcolumn = '80'
opt.termguicolors = true -- some themes need this

-- idk honestly
opt.hidden = true -- keep buffers open
opt.completeopt = "menu,menuone,noselect"

-- set leader
g.mapleader = ' '
g.maplocalleader = ','

cmd.colorscheme('tokyonight')

-- Don't dim code flagged with the LSP "Unnecessary" diagnostic tag
local function clear_unnecessary_hl()
  vim.api.nvim_set_hl(0, "DiagnosticUnnecessary", {})
end
clear_unnecessary_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = clear_unnecessary_hl })

require('keybinds')
require('lsp')
