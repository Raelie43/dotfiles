-- Bytecode cache must come first
vim.loader.enable()

-- Experimental Neovim 0.13 UI2 (guarded in case module path changes on nightly)
local has_ui2, ui2 = pcall(require, "vim._core.ui2")
if has_ui2 and type(ui2.enable) == "function" then
  ui2.enable({})
end

-- Set leader keys before loading plugins or mappings
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core settings
require("core.options")
require("core.keymaps")
require("core.autocmds")
require("core.neovide")

-- Plugins via vim.pack
require("plugins")

-- Load custom marathon colorscheme after plugins so highlight overrides stick
local ok, err = pcall(vim.cmd.colorscheme, "marathon")
if not ok then
  vim.notify("Colorscheme 'marathon' not found in colors/ (" .. err .. ")", vim.log.levels.WARN)
end
