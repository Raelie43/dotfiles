-- Auto-close hidden, unmodified buffers after 30 minutes of inactivity
local inactive_timeout = 30 * 60

vim.api.nvim_create_autocmd({ "BufEnter", "BufLeave" }, {
	group = vim.api.nvim_create_augroup("AutoCloseInactiveBuffers", { clear = true }),
	callback = function(args)
		if vim.api.nvim_buf_is_valid(args.buf) then
			vim.b[args.buf].last_used = os.time()
		end
		if args.event ~= "BufEnter" then
			return
		end

		local now = os.time()
		for _, buf in ipairs(vim.api.nvim_list_bufs()) do
			if
				buf ~= args.buf
				and vim.api.nvim_buf_is_valid(buf)
				and vim.bo[buf].buflisted
				and vim.bo[buf].buftype == ""
				and not vim.bo[buf].modified
				and vim.fn.bufwinid(buf) == -1
			then
				local last = vim.b[buf].last_used
				if not last then
					vim.b[buf].last_used = now
				elseif (now - last) > inactive_timeout then
					pcall(vim.api.nvim_buf_delete, buf, { force = false })
				end
			end
		end
	end,
})

-- On-demand LSP keymaps (active only when an LSP client attaches)
vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("LspKeymaps", { clear = true }),
	callback = function(args)
		local map = function(lhs, rhs, desc)
			vim.keymap.set("n", lhs, rhs, { buffer = args.buf, silent = true, desc = desc })
		end

		map("gd", vim.lsp.buf.definition, "LSP: Go to definition")
		map("K", function()
			vim.lsp.buf.hover({ border = "single" })
		end, "LSP: Hover docs (float)")
		map("gr", vim.lsp.buf.references, "LSP: References")
		map("<leader>rn", vim.lsp.buf.rename, "LSP: Rename symbol")
		map("<leader>ca", vim.lsp.buf.code_action, "LSP: Code action")
	end,
})
