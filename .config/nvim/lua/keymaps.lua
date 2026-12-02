local map = vim.keymap.set

--- Opens a centered floating window with shared HUD styling.
local function open_float(buf, opts)
	opts = opts or {}
	local width = opts.width or math.floor(vim.o.columns * (opts.w_ratio or 0.75))
	local height = opts.height or math.floor(vim.o.lines * (opts.h_ratio or 0.80))
	return vim.api.nvim_open_win(buf, opts.enter ~= false, {
		relative = "editor",
		width = width,
		height = height,
		row = math.floor((vim.o.lines - height) / 2),
		col = math.floor((vim.o.columns - width) / 2),
		style = opts.style,
		border = "single",
		title = opts.title,
		title_pos = opts.title and "center" or nil,
	})
end

--- Opens a documentation command (:help / :Man) inside a centered float.
local function open_doc_float(cmd, title, opt_name, opt_val)
	vim.schedule(function()
		local buf = vim.api.nvim_create_buf(false, true)
		vim.bo[buf].bufhidden = "wipe"
		vim.bo[buf][opt_name] = opt_val
		open_float(buf, { title = " " .. title .. " " })
		vim.cmd("silent! " .. cmd)
		map("n", "q", "<cmd>close<cr>", { buffer = 0, silent = true })
	end)
end

-- Core Navigation & Tools
map("n", "-", function()
	require("oil").open_float()
end, { desc = "Oil (float)" })
map("n", "<leader><space>", "<cmd>Pick files<cr>", { desc = "Find files (float)" })
map("n", "<leader>/", "<cmd>Pick grep_live<cr>", { desc = "Grep project (float)" })
map("n", "<leader>b", "<cmd>Pick buffers<cr>", { desc = "Switch buffer (float)" })
map("n", "<leader>r", "<cmd>Pick resume<cr>", { desc = "Resume last picker" })
map("n", "<leader>g", "<cmd>Neogit<cr>", { desc = "Neogit (float)" })

-- Buffer & File Utilities
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save buffer" })
map("n", "<leader>x", "<cmd>bdelete<cr>", { desc = "Close buffer" })
map("n", "<leader>X", "<cmd>bdelete!<cr>", { desc = "Force close buffer" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })
map("n", "<leader>un", function()
	vim.opt.number = not vim.opt.number:get()
	vim.opt.relativenumber = vim.opt.number:get()
end, { desc = "Toggle line numbers" })

-- Formatting & Diagnostics
map("n", "<leader>f", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })

map("n", "<leader>d", function()
	local line = vim.api.nvim_win_get_cursor(0)[1] - 1
	if #vim.diagnostic.get(0, { lnum = line }) == 0 then
		vim.api.nvim_echo({ { " No diagnostics on this line ", "Comment" } }, false, {})
		return
	end
	vim.diagnostic.open_float()
end, { desc = "Line diagnostic (float)" })

map("n", "<leader>D", vim.diagnostic.setqflist, { desc = "Workspace diagnostics" })

-- Floating Top-Right HUD Status Pill
map("n", "<leader>i", function()
	local file = vim.fn.expand("%:~:.")
	local pos = vim.api.nvim_win_get_cursor(0)
	local text = string.format(
		" %s  │  %d:%d  │  %d diag ",
		file ~= "" and file or "[No Name]",
		pos[1],
		pos[2],
		#vim.diagnostic.get(0)
	)

	local buf = vim.api.nvim_create_buf(false, true)
	vim.bo[buf].bufhidden = "wipe"
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, { text })

	local win = vim.api.nvim_open_win(buf, false, {
		relative = "editor",
		anchor = "NE",
		row = 1,
		col = vim.o.columns - 2,
		width = vim.fn.strdisplaywidth(text),
		height = 1,
		style = "minimal",
		border = "single",
		focusable = false,
	})

	vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "InsertEnter", "BufLeave" }, {
		once = true,
		callback = function()
			if vim.api.nvim_win_is_valid(win) then
				vim.api.nvim_win_close(win, true)
			end
		end,
	})
end, { desc = "Peek HUD status pill" })

-- Persistent Floating Terminal
local term_state = { buf = -1, win = -1 }
local function toggle_float_term()
	if vim.api.nvim_win_is_valid(term_state.win) then
		vim.api.nvim_win_hide(term_state.win)
		return
	end
	if not vim.api.nvim_buf_is_valid(term_state.buf) then
		term_state.buf = vim.api.nvim_create_buf(false, true)
	end
	term_state.win = open_float(term_state.buf, { w_ratio = 0.80, h_ratio = 0.75, style = "minimal" })
	if vim.bo[term_state.buf].buftype ~= "terminal" then
		vim.cmd.terminal()
	end
	vim.cmd.startinsert()
end

map({ "n", "t" }, "<leader>t", toggle_float_term, { desc = "Toggle floating terminal" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Floating Help & Man Page Pickers
map("n", "<leader>h", function()
	require("mini.pick").builtin.help(nil, {
		source = {
			choose = function(item)
				local tag = type(item) == "table" and item.text or item
				if tag then
					open_doc_float("help " .. tag, "help: " .. tag, "buftype", "help")
				end
			end,
		},
	})
end, { desc = "Help tags (float)" })

map("n", "<leader>m", function()
	local items = vim.fn.systemlist("man -k .")
	if vim.v.shell_error ~= 0 or #items == 0 then
		vim.api.nvim_echo({ { " No man pages found ", "Comment" } }, false, {})
		return
	end
	require("mini.pick").start({
		source = {
			name = "Man Pages",
			items = items,
			choose = function(item)
				local name, sec = item:match("^(%S+)%s*%(([^%)]+)%)")
				local target = sec and (name .. "(" .. sec .. ")") or item:match("^(%S+)")
				if target then
					open_doc_float("Man " .. target, target, "filetype", "man")
				end
			end,
		},
	})
end, { desc = "Man pages (float)" })

-- On-Demand Floating Keymap Cheat-Sheet
map("n", "<leader>?", function()
	local leader = vim.g.mapleader or " "
	local entries, max_key = {}, 0

	for _, m in ipairs(vim.api.nvim_get_keymap("n")) do
		local is_leader = m.lhs:sub(1, #leader) == leader
		if m.desc and (is_leader or m.lhs == "-") then
			local key = is_leader and ("SPC " .. m.lhs:sub(#leader + 1)) or m.lhs
			max_key = math.max(max_key, #key)
			table.insert(entries, { key = key, desc = m.desc })
		end
	end
	if #entries == 0 then
		return
	end

	table.sort(entries, function(a, b)
		return a.key < b.key
	end)

	local lines, width = {}, 0
	for _, e in ipairs(entries) do
		local line = string.format(" %-" .. max_key .. "s  │  %s ", e.key, e.desc)
		width = math.max(width, vim.fn.strdisplaywidth(line))
		table.insert(lines, line)
	end

	local buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
	vim.bo[buf].modifiable = false
	vim.bo[buf].bufhidden = "wipe"

	local win = open_float(buf, {
		width = math.min(width, math.floor(vim.o.columns * 0.85)),
		height = math.min(#lines, math.floor(vim.o.lines * 0.75)),
		style = "minimal",
		title = " Keymaps ",
	})

	local close = function()
		if vim.api.nvim_win_is_valid(win) then
			vim.api.nvim_win_close(win, true)
		end
	end
	map("n", "q", close, { buffer = buf, silent = true })
	map("n", "<Esc>", close, { buffer = buf, silent = true })
end, { desc = "Keymap cheat-sheet (float)" })
