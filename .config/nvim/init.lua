-- ========================================================================== --
-- ==                           EDITOR SETTINGS                            == --
-- ========================================================================== --

vim.loader.enable()

vim.o.number = false
vim.o.cursorline = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.hlsearch = false
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.showmode = false
vim.o.termguicolors = true
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.signcolumn = "no"
vim.o.splitright = true
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.o.laststatus = 3 -- Single global high-contrast status bar
vim.o.cmdheight = 0
vim.o.ruler = false
vim.o.fillchars = "eob: ,vert:│,horiz:─,horizup:┴,horizdown:┬,vertleft:┤,vertright:├,verthoriz:┼"
vim.o.winborder = "single"
vim.diagnostic.config({
	virtual_text = false,
	signs = false,
	underline = true,
	float = { border = "single" },
})

if vim.fn.has("win32") == 1 then
	vim.o.shell = "pwsh"
end

vim.cmd.colorscheme("marathon")

-- Heavy brutalist tactical frame usable across floats
local marathon_border = { "┏", "━", "┓", "┃", "┛", "━", "┗", "┃" }

-- Space as leader key
vim.g.mapleader = vim.keycode("<Space>")

-- Split right when browsing man pages with K
vim.cmd("autocmd FileType man wincmd L")

-- ========================================================================== --
-- ==                               PLUGINS                                == --
-- ========================================================================== --

vim.pack.add({
	"https://github.com/folke/zen-mode.nvim",
	"https://github.com/folke/trouble.nvim",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/nvim-orgmode/orgmode",
	"https://github.com/stevearc/conform.nvim",
	"https://github.com/ibhagwan/fzf-lua",
	"https://github.com/akinsho/toggleterm.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	{ src = "https://github.com/nvim-mini/mini.nvim", version = "main" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

-- ========================================================================== --
-- ==                         WRITING CONFIGURATION                        == --
-- ========================================================================== --

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "markdown", "text" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
		vim.opt_local.breakindent = true
		vim.opt_local.showbreak = "↳ "
		vim.opt_local.spell = true
		vim.opt_local.spelllang = "en_gb"
		vim.opt_local.conceallevel = 2
		vim.opt_local.textwidth = 0
		vim.opt_local.colorcolumn = "0"

		vim.opt_local.formatoptions:remove({ "c", "r", "o" })

		vim.opt_local.makeprg = "vale --output=line --no-wrap %"
		vim.opt_local.errorformat = "%f:%l:%c:%m"

		-- Visual line navigation
		vim.keymap.set("n", "j", "gj", { buffer = true })
		vim.keymap.set("n", "k", "gk", { buffer = true })

		-- Spellchecking
		vim.keymap.set("n", "<leader>ss", "<cmd>setlocal spell!<cr>", { buffer = true, desc = "Toggle spellcheck" })
		vim.keymap.set("n", "zg", "zg", { buffer = true, desc = "Add word to dictionary" })
		vim.keymap.set("n", "zw", "zw", { buffer = true, desc = "Mark word as incorrect" })
		vim.keymap.set("n", "z=", "z=", { buffer = true, desc = "Spelling suggestions" })
	end,
})

-- ========================================================================== --
-- ==                         PLUGIN CONFIGURATION                         == --
-- ========================================================================== --

require("mini.ai").setup()
require("mini.bufremove").setup()
require("mini.completion").setup({ lsp_completion = { source_func = "omnifunc", auto_setup = false } })
require("mini.extra").setup()
require("mini.icons").setup({ style = "ascii" })
require("mini.jump").setup()
require("mini.notify").setup({
	lsp_progress = { enable = false },
	window = {
		config = { border = marathon_border },
	},
})
require("mini.pairs").setup()
require("mini.snippets").setup({})
require("mini.surround").setup()

