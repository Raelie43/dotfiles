vim.loader.enable()

-- Space as leader key
vim.g.mapleader = vim.keycode("<Space>")
vim.g.maplocalleader = ","

-- Core options
vim.o.number = true
vim.o.relativenumber = true
vim.o.cmdheight = 0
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
vim.o.splitright = true

-- Disable NetRW (Oil replaces it)
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Split right when browsing man pages with K
vim.cmd("autocmd FileType man wincmd L")

vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/folke/snacks.nvim" },
	{ src = "https://github.com/folke/which-key.nvim" },
	{ src = "https://github.com/folke/flash.nvim" },
	{ src = "https://github.com/folke/todo-comments.nvim" },
	{ src = "https://github.com/stevearc/conform.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" }, -- Required by neogit & todo-comments
	{ src = "https://github.com/NeogitOrg/neogit" },
	{ src = "https://github.com/nvim-orgmode/orgmode" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

-- Theme lives in colors/marathon.lua
vim.cmd.colorscheme("marathon")

-- Mini.nvim (kept for icons, textobjects, editing, statusline, completion)
require("mini.icons").setup({ style = "glyph" })
require("mini.surround").setup({})
require("mini.statusline").setup({})
require("mini.completion").setup({})
require("mini.pairs").setup({})
require("mini.ai").setup({})

-- Snacks.nvim
require("snacks").setup({
	animate = { enabled = true },
	bufdelete = { enabled = true },
	dashboard = {
		enabled = true,
		sections = {
			{ section = "header" },
			{ section = "keys", gap = 1, padding = 1 },
		},
	},
	explorer = { enabled = false }, -- Keeping oil.nvim
	indent = { enabled = true },
	notifier = { enabled = true },
	picker = { enabled = true },
	scope = { enabled = true },
	scroll = { enabled = true },
})

-- Which-Key (replaces mini.clue)
require("which-key").setup({
	preset = "helix",
	delay = 0,
	spec = {
		{ "<leader>b", group = "Buffers" },
		{ "<leader>c", group = "Compile", icon = { icon = "", color = "cyan" } },
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git" },
		{ "<leader>o", group = "Org", icon = { cat = "filetype", name = "org" } },
		{ "<leader>u", group = "Ui" },
	},
})

-- Flash & Todo-Comments
require("flash").setup({})
require("todo-comments").setup({})

-- File Explorer
require("oil").setup({
	default_file_explorer = true,
	keymaps = { ["q"] = "actions.close" },
})

-- Git
require("neogit").setup({
	kind = "floating",
	disable_hint = true,
	graph_style = "unicode",
	floating = { relative = "editor", width = 0.9, height = 0.85, border = "single" },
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
	rust = { makeprg = "cargo build" },
	zig = { makeprg = "zig build" },
	c = { makeprg = "make" },
	cpp = { makeprg = "make" },
	odin = {
		makeprg = "odin build src -out:app -vet -debug",
		errorformat = table.concat({
			"%f(%l:%c) %trror: %m",
			"%f(%l:%c) Syntax %trror: %m",
			"%f(%l:%c) %tarning: %m",
			"%f(%l:%c) %m",
			"%-G%.%#",
		}, ","),
	},
}

vim.api.nvim_create_autocmd("FileType", {
	group = compile_group,
	pattern = vim.tbl_keys(compilers),
	callback = function(args)
		local cfg = compilers[args.match]
		vim.bo[args.buf].makeprg = cfg.makeprg
		if cfg.errorformat then
			vim.bo[args.buf].errorformat = cfg.errorformat
		end
	end,
})

-- Auto-open quickfix window when :make produces errors
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
	group = compile_group,
	pattern = "[^l]*",
	command = "cwindow",
})

-- Formatters setup
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		rust = { "rustfmt" },
		c = { "indent" },
		zig = { "zigfmt" },
		odin = { "odinfmt" },
	},
	format_on_save = {
		timeout_ms = 500,
	},
	formatters = {
		odinfmt = {
			-- Change where to find the command if it isn't in your path.
			command = "odinfmt",
			args = { "-stdin" },
			stdin = true,
		},
		indent = {
			append_args = { "-linux" },
		},
	},
})

-- Treesitter setup
vim.api.nvim_create_autocmd("PackChanged", {
	pattern = "nvim-treesitter",
	desc = "Update treesitter parsers",
	command = "TSUpdate",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "lua", "vim", "help", "c", "cpp", "fish", "powershell", "odin", "haskell", "gleam" },
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

-- Keymaps
local map = vim.keymap.set

-- File Explorer & Find (Snacks Picker)
map("n", "-", function()
	require("oil").open()
end, { desc = "Oil" })
map("n", "<leader>ff", function()
	Snacks.picker.files()
end, { desc = "Find files" })
map("n", "<leader>fg", function()
	Snacks.picker.grep()
end, { desc = "Grep project" })
map("n", "<leader>fm", function()
	Snacks.picker.man()
end, { desc = "Find man page" })
map("n", "<leader>fb", function()
	Snacks.picker.buffers()
end, { desc = "Switch buffer" })
map("n", "<leader>fr", function()
	Snacks.picker.resume()
end, { desc = "Resume picker" })
map("n", "<leader>fh", function()
	Snacks.picker.help()
end, { desc = "Help tags" })
map("n", "<leader>fn", function()
	Snacks.notifier.show_history()
end, { desc = "Notification history" })
map("n", "<leader>ft", function()
	Snacks.picker.todo_comments()
end, { desc = "Todo comments" })

-- Flash navigation
map({ "n", "x", "o" }, "s", function()
	require("flash").jump()
end, { desc = "Flash" })
map({ "n", "x", "o" }, "S", function()
	require("flash").treesitter()
end, { desc = "Flash Treesitter" })
map("o", "r", function()
	require("flash").remote()
end, { desc = "Remote Flash" })
map({ "o", "x" }, "R", function()
	require("flash").treesitter_search()
end, { desc = "Treesitter Search" })
map("c", "<c-s>", function()
	require("flash").toggle()
end, { desc = "Toggle Flash Search" })

-- Todo-Comments navigation
map("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next todo comment" })
map("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Previous todo comment" })

-- Compile -> Check -> Edit
map("n", "<leader>cc", ":make ", { desc = "Compile (prompt)" })
map("n", "<leader>cr", "<cmd>silent make! | redraw!<cr>", { desc = "Recompile" })
map("n", "<leader>co", "<cmd>copen<cr>", { desc = "Open quickfix" })
map("n", "<leader>cq", "<cmd>cclose<cr>", { desc = "Close quickfix" })
map("n", "]e", "<cmd>cnext<cr>", { desc = "Next error" })
map("n", "[e", "<cmd>cprev<cr>", { desc = "Previous error" })

-- Buffers & Utilities
map("n", "<leader>bb", function()
	Snacks.picker.buffers()
end, { desc = "Switch buffer" })
map("n", "<leader>bc", function()
	Snacks.bufdelete()
end, { desc = "Close buffer" })
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save buffer" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>un", function()
	vim.opt.number = not vim.opt.number:get()
	vim.opt.relativenumber = vim.opt.number:get()
end, { desc = "Toggle line numbers" })

-- Git
map("n", "<leader>gm", "<cmd>Neogit<cr>", { desc = "Neogit" })
