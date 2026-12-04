vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "no"
vim.o.ruler = false
vim.o.fillchars = { eob = " ", vert = "│" }
vim.o.termguicolors = true
vim.o.winborder = "single"
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.updatetime = 200
vim.o.clipboard = "unnamedplus"
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/stevearc/conform.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" }, -- Required by neogit
	{ src = "https://github.com/NeogitOrg/neogit" },
	{ src = "https://github.com/nvim-orgmode/orgmode" },
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter', version = 'main'},
})

-- Theme lives in colors/marathon.lua
vim.cmd.colorscheme("marathon")

-- Mini.nvim QOL plugins
require('mini.icons').setup({style = 'glyph'})
require('mini.surround').setup({})
require('mini.notify').setup({lsp_progress = { enable = false})
require('mini.bufremove').setup({})
require('mini.statusline').setup({})
require('mini.extra').setup({})
require('mini.completion').setup({})
require('mini.pairs').setup({})
require('mini.ai').setup({})

-- Floating Picker
require("mini.pick").setup({
	window = {
		config = function()
			local height = math.floor(0.45 * vim.o.lines)
			local width = math.floor(0.60 * vim.o.columns)
			return {
				anchor = "NW",
				height = height,
				width = width,
				row = math.floor(0.5 * (vim.o.lines - height)),
				col = math.floor(0.5 * (vim.o.columns - width)),
				border = "single",
			}
		end,
	},
})

-- File Explorer
require("oil").setup({
	default_file_explorer = true,
	columns = {},
	view_options = { show_hidden = true },
	float = { padding = 4, max_width = 80, max_height = 24, border = "single" },
	keymaps = { ["q"] = "actions.close" },
})

-- Git
require("neogit").setup({
	kind = "floating",
	disable_hint = true,
	graph_style = "unicode",
	floating = { relative = "editor", width = 0.8, height = 0.75, border = "single" },
})

-- Orgmode (matches ~/orgfiles/)
require("orgmode").setup({
	org_agenda_files = "~/orgfiles/**/*",
	org_default_notes_file = "~/orgfiles/refile.org",
	win_split_mode = "float",
	org_capture_templates = {
		t = { description = "Task", template = "* TODO %?\n  CREATED: %u", target = "~/orgfiles/refile.org" },
		m = { description = "Meeting", template = "* %? :meeting:\n  %^T", target = "~/orgfiles/refile.org" },
		n = { description = "Note", template = "* %?\n  %u", target = "~/orgfiles/refile.org" },
	},
})


-- Per-language build commands for :make
local compile_group = vim.api.nvim_create_augroup("CompileCommands", { clear = true })
local compilers = {
	rust = "cargo build",
	zig = "zig build",
	c = "make",
	cpp = "make",
}

vim.api.nvim_create_autocmd("FileType", {
	group = compile_group,
	pattern = vim.tbl_keys(compilers),
	callback = function(args)
		vim.bo[args.buf].makeprg = compilers[args.match]
	end,
})

-- Auto-open quickfix window when :make produces errors
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
	group = compile_group,
	pattern = "[^l]*",
	command = "cwindow",
})

-- Formatters setup
require('conform').setup({
    formatters_by_ft = {
        lua = {"stylua"},
        rust = {"rustfmt"},
        c = {"indent"},
        zig = {"zigfmt"},
    },
    format_on_save = {
        timeout_ms = 500,
    }
    formatters = {
        indent = {
            append_args = {"-linux"},
        },
    },
})



-- Treesitter setup
-- Try to update all parsers after a plugin update
vim.api.nvim_create_autocmd('PackChanged', {
  pattern = 'nvim-treesitter',
  desc = 'Update treesitter parsers',
  command = 'TSUpdate'
})

-- NOTE: treesitter features **must** be enabled manually
-- https://github.com/nvim-treesitter/nvim-treesitter#supported-features
vim.api.nvim_create_autocmd('FileType', {
  pattern = {'lua', 'vim', 'help', 'c', 'cpp', 'fish', 'powershell'},
  callback = function()
    -- Enable treesitter based syntax highlight
    pcall(vim.treesitter.start)
  end
})

-- Keymaps
local map = vim.keymap.set

-- File Explorer & Find
map("n", "-", function()
	require("oil").open_float()
end, { desc = "Oil (float)" })
map("n", "<leader>ff", "<cmd>Pick files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Pick grep_live<cr>", { desc = "Grep project" })
map("n", "<leader>fb", "<cmd>Pick buffers<cr>", { desc = "Switch buffer" })
map("n", "<leader>fr", "<cmd>Pick resume<cr>", { desc = "Resume picker" })
map("n", "<leader>fh", "<cmd>Pick help<cr>", { desc = "Help tags" })

-- Compile -> Check -> Edit
map("n", "<leader>cc", ":make ", { desc = "Compile (prompt)" })
map("n", "<leader>cr", "<cmd>silent make! | redraw!<cr>", { desc = "Recompile" })
map("n", "<leader>co", "<cmd>copen<cr>", { desc = "Open quickfix" })
map("n", "<leader>cq", "<cmd>cclose<cr>", { desc = "Close quickfix" })
map("n", "]e", "<cmd>cnext<cr>", { desc = "Next error" })
map("n", "[e", "<cmd>cprev<cr>", { desc = "Previous error" })

-- Buffers & Utilities
map("n", "<leader>bb", "<cmd>Pick buffers<cr>", { desc = "Switch buffer" })
map('n', '<leader>bc', '<cmd>lua pcall(MiniBufremove.delete)<cr>', {desc = 'Close buffer'})
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save buffer" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>un", function()
	vim.opt.number = not vim.opt.number:get()
	vim.opt.relativenumber = vim.opt.number:get()
end, { desc = "Toggle line numbers" })

-- Git
map("n", "<leader>gm", "<cmd>Neogit<cr>", { desc = "Neogit" })
