-- Build hooks for vim.pack (must be defined before vim.pack.add)
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local name = ev.data.spec and ev.data.spec.name
    local kind = ev.data.kind
    if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

-- Explicit dependency list (vim.pack does not auto-install transitive deps)
vim.pack.add({
  -- Shared deps
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-lualine/lualine.nvim",

  -- Multiplexer
  "https://github.com/thiru/tabnv.nvim",

  -- Editing
  "https://github.com/nvim-mini/mini.nvim",
  "https://github.com/folke/flash.nvim",

  -- UI & fuzzy finding
  "https://github.com/folke/snacks.nvim",
  "https://github.com/folke/which-key.nvim",

  -- Files, formatting & wiki
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/echaya/neowiki.nvim",

  -- Git
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/NeogitOrg/neogit",

  -- Syntax / Treesitter
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },

  -- LSP & completion
  "https://github.com/neovim/nvim-lspconfig",
  -- Version range lets blink.cmp fetch prebuilt Rust fuzzy binaries without needing cargo
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

-- Order matters: editing.lua sets up mini.icons mock before UI/file/tab plugins initialize
require("plugins.editing")
require("plugins.ui")
require("plugins.tabnv")
require("plugins.files")
require("plugins.git")
require("plugins.treesitter")
require("plugins.lsp")
