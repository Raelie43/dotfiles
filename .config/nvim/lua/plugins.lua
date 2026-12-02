-- Packages (vim.pack — Neovim 0.12+)
vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
	{ src = "https://github.com/nvim-mini/mini.pick" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" }, -- Required by neogit
	{ src = "https://github.com/NeogitOrg/neogit" },
	{ src = "https://github.com/nvim-orgmode/orgmode" },
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("^1") },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/stevearc/conform.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
})

-- Theme & HUD Highlights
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

-- Completion
require("blink.cmp").setup({
	keymap = { preset = "default" },
	appearance = { nerd_font_variant = "mono" },
	completion = {
		menu = { auto_show = false, border = "single" },
		documentation = { auto_show = false, window = { border = "single" } },
	},
	sources = { default = { "lsp", "path", "snippets", "buffer" } },
	fuzzy = { implementation = "prefer_rust_with_warning" },
})

-- Filesystem & Git
require("oil").setup({
	default_file_explorer = true,
	columns = {},
	view_options = { show_hidden = true },
	float = { padding = 4, max_width = 80, max_height = 24, border = "single" },
	keymaps = { ["q"] = "actions.close" },
})

require("neogit").setup({
	kind = "floating",
	disable_hint = true,
	graph_style = "unicode",
	floating = { relative = "editor", width = 0.8, height = 0.75, border = "single" },
})

-- Formatting & Orgmode
require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		c = { "clang-format" },
		rust = { "rustfmt" },
		zig = { "zigfmt" },
		python = { "ruff_format" },
	},
	format_on_save = { timeout_ms = 500, lsp_format = "fallback" },
})

require("orgmode").setup({
	org_agenda_files = "~/org/**/*",
	org_default_notes_file = "~/org/refile.org",
	win_split_mode = "float",
	org_capture_templates = {
		n = { description = "Quick Note", template = "* %?\n  %u", target = "~/org/refile.org" },
		t = { description = "Task", template = "* TODO %?\n  %u", target = "~/org/refile.org" },
	},
})

-- Native LSP & Silent Diagnostics
vim.diagnostic.config({
	virtual_text = false,
	signs = false,
	underline = false,
	update_in_insert = false,
	float = { border = "single", source = "if_many" },
})

vim.lsp.enable({ "lua_ls", "clangd", "rust_analyzer", "zls" })
