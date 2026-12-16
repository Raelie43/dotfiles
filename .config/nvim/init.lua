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

-- Netrw (tuned for minimal, Oil-like browsing)
vim.g.netrw_banner = 0
vim.g.netrw_liststyle = 0
vim.g.netrw_browse_split = 0
vim.g.netrw_winsize = 25
vim.g.netrw_altv = 1
vim.g.netrw_keepdir = 0

require("vim._core.ui2").enable({ enable = true, msg = { targets = "msg" } })

-- Native Find, Grep & OS-Aware Include Path setup
local is_win = vim.fn.has("win32") == 1
vim.opt.path:append("**")
vim.opt.wildignore:append({ "*/.git/*", "*/node_modules/*", "*/target/*" })

if is_win then
	-- Pick up MSVC / Windows SDK include dirs if launched from a dev shell
	local win_inc = vim.env.INCLUDE
	if win_inc and win_inc ~= "" then
		for dir in string.gmatch(win_inc, "[^;]+") do
			if vim.fn.isdirectory(dir) == 1 then
				vim.opt.path:append(dir)
			end
		end
	end
else
	for _, dir in ipairs({ "/usr/include", "/usr/local/include" }) do
		if vim.fn.isdirectory(dir) == 1 then
			vim.opt.path:append(dir .. "/**")
		end
	end
end

-- Works on both Linux and Windows (if MinGW/Clang is installed)
local cc = vim.fn.executable("gcc") == 1 and "gcc" or (vim.fn.executable("clang") == 1 and "clang" or nil)
if cc then
	local inc = vim.fn.system({ cc, "-print-file-name=include" }):gsub("%s+$", "")
	if vim.v.shell_error == 0 and vim.fn.isdirectory(inc) == 1 then
		vim.opt.path:append(inc)
	end
end

if vim.fn.executable("rg") == 1 then
	vim.o.grepprg = "rg --vimgrep --smart-case --hidden --glob '!.git'"
	vim.o.grepformat = "%f:%l:%c:%m"
end

-- Split right when browsing man pages with K
vim.cmd("autocmd FileType man wincmd L")

-- Plugins (Minimal)
vim.pack.add({
	{ src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/nvim-orgmode/orgmode" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
    { src = "https://github.com/simifalaye/minibuffer.nvim" },
})

-- Theme lives in colors/marathon.lua
vim.cmd.colorscheme("marathon")

local minibuffer = require("minibuffer")

vim.ui.select = require("minibuffer.builtin.ui_select")
vim.ui.input = require("minibuffer.builtin.ui_input")


-- Mini.nvim modules
require("mini.basics").setup({
	options = { basic = false }, -- Keep your explicit options above
	mappings = { basic = true, windows = true },
})
require("mini.surround").setup({})
require("mini.pairs").setup({})
require("mini.ai").setup({})
require("mini.jump").setup({})
require("mini.bufremove").setup({})

local miniclue = require("mini.clue")
miniclue.setup({
	triggers = {
		{ mode = "n", keys = "<Leader>" },
		{ mode = "x", keys = "<Leader>" },
		{ mode = "n", keys = "<LocalLeader>" },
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

-- Treesitter setup
vim.api.nvim_create_autocmd("PackChanged", {
	pattern = "nvim-treesitter",
	desc = "Update treesitter parsers",
	command = "TSUpdate",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "lua", "vim", "help", "c", "cpp" },
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

-- Keymaps
local map = vim.keymap.set

-- Native File Explorer, Find, Grep & Format
map("n", "-", "<cmd>Explore<cr>", { desc = "Netrw Explorer" })
map("n", "<leader>f", require("minibuffer.builtin.files"), { desc = "Find file" })
map("n", "<leader>/", require("minibuffer.builtin.live-grep"), { desc = "Grep project" })
-- map("n", "<leader>f", ":find ", { desc = "Find file" })
-- map("n", "<leader>/", ":silent grep! ", { desc = "Grep project" })
map("n", "<leader>m", require("minibuffer.builtin.manpages"), { desc = "Find manpages" })
map("n", "<leader>cf", function()
	local view = vim.fn.winsaveview()
	if vim.bo.formatprg ~= "" then
		vim.cmd("silent normal! gggqG")
	else
		vim.cmd("silent normal! gg=G")
	end
	vim.fn.winrestview(view)
end, { desc = "Format buffer" })



-- Native Git wrappers
map("n", "<leader>gs", "<cmd>!git status -s<cr>", { desc = "Git status" })
map("n", "<leader>gd", "<cmd>!git diff<cr>", { desc = "Git diff" })
map("n", "<leader>gl", "<cmd>!git log -n 10 --oneline<cr>", { desc = "Git log" })

-- Compile -> Check -> Edit
map("n", "<leader>cc", ":make ", { desc = "Compile (prompt)" })
map("n", "<leader>cr", "<cmd>silent make! | redraw!<cr>", { desc = "Recompile" })
map("n", "<leader>co", "<cmd>copen<cr>", { desc = "Open quickfix" })
map("n", "<leader>cq", "<cmd>cclose<cr>", { desc = "Close quickfix" })
map("n", "]e", "<cmd>cnext<cr>", { desc = "Next quickfix item" })
map("n", "[e", "<cmd>cprev<cr>", { desc = "Previous quickfix item" })

-- Buffers & Utilities
-- map("n", "<leader>bb", ":ls<cr>:b ", { desc = "Switch buffer" })
map("n", "<leader>bb", require("minibuffer.builtin.buffers"), { desc = "Switch buffer" })
map("n", "<leader>bc", function()
	require("mini.bufremove").delete()
end, { desc = "Close buffer" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>un", function()
	vim.opt.number = not vim.opt.number:get()
	vim.opt.relativenumber = vim.opt.number:get()
end, { desc = "Toggle line numbers" })
