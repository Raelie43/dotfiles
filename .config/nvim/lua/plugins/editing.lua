-- Icons (mocks nvim-web-devicons without adding another repo)
local mini_icons = require("mini.icons")
mini_icons.setup()
mini_icons.mock_nvim_web_devicons()

-- Extended around/inside text objects (functions, args, quotes, brackets)
require("mini.ai").setup({ n_lines = 500 })

-- Move lines & visual blocks with Alt+h/j/k/l
require("mini.move").setup()

-- Lightweight auto-pairs
require("mini.pairs").setup()

-- Surround on `gs` prefix so `s` stays dedicated to flash.nvim
require("mini.surround").setup({
  mappings = {
    add = "gsa",
    delete = "gsd",
    find = "gsf",
    find_left = "gsF",
    highlight = "gsh",
    replace = "gsr",
    update_n_lines = "gsn",
  },
})

-- Jump, Treesitter node select & remote ops
local flash = require("flash")
flash.setup({})

vim.keymap.set({ "n", "x", "o" }, "s", function() flash.jump() end, { desc = "Flash jump" })
vim.keymap.set({ "n", "x", "o" }, "S", function() flash.treesitter() end, { desc = "Flash Treesitter" })
vim.keymap.set("o", "r", function() flash.remote() end, { desc = "Flash remote" })
vim.keymap.set({ "o", "x" }, "R", function() flash.treesitter_search() end, { desc = "Flash Treesitter search" })
vim.keymap.set("c", "<C-s>", function() flash.toggle() end, { desc = "Toggle Flash search" })
