vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt
o.number = false
o.relativenumber = false
o.signcolumn = "no"
o.laststatus = 0
o.cmdheight = 0
o.showmode = false
o.showcmd = false
o.ruler = false
o.fillchars = { eob = " ", vert = "│" }
o.termguicolors = true
o.winborder = "single"
o.undofile = true
o.ignorecase = true
o.smartcase = true
o.updatetime = 200
o.clipboard = "unnamedplus"