-- Sharp Marathon Telemetry Statusline
local statusline = require("mini.statusline")
statusline.setup({
	use_icons = false,
	content = {
		active = function()
			local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
			local git = statusline.section_git({ trunc_width = 75 })
			local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
			local filename = statusline.section_filename({ trunc_width = 140 })
			local fileinfo = statusline.section_fileinfo({ trunc_width = 120 })
			local location = "%l:%v // %p%%"

			return statusline.combine_groups({
				{ hl = mode_hl, strings = { string.upper(mode) } },
				{ hl = "MiniStatuslineDevinfo", strings = { git, diagnostics } },
				"%<",
				{ hl = "MiniStatuslineFilename", strings = { filename } },
				"%=",
				{ hl = "MiniStatuslineFileinfo", strings = { string.upper(fileinfo) } },
				{ hl = mode_hl, strings = { location } },
			})
		end,
	},
})

require("oil").setup({
	default_file_explorer = true,
	columns = { "icon" },
	view_options = {
		show_hidden = true,
	},
})
require("orgmode").setup({
	org_agenda_files = "~/orgfiles/**/*",
	org_default_notes_file = "~/orgfiles/refile.org",
})
require("toggleterm").setup({
	highlights = {
		NormalFloat = { link = "MarathonTermNormal" },
		FloatBorder = { link = "MarathonTermBorder" },
	},
	float_opts = {
		border = marathon_border,
		title_pos = "left",
	},
})
require("trouble").setup({
	focus = true,
	icons = {
		indent = {
			top = "│ ",
			middle = "├╴",
			last = "└╴",
			fold_open = "▾ ",
			fold_closed = "▸ ",
			ws = "  ",
		},
		folder_closed = "▸ ",
		folder_open = "▾ ",
	},
	win = {
		type = "split",
		position = "bottom",
		size = 0.25,
		wo = {
			winbar = "%#MarathonBadgeCyan# // DIAGNOSTICS %#MarathonBarFill#%=%#Comment# [CR] JUMP  [q] CLOSE ",
		},
	},
})
require("zen-mode").setup({
	window = {
		backdrop = 1,
		width = 0.65,
	},
	plugins = {
		tmux = { enabled = true },
	},
})

local miniclue = require("mini.clue")
miniclue.setup({
	window = {
		delay = 300,
		config = {
			width = "auto",
			border = marathon_border,
		},
	},
	triggers = {
		-- keep your existing triggers
		{ mode = { "n", "x" }, keys = "<Leader>" },
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },
		{ mode = "i", keys = "<C-x>" },
		{ mode = { "n", "x" }, keys = "g" },
		{ mode = { "n", "x" }, keys = "'" },
		{ mode = { "n", "x" }, keys = "`" },
		{ mode = { "n", "x" }, keys = '"' },
		{ mode = { "i", "c" }, keys = "<C-r>" },
		{ mode = "n", keys = "<C-w>" },
		{ mode = { "n", "x" }, keys = "z" },
	},
	clues = {
		{ mode = "n", keys = "<Leader>b", desc = "// BUFFERS" },
		{ mode = "n", keys = "<Leader>f", desc = "// FIND" },
		{ mode = "n", keys = "<Leader>o", desc = "// ORG" },
		{ mode = "n", keys = "<Leader>u", desc = "// UI" },
		{ mode = "n", keys = "<Leader>t", desc = "// TERMINAL" },
		{ mode = "n", keys = "<Leader>x", desc = "// TROUBLE" },
		miniclue.gen_clues.square_brackets(),
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},
})

-- Treesitter setup
vim.api.nvim_create_autocmd("PackChanged", {
	pattern = "nvim-treesitter",
	desc = "Update treesitter parsers",
	command = "TSUpdate",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "lua", "vim", "help", "c", "rust", "odin" },
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

-- Conform setup
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		c = { "indent" },
	},
	formatters = {
		indent = {
			prepend_args = { "-linux" },
		},
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})

-- LSP setup
vim.api.nvim_create_autocmd("LspAttach", {
	desc = "LSP actions",
	callback = function(event)
		local opts = { buffer = event.buf }
		vim.keymap.set("n", "K", "<cmd>lua vim.lsp.buf.hover()<cr>", opts)
		vim.keymap.set("n", "gd", "<cmd>lua vim.lsp.buf.definition()<cr>", opts)
		vim.keymap.set("n", "grd", "<cmd>lua vim.lsp.buf.declaration()<cr>", opts)
		vim.keymap.set({ "n", "x" }, "gq", "<cmd>lua vim.lsp.buf.format({async = true})<cr>", opts)

		local id = vim.tbl_get(event, "data", "client_id")
		local client = id and vim.lsp.get_client_by_id(id)

		if client and client:supports_method("textDocument/completion") then
			vim.bo[event.buf].omnifunc = "v:lua.MiniCompletion.completefunc_lsp"
		end
	end,
})

