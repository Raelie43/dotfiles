local snacks = require("snacks")
snacks.setup({
	bigfile = { enabled = true },
	quickfile = { enabled = true },
	input = { enabled = true },
	indent = { enabled = true },
	notifier = { enabled = true },
	picker = { enabled = true },
})

local map = vim.keymap.set
local picker = snacks.picker

-- Find / picker
map("n", "<leader>ff", function()
	picker.files()
end, { desc = "Find files" })
map("n", "<leader>fg", function()
	picker.grep()
end, { desc = "Live grep" })
map("n", "<leader>fb", function()
	picker.buffers()
end, { desc = "Buffers" })
map("n", "<leader>fr", function()
	picker.recent()
end, { desc = "Recent files" })
map("n", "<leader>fh", function()
	picker.help()
end, { desc = "Help tags" })
map("n", "<leader>fk", function()
	picker.keymaps()
end, { desc = "Keymaps" })
map("n", "<leader>fd", function()
	picker.diagnostics()
end, { desc = "Diagnostics" })
map("n", "<leader>ls", function()
	picker.lsp_symbols()
end, { desc = "LSP document symbols" })
map("n", "<leader>lS", function()
	picker.lsp_workspace_symbols()
end, { desc = "LSP workspace symbols" })
map("n", "<leader>gs", function()
	picker.git_status()
end, { desc = "Git status" })
map("n", "<leader>gl", function()
	picker.git_log()
end, { desc = "Git log" })
map("n", "<leader>gb", function()
	picker.git_branches()
end, { desc = "Git branches" })
map("n", "<leader>un", function()
	snacks.notifier.show_history()
end, { desc = "Notification history" })

-- Keymap discovery
local wk = require("which-key")
wk.setup({
	preset = "modern",
	delay = 300,
})

wk.add({
	{ "<leader>f", group = "Find" },
	{ "<leader>g", group = "Git" },
	{ "<leader>h", group = "Hunks" },
	{ "<leader>l", group = "LSP" },
	{ "<leader>c", group = "Code / Format" },
	{ "<leader>w", group = "Wiki" },
	{ "<leader>x", group = "Diagnostics" },
	{ "<leader>u", group = "UI / Notifications" },
	{ "<leader>q", group = "Quit" },
	{ "gs", group = "Surround" },
})

-- Mini.starter dashboard (uses MiniStarter* groups from colors/marathon.lua)
local starter = require("mini.starter")

local function open_wiki()
	local wiki_path = vim.fs.normalize("~/wiki")
	require("oil").open(wiki_path)
end

local function os_label()
	local sys = vim.uv.os_uname().sysname
	if sys == "Windows_NT" then
		return "WIN"
	elseif sys == "Darwin" then
		return "MAC"
	end
	return "LIN"
end

local header = table.concat({
	"███╗   ███╗ █████╗ ██████╗  █████╗ ████████╗██╗  ██╗ ██████╗ ███╗   ██╗",
	"████╗ ████║██╔══██╗██╔══██╗██╔══██╗╚══██╔══╝██║  ██║██╔═══██╗████╗  ██║",
	"██╔████╔██║███████║██████╔╝███████║   ██║   ███████║██║   ██║██╔██╗ ██║",
	"██║╚██╔╝██║██╔══██║██╔══██╗██╔══██║   ██║   ██╔══██║██║   ██║██║╚██╗██║",
	"██║ ╚═╝ ██║██║  ██║██║  ██║██║  ██║   ██║   ██║  ██║╚██████╔╝██║ ╚████║",
	"╚═╝     ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═╝   ╚═╝   ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═══╝",
}, "\n")

starter.setup({
	autoopen = true,
	evaluate_single = true,
	header = header,
	items = {
		{
			name = "Find files",
			action = function()
				picker.files()
			end,
			section = "Actions",
		},
		{
			name = "Live grep",
			action = function()
				picker.grep()
			end,
			section = "Actions",
		},
		{ name = "File explorer (Oil)", action = "Oil", section = "Actions" },
		{
			name = "Neogit status",
			action = function()
				require("neogit").open()
			end,
			section = "Actions",
		},
		{ name = "Wiki", action = open_wiki, section = "Actions" },
		{
			name = "Config files",
			action = function()
				picker.files({ cwd = vim.fn.stdpath("config") })
			end,
			section = "Actions",
		},
		{
			name = "Update plugins",
			action = function()
				vim.pack.update()
			end,
			section = "Actions",
		},
		{ name = "Quit", action = "qa", section = "Actions" },
		starter.sections.recent_files(6, false, true),
	},
	footer = function()
		local v = vim.version()
		local plugin_count = ""
		local ok_pack, packs = pcall(vim.pack.get)
		if ok_pack and type(packs) == "table" then
			plugin_count = string.format(" // %d PLUGINS", #packs)
		end
		return string.format(
			"NVIM %d.%d.%d // %s%s\nType to filter · <CR> open · <C-n>/<C-p> move",
			v.major,
			v.minor,
			v.patch,
			os_label(),
			plugin_count
		)
	end,
	content_hooks = {
		starter.gen_hook.adding_bullet("▸ "),
		starter.gen_hook.indexing("all", { "Actions" }),
		starter.gen_hook.aligning("center", "center"),
	},
})

-- Keep starter buffer free of gutter clutter
vim.api.nvim_create_autocmd("User", {
	group = vim.api.nvim_create_augroup("config_mini_starter", { clear = true }),
	pattern = "MiniStarterOpened",
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		vim.opt_local.signcolumn = "no"
		vim.opt_local.foldcolumn = "0"
		vim.opt_local.cursorline = false
	end,
})

-- Reopen starter anytime under the existing UI (<leader>u) group
map("n", "<leader>uh", function()
	starter.open()
end, { desc = "Open starter screen" })
