local augroup = function(name)
  return vim.api.nvim_create_augroup("config_" .. name, { clear = true })
end

-- Diagnostic presentation (virtual_text disabled to avoid duplicating CursorHold float)
vim.diagnostic.config({
  virtual_text = false,
  underline = true,
  severity_sort = true,
  update_in_insert = false,
  float = {
    border = "rounded",
    source = true,
    focusable = false,
  },
})

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup("highlight_yank"),
  callback = function()
    vim.hl.hl_op({ timeout = 150 })
  end,
})

-- Restore cursor position when reopening files
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup("restore_cursor"),
  callback = function(ev)
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(ev.buf)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- CursorHold diagnostic float for LSP-attached buffers
vim.api.nvim_create_autocmd("LspAttach", {
  group = augroup("cursorhold_diag"),
  callback = function(ev)
    vim.api.nvim_create_autocmd("CursorHold", {
      group = augroup("cursorhold_diag_" .. ev.buf),
      buffer = ev.buf,
      callback = function()
        if vim.fn.mode() ~= "n" then
          return
        end
        vim.diagnostic.open_float(nil, {
          focus = false,
          scope = "cursor",
          border = "rounded",
          source = true,
          close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
        })
      end,
    })
  end,
})

-- Start native Treesitter highlighting when a parser exists
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("treesitter_start"),
  callback = function(ev)
    pcall(vim.treesitter.start, ev.buf)
  end,
})

-- 2-space indent for config/markup languages
vim.api.nvim_create_autocmd("FileType", {
  group = augroup("two_space_indent"),
  pattern = { "lua", "json", "jsonc", "yaml", "toml", "markdown", "html", "css", "javascript", "typescript" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})

-- Equalize splits on terminal/GUI resize
vim.api.nvim_create_autocmd("VimResized", {
  group = augroup("resize_splits"),
  callback = function()
    local current_tab = vim.fn.tabpagenr()
    vim.cmd("tabdo wincmd =")
    vim.cmd("tabnext " .. current_tab)
  end,
})
