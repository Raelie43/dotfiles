-- init.lua --- Streamlined Neovim 0.12+ (Code/Compile + Org)

-- ========================================================================== --
-- ==                           CORE OPTIONS                               == --
-- ========================================================================== --

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.o.number = false
vim.o.relativenumber = false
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

-- ========================================================================== --
-- ==                             PLUGINS                                  == --
-- ========================================================================== --

vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
	{ src = "https://github.com/nvim-mini/mini.pick" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" }, -- Required by neogit
	{ src = "https://github.com/NeogitOrg/neogit" },
	{ src = "https://github.com/nvim-orgmode/orgmode" },
})

-- Theme (Marathon dark base)
require("catppuccin").setup({
	flavour = "mocha",
	color_overrides = {
		mocha = {
			base = "#101214",
			mantle = "#0B0D0F",
			crust = "#08090B",
		},
	},
	custom_highlights = function(c)
		return {
			NormalFloat = { bg = c.base },
			FloatBorder = { fg = c.blue, bg = c.base },
			FloatTitle = { fg = c.peach, bg = c.base, bold = true },
			WinSeparator = { fg = "#22262E", bg = "NONE" },
			StatusLine = { fg = "#3A3F4B", bg = "NONE" },
			StatusLineNC = { fg = "#1E222A", bg = "NONE" },
		}
	end,
})
vim.cmd.colorscheme("catppuccin")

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

-- ========================================================================== --
-- ==                  COMPILE -> CHECK -> EDIT -> REPEAT                  == --
-- ========================================================================== --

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

-- ========================================================================== --
-- ==                             KEYMAPS                                  == --
-- ========================================================================== --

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
map("n", "<leader>bc", "<cmd>bdelete<cr>", { desc = "Close buffer" })
map("n", "<leader>bC", "<cmd>bdelete!<cr>", { desc = "Force close buffer" })
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save buffer" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>un", function()
	vim.opt.number = not vim.opt.number:get()
	vim.opt.relativenumber = vim.opt.number:get()
end, { desc = "Toggle line numbers" })

-- Git
map("n", "<leader>gm", "<cmd>Neogit<cr>", { desc = "Neogit" })
