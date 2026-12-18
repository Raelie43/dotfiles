vim.loader.enable()

-- Space as leader key
vim.g.mapleader = vim.keycode("<Space>")
vim.g.maplocalleader = ","

-- Core options
vim.o.number = true
vim.o.relativenumber = true
vim.o.cmdheight = 0
vim.o.signcolumn = "auto"
vim.o.ruler = false
vim.opt.fillchars = { eob = " ", vert = "│" }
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

-- Netrw (tuned for minimal, Oil-like browsing)
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 0
vim.g.netrw_browse_split = 0
vim.g.netrw_winsize = 25
vim.g.netrw_altv = 1
vim.g.netrw_keepdir = 0

require("vim._core.ui2").enable({ enable = true, msg = { targets = "msg" } })

-- Native Find & Grep
vim.opt.path:append("**")
vim.opt.wildignore:append({ "*/.git/*", "*/node_modules/*", "*/target/*" })

if vim.fn.executable("rg") == 1 then
	vim.o.grepprg = "rg --vimgrep --smart-case --hidden --glob=!.git"
	vim.o.grepformat = "%f:%l:%c:%m"
end

-- Autocommands (defined before vim.pack.add so PackChanged catches initial installs)
local user_group = vim.api.nvim_create_augroup("UserConfig", { clear = true })

