-- Bytecode cache must come first
vim.loader.enable()
-- ============================================================================
-- 1. CORE OPTIONS & 0.12/0.13 NATIVE FEATURES
-- ============================================================================
vim.g.mapleader = ' '
vim.g.maplocalleader = ','

local o = vim.o
o.number = true
o.relativenumber = true
o.signcolumn = 'yes'
o.wrap = false
o.scrolloff = 6
o.ignorecase = true
o.smartcase = true
o.splitright = true
o.splitbelow = true
o.undofile = true
o.swapfile = false
o.autoread = true          -- 0.13 native file-watcher auto-reloads external changes
o.updatetime = 300         -- Controls CursorHold delay (ms) for diagnostic floats
o.winborder = 'rounded'    -- 0.12+ global floating window border
o.pumborder = 'rounded'    -- 0.12+ popup menu border
o.autocomplete = true      -- 0.12+ native insert-mode auto-completion
o.completeopt = 'menu,menuone,noselect,fuzzy'
o.diffopt = 'internal,filler,closeoff,algorithm:histogram,inline:word'

-- Indentation defaults (override per-filetype via after/ftplugin if needed)
o.expandtab = true
o.shiftwidth = 4
o.tabstop = 4

-- 0.12+ UI2: eliminates "Press ENTER" prompts cleanly
pcall(function()
  require('vim._core.ui2').enable({})
end)

vim.cmd.colorscheme("vellum")

-- ============================================================================
-- 2. NEOVIDE
-- ============================================================================
if vim.g.neovide then
  -- vim.o.guifont = 'IosevkaTermSlab NF:h18'
  vim.g.neovide_scale_factor = 1.0
  vim.g.neovide_padding_top = 6
  vim.g.neovide_padding_bottom = 6
  vim.g.neovide_padding_left = 8
  vim.g.neovide_padding_right = 8
  vim.g.neovide_refresh_rate = 120
  vim.g.neovide_refresh_rate_idle = 5
  vim.g.neovide_hide_mouse_when_typing = true
  vim.g.neovide_cursor_animation_length = 0.04 -- Snappy, not sluggish
  vim.g.neovide_cursor_trail_size = 0.1
  vim.g.neovide_scroll_animation_length = 0.1

  -- Zoom with Ctrl+= / Ctrl+- / Ctrl+0
  local function change_scale(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
  end
  vim.keymap.set('n', '<C-=>', function() change_scale(1.1) end, { desc = 'Neovide zoom in' })
  vim.keymap.set('n', '<C-->', function() change_scale(1 / 1.1) end, { desc = 'Neovide zoom out' })
  vim.keymap.set('n', '<C-0>', function() vim.g.neovide_scale_factor = 1.0 end, { desc = 'Neovide reset zoom' })
end

-- ============================================================================
-- 3. PLUGINS (NATIVE vim.pack)
-- ============================================================================
vim.pack.add({
  'https://github.com/nvim-mini/mini.nvim',
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/nvim-treesitter/nvim-treesitter',
  'https://github.com/stevearc/conform.nvim',
  'https://github.com/stevearc/oil.nvim',
  'https://github.com/nvim-orgmode/orgmode',
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/NeogitOrg/neogit',
})

-- ============================================================================
-- 4. MINI.NVIM (MAXIMISING SURFACE AREA)
-- ============================================================================
require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()

require('mini.ai').setup({ n_lines = 500 })
require('mini.surround').setup()
require('mini.pairs').setup()
require('mini.comment').setup()
require('mini.jump').setup()
require('mini.diff').setup()       -- Lightweight git hunk signs & overlay
require('mini.pick').setup()       -- Fuzzy finder + Neogit picker
require('mini.statusline').setup() -- Or delete this line to use 0.12's native statusline

vim.keymap.set('n', '<leader>f', '<cmd>Pick files<cr>', { desc = 'Find files' })
vim.keymap.set('n', '<leader>/', '<cmd>Pick grep_live<cr>', { desc = 'Live grep' })
vim.keymap.set('n', '<leader>b', '<cmd>Pick buffers<cr>', { desc = 'Buffers' })
vim.keymap.set('n', '<leader>h', '<cmd>Pick help<cr>', { desc = 'Help tags' })

-- ============================================================================
-- 5. TREESITTER
-- ============================================================================
local ts_langs = {
  'c', 'cpp', 'lua', 'odin', 'elixir', 'heex', 'eex',
  'html', 'css', 'javascript', 'typescript', 'tsx', 'json',
  'vim', 'vimdoc', 'query',
}

local ok_ts, ts = pcall(require, 'nvim-treesitter')
if ok_ts and ts.install then
  ts.install(ts_langs)
end

-- Enable native Treesitter highlighting & folding per filetype
vim.api.nvim_create_autocmd('FileType', {
  pattern = ts_langs,
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
    vim.wo.foldmethod = 'expr'
    vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
    vim.wo.foldlevel = 99
  end,
})

-- ============================================================================
-- 6. LSP & CURSORHOLD DIAGNOSTICS (0.11/0.12 NATIVE API)
-- ============================================================================
vim.diagnostic.config({
  virtual_text = false, -- Keep code clean; CursorHold float shows the message
  severity_sort = true,
  float = {
    source = 'if_many',
    border = 'rounded',
  },
})

-- Show diagnostic float when cursor rests on a squiggly
vim.api.nvim_create_autocmd('CursorHold', {
  callback = function()
    vim.diagnostic.open_float(nil, {
      focus = false,
      scope = 'cursor',
      close_events = { 'BufLeave', 'CursorMoved', 'InsertEnter', 'FocusLost' },
    })
  end,
})

-- Language-specific LSP overrides (nvim-lspconfig supplies the base definitions)
vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      runtime = { version = 'LuaJIT' },
      workspace = {
        checkThirdParty = false,
        library = { vim.env.VIMRUNTIME },
      },
    },
  },
})