vim.lsp.enable("rust_analyzer")
vim.lsp.enable("ols")

-- ========================================================================== --
-- ==                              KEYMAPS                                 == --
-- ========================================================================== --

-- Close buffer and preserve window layout
vim.keymap.set("n", "<leader>bc", "<cmd>lua pcall(MiniBufremove.delete)<cr>", { desc = "Close buffer" })

-- Basic clipboard interaction
vim.keymap.set({ "n", "x" }, "gy", '"+y', { desc = "Copy to clipboard" })
vim.keymap.set({ "n", "x" }, "gp", '"+p', { desc = "Paste clipboard content" })

-- Terminal keybindings
vim.keymap.set("t", "JJ", "<C-\\><C-n>", { desc = "Exit insert mode" })
vim.keymap.set("n", "<leader>tf", "<cmd>ToggleTerm direction=float<cr>", { desc = "Toggle floating terminal" })
vim.keymap.set("n", "<leader>ts", "<cmd>ToggleTerm direction=horizontal<cr>", { desc = "Toggle horizonal terminal" })
vim.keymap.set("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>", { desc = "Toggle vertical terminal" })

-- Zen mode
vim.keymap.set("n", "<leader>uz", function()
	require("zen-mode").toggle({ window = { width = 0.55 } })
end, { desc = "Toggle Zen Mode" })

-- Better diagnostics list
vim.keymap.set("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
vim.keymap.set(
	"n",
	"<leader>xX",
	"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
	{ desc = "Buffer Diagnostics (Trouble)" }
)

-- File explorer
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Fuzzy finding (Marathon High-Contrast Palette)
local FzfLua = require("fzf-lua")
FzfLua.setup({
	winopts = {
		height = 0.80,
		width = 0.85,
		border = marathon_border,
		title_pos = "left",
		backdrop = 75,
		preview = {
			border = marathon_border,
			title = true,
			title_pos = "left",
			scrollbar = false,
			layout = "horizontal",
			horizontal = "right:52%",
		},
	},
	fzf_opts = {
		["--no-scrollbar"] = "",
		["--layout"] = "reverse",
		["--info"] = "inline-right",
		["--prompt"] = "SYS// ",
		["--pointer"] = "▸",
		["--marker"] = "█",
		["--separator"] = "━",
	},
	fzf_colors = {
		["fg"] = { "fg", "FzfLuaNormal" },
		["bg"] = { "bg", "FzfLuaNormal" },
		["gutter"] = { "bg", "FzfLuaNormal" },
		["hl"] = { "fg", "DiagnosticInfo" },
		["fg+"] = { "fg", "PmenuSel" },
		["bg+"] = { "bg", "PmenuSel" },
		["hl+"] = { "fg", "PmenuSel" },
		["info"] = { "fg", "Comment" },
		["prompt"] = { "fg", "DiagnosticHint" },
		["pointer"] = { "fg", "PmenuSel" },
		["marker"] = { "fg", "DiagnosticError" },
		["separator"] = { "fg", "WinSeparator" },
		["border"] = { "fg", "WinSeparator" },
		["header"] = { "fg", "DiagnosticInfo" },
	},
})
vim.keymap.set("n", "<leader>fb", FzfLua.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>fc", FzfLua.colorschemes, { desc = "Color Schemes" })
vim.keymap.set("n", "<leader>fd", FzfLua.diagnostics_document, { desc = "Diagnostics" })
vim.keymap.set("n", "<leader>ff", FzfLua.files, { desc = "Files" })
vim.keymap.set("n", "<leader>fg", FzfLua.live_grep, { desc = "Grep" })
vim.keymap.set("n", "<leader>fl", FzfLua.blines, { desc = "Lines" })
vim.keymap.set("n", "<leader>fr", FzfLua.oldfiles, { desc = "Recent" })