vim.api.nvim_create_autocmd("PackChanged", {
	group = user_group,
	desc = "Update treesitter parsers",
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

-- Split right when browsing man pages with K
vim.api.nvim_create_autocmd("FileType", {
	group = user_group,
	pattern = "man",
	command = "wincmd L",
})

vim.api.nvim_create_autocmd("FileType", {
	group = user_group,
	pattern = { "lua", "vim", "help", "c", "cpp" },
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

-- Plugins (Minimal)
vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/nvim-orgmode/orgmode" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})

-- Theme lives in colors/marathon.lua
vim.cmd.colorscheme("marathon")

-- Mini.nvim modules
require("mini.basics").setup({
	options = { basic = false }, -- Keep your explicit options above
	mappings = { basic = true, windows = true },
})
require("mini.surround").setup({})
require("mini.cmdline").setup({})
local starter = require("mini.starter")
starter.setup({
	evaluate_single = true,
	header = table.concat({
		"█▄ ▄█ ▄▀▄ █▀▄ ▄▀▄ ▀█▀ █▄█ ▄▀▄ █▄ █",
		"█ ▀ █ █▀█ █▀▄ █▀█  █  █ █ █▄█ █ ▀█",
		"// UESC TERMINAL  ::  NEOVIM",
	}, "\n"),
	footer = "",
	items = {
		{ name = "Find file", action = "Pick files", section = "Actions" },
		{ name = "Grep project", action = "Pick grep_live", section = "Actions" },
		{ name = "Org agenda", action = "lua require('orgmode').action('agenda.prompt')", section = "Actions" },
		{ name = "Explore", action = "Explore", section = "Actions" },
		{ name = "Quit", action = "qall", section = "Actions" },
		starter.sections.recent_files(5, true),
	},
	content_hooks = {
		starter.gen_hook.adding_bullet("▸ "),
		starter.gen_hook.aligning("center", "center"),
	},
})
local statusline = require("mini.statusline")

local function section_quickfix()
	local qf = vim.fn.getqflist({ size = 0, idx = 0 })
	if qf.size == 0 then
		return ""
	end
	return string.format("QF %d/%d", qf.idx, qf.size)
end

local function section_macro()
	local reg = vim.fn.reg_recording()
	if reg == "" then
		return ""
	end
	return "REC @" .. reg
end

-- Force immediate statusline refresh when starting/stopping a macro
vim.api.nvim_create_autocmd({ "RecordingEnter", "RecordingLeave" }, {
	group = user_group,
	callback = function()
		vim.schedule(function()
			vim.cmd.redrawstatus()
		end)
	end,
})

statusline.setup({
	use_icons = false,
	content = {
		active = function()
			local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
			local git = statusline.section_git({ trunc_width = 40, icon = "GIT" })
            local diff = statusline.section_diff({ trunc_width = 75, icon = "" })
			local filename = statusline.section_filename({ trunc_width = 140 })
			local macro = section_macro()
			local qf = section_quickfix()

			return statusline.combine_groups({
				{ hl = mode_hl, strings = { mode:upper() } },
				{ hl = "MiniStatuslineModeCommand", strings = { macro } },
				{ hl = "MiniStatuslineDevinfo", strings = { git, diff } },
				"%<",
				{ hl = "MiniStatuslineFilename", strings = { filename } },
				"%=",
				{ hl = "MiniStatuslineModeReplace", strings = { qf } },
				{ hl = "MiniStatuslineFileinfo", strings = { "%l:%c" } },
			})
		end,
		inactive = function()
			local filename = statusline.section_filename({ trunc_width = 140 })
			return statusline.combine_groups({
				{ hl = "MiniStatuslineInactive", strings = { filename } },
			})
		end,
	},
})
require("mini.git").setup({})
require("mini.diff").setup({
	view = {
		style = "sign",
		signs = { add = "▎", change = "▎", delete = "▁" },
	},
})
require("mini.pairs").setup({})
require("mini.comment").setup({})
require("mini.ai").setup({})
require("mini.align").setup({})
require("mini.jump").setup({})
require("mini.bufremove").setup({})

local pick = require("mini.pick")

local function win_config()
	local height = math.floor(0.618 * vim.o.lines)
	local width = math.floor(0.618 * vim.o.columns)
	return {
		anchor = "NW",
		height = height,
		width = width,
		row = math.floor(0.5 * (vim.o.lines - height)),
		col = math.floor(0.5 * (vim.o.columns - width)),
		border = "single",
	}
end

pick.setup({
	window = { config = win_config },
})
vim.ui.select = pick.ui_select

pick.registry.files = function()
	return pick.builtin.cli({ command = { "rg", "--files", "--hidden", "--glob=!.git" } }, {
		source = {
			name = "Files (rg)",
			choose = pick.default_choose,
			preview = pick.default_preview,
		},
	})
end
vim.ui.select = pick.ui_select

local miniclue = require("mini.clue")
miniclue.setup({
	triggers = {
		{ mode = "n", keys = "<Leader>" },
		{ mode = "x", keys = "<Leader>" },
		{ mode = "n", keys = "<LocalLeader>" },
		{ mode = "i", keys = "<C-x>" },
		{ mode = "n", keys = "g" },
		{ mode = "x", keys = "g" },
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },
		{ mode = "n", keys = "<C-w>" },
	},
	clues = {
		{ mode = "n", keys = "<Leader>b", desc = "+Buffers" },
		{ mode = "n", keys = "<Leader>c", desc = "+Compile" },
		{ mode = "n", keys = "<Leader>g", desc = "+Git" },
		{ mode = "n", keys = "<Leader>o", desc = "+Org" },
		{ mode = "n", keys = "<Leader>u", desc = "+UI" },
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.windows(),
	},
	window = { delay = 0 },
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

-- OS-Safe Native Formatting (falls back to built-in = indent when binary is missing)
local fmt_group = vim.api.nvim_create_augroup("NativeFormat", { clear = true })
local formatters = {
	c = { bin = "indent", cmd = "indent -linux" },
	lua = { bin = "stylua", cmd = "stylua -" },
}

vim.api.nvim_create_autocmd("FileType", {
	group = fmt_group,
	pattern = vim.tbl_keys(formatters),
	callback = function(args)
		local fmt = formatters[args.match]
		if vim.fn.executable(fmt.bin) == 1 then
			vim.bo[args.buf].formatprg = fmt.cmd
		end
	end,
})

-- Keymaps
local map = vim.keymap.set

-- Native File Explorer, Pickers & Format
map("n", "-", "<cmd>Explore<cr>", { desc = "Netrw Explorer" })
map("n", "<leader>f", "<cmd>Pick files<cr>", { desc = "Find file" })
map("n", "<leader>/", "<cmd>Pick grep_live<cr>", { desc = "Grep project" })
map("n", "<leader>cf", function()
	local view = vim.fn.winsaveview()
	if vim.bo.formatprg ~= "" then
		vim.cmd("normal! gggqG")
	else
		vim.cmd("silent normal! gg=G")
	end
	vim.fn.winrestview(view)
end, { desc = "Format buffer" })

-- Mini.git
map("n", "<leader>gs", "<cmd>Git status -s<cr>", { desc = "Git status" })
map("n", "<leader>gd", "<cmd>Git diff<cr>", { desc = "Git diff" })
map("n", "<leader>gl", "<cmd>Git log -n 15 --oneline<cr>", { desc = "Git log" })
map("n", "<leader>ga", "<cmd>Git add %<cr>", { desc = "Git stage file" })
map("n", "<leader>gc", "<cmd>Git commit<cr>", { desc = "Git commit" })
map({ "n", "x" }, "<leader>gk", "<cmd>lua MiniGit.show_at_cursor()<cr>", { desc = "Git show at cursor" })
-- Toggle inline diff overlay (built-in: gh/gH to apply/reset hunks, [h/]h to jump)
map("n", "<leader>go", function()
	require("mini.diff").toggle_overlay(0)
end, { desc = "Git diff overlay" })

-- Compile -> Check -> Edit
map("n", "<leader>cc", ":make ", { desc = "Compile (prompt)" })
map("n", "<leader>cr", "<cmd>silent make! | redraw!<cr>", { desc = "Recompile" })
map("n", "<leader>co", "<cmd>copen<cr>", { desc = "Open quickfix" })
map("n", "<leader>cq", "<cmd>cclose<cr>", { desc = "Close quickfix" })

-- Buffers & Utilities
map("n", "<leader>bb", "<cmd>Pick buffers<cr>", { desc = "Switch buffer" })
map("n", "<leader>bc", function()
	require("mini.bufremove").delete()
end, { desc = "Close buffer" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>un", function()
	vim.wo.number = not vim.wo.number
	vim.wo.relativenumber = vim.wo.number
end, { desc = "Toggle line numbers" })
