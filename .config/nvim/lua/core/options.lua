local opt = vim.opt
local is_windows = vim.uv.os_uname().sysname == "Windows_NT"

-- Line numbers & gutter
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true

-- Indentation (Lua/JSON/YAML/etc. overridden to 2 spaces in autocmds.lua)
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Splits & scrolling
opt.splitright = true
opt.splitbelow = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.linebreak = true

-- UI & responsiveness
opt.termguicolors = true
opt.winborder = "rounded"
opt.updatetime = 250       -- Triggers CursorHold diagnostics & gitsigns quickly
opt.timeoutlen = 300       -- Snappy which-key popup
opt.confirm = true         -- Prompt to save instead of failing on :q
opt.showmode = false       -- Handled by lualine via tabnv

-- Clipboard & persistent undo (cross-platform)
opt.clipboard = "unnamedplus"
opt.undofile = true
opt.swapfile = false

-- Native Treesitter folding (open by default)
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99
opt.foldenable = true

-- Completion popup defaults
opt.completeopt = { "menu", "menuone", "noselect" }

-- Cross-platform shell selection
if is_windows then
  local shell = vim.fn.executable("pwsh") == 1 and "pwsh" or "powershell"
  opt.shell = shell
  opt.shellcmdflag = table.concat({
    "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command",
    "[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();",
    "$PSDefaultParameterValues['Out-File:Encoding']='utf8';",
  }, " ")
  opt.shellredir = '2>&1 | %%{ "$_" } | Out-File %s; exit $LastExitCode'
  if shell == "pwsh" then
    opt.shellpipe = '2>&1 | %%{ "$_" } | Tee-Object -FilePath %s; exit $LastExitCode'
  else
    opt.shellpipe = '2>&1 | %%{ "$_" } | tee %s; exit $LastExitCode'
  end
  opt.shellquote = ""
  opt.shellxquote = ""
end
-- On Linux/macOS, leaving opt.shell unset uses your POSIX $SHELL.
-- (If your login shell is fish, some plugins expect a POSIX shell like zsh/sh.)
