-- Oil: filesystem as a buffer
require("oil").setup({
  default_file_explorer = true,
  view_options = {
    show_hidden = true,
  },
  float = {
    border = "rounded",
  },
})

vim.keymap.set("n", "-", "<Cmd>Oil<CR>", { desc = "Open parent directory (Oil)" })
vim.keymap.set("n", "<leader>e", "<Cmd>Oil --float<CR>", { desc = "Open Oil (float)" })

-- Conform: format on save with LSP fallback
local conform = require("conform")
conform.setup({
  formatters_by_ft = {
    lua = { "stylua" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    zig = { "zigfmt" },
    odin = { "odinfmt" },
    python = { "ruff_format", "black" },
    javascript = { "prettier" },
    typescript = { "prettier" },
    json = { "prettier" },
    markdown = { "prettier" },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = "fallback",
  },
})

vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  conform.format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer or selection" })

-- Neowiki: cross-platform path (confirm exact option keys in :help neowiki if updated)
local ok, neowiki = pcall(require, "neowiki")
if ok and type(neowiki.setup) == "function" then
  neowiki.setup({
    wiki_dirs = {
      { name = "wiki", path = vim.fs.normalize("~/wiki") },
    },
  })
end
