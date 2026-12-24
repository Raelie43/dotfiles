-- Completion engine (uses prebuilt fuzzy binaries via version range in plugins/init.lua)
local blink = require("blink.cmp")
blink.setup({
  keymap = { preset = "default" }, -- <C-y> accept, <C-n>/<C-p> move, <C-Space> open
  appearance = {
    nerd_font_variant = "mono",
  },
  completion = {
    documentation = {
      auto_show = true,
      window = { border = "rounded" },
    },
    menu = {
      border = "rounded",
    },
  },
  signature = {
    enabled = true,
    window = { border = "rounded" },
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  fuzzy = {
    implementation = "prefer_rust_with_warning",
  },
})

-- Pass blink.cmp capabilities to all native LSP configs
vim.lsp.config("*", {
  capabilities = blink.get_lsp_capabilities(),
})

-- Tailored lua_ls settings for Neovim config editing
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = { vim.env.VIMRUNTIME },
        checkThirdParty = false,
      },
      telemetry = { enable = false },
    },
  },
})

-- Enable servers (only servers installed on PATH will attach)
vim.lsp.enable({
  "lua_ls",
  "clangd",
  "ols",
  "zls",
})

-- Add classic go-to bindings alongside built-in grn/gra/grr/gri/grt/gO/K
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("config_lsp_keymaps", { clear = true }),
  callback = function(ev)
    local map = function(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
    end
    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
  end,
})