vim.lsp.config('clangd', {
  cmd = { 'clangd', '--background-index', '--clang-tidy' },
})

-- Enable all servers (expects binaries on your $PATH)
vim.lsp.enable({
  'clangd',    -- C / C++
  'lua_ls',    -- Lua
  'ols',       -- Odin
  'elixirls',  -- Elixir (swap to 'expert' if using the newer official Elixir LS)
  'html',      -- HTML
  'cssls',     -- CSS
  'ts_ls',     -- JS / TS
})

-- Native 0.12+ defaults already bind: grn (rename), gra (code action),
-- grr (references), gri (implementation), grt (type def), grx (codelens), K (hover).
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
    end
    local opts = { buffer = ev.buf }
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
  end,
})

-- ============================================================================
-- 7. FORMATTING (CONFORM.NVIM)
-- ============================================================================
require('conform').setup({
  formatters_by_ft = {
    c = { 'clang-format' },
    cpp = { 'clang-format' },
    lua = { 'stylua' },
    odin = { 'odinfmt' },
    elixir = { 'mix' },
    html = { 'prettier' },
    css = { 'prettier' },
    javascript = { 'prettier' },
    typescript = { 'prettier' },
    javascriptreact = { 'prettier' },
    typescriptreact = { 'prettier' },
  },
  format_on_save = {
    timeout_ms = 500,
    lsp_format = 'fallback',
  },
})

vim.keymap.set({ 'n', 'v' }, '<leader>F', function()
  require('conform').format({ async = true, lsp_format = 'fallback' })
end, { desc = 'Format buffer' })

-- ============================================================================
-- 8. FILES (OIL.NVIM vs. 0.13 NATIVE DIR.LUA)
-- ============================================================================
local use_oil = true -- Flip to false to test Neovim 0.13's built-in dir.lua

if use_oil then
  require('oil').setup({
    default_file_explorer = true,
    view_options = { show_hidden = true },
  })
  vim.keymap.set('n', '-', '<cmd>Oil<cr>', { desc = 'Open parent directory (Oil)' })
else
  -- Disable legacy netrw so 0.13's native dir.lua handles directory buffers
  vim.g.loaded_netrw = 1
  vim.g.loaded_netrwPlugin = 1
  vim.keymap.set('n', '-', function()
    local dir = vim.fn.expand('%:p:h')
    vim.cmd.edit(dir ~= '' and dir or vim.fn.getcwd())
  end, { desc = 'Open parent directory (dir.lua)' })
end

require('orgmode').setup({
  org_agenda_files = '~/org/**/*',
  org_default_notes_file = '~/org/refile.org',
})

require('neogit').setup({
  integrations = {
    mini_pick = true,
  },
})
vim.keymap.set('n', '<leader>g', '<cmd>Neogit<cr>', { desc = 'Neogit' })
vim.keymap.set('n', '<leader>u', '<cmd>Undotree<cr>', { desc = 'Native Undotree' })
