if not vim.g.neovide then
  return
end

-- Font & typography (swap to your installed Nerd Font if needed)
vim.o.guifont = "Terminess Nerd Font:h18"
vim.opt.linespace = 1

-- Smooth frame pacing & animations
vim.g.neovide_refresh_rate = 144
vim.g.neovide_refresh_rate_idle = 5
vim.g.neovide_cursor_animation_length = 0.06
vim.g.neovide_cursor_trail_size = 0.3
vim.g.neovide_scroll_animation_length = 0.15
vim.g.neovide_hide_mouse_when_typing = true
vim.g.neovide_padding_top = 4
vim.g.neovide_padding_bottom = 4
vim.g.neovide_padding_left = 6
vim.g.neovide_padding_right = 6

-- Scale controls
local function change_scale(delta)
  vim.g.neovide_scale_factor = math.max(0.5, (vim.g.neovide_scale_factor or 1.0) + delta)
end

vim.keymap.set({ "n", "v" }, "<C-=>", function() change_scale(0.1) end, { desc = "Neovide: Zoom in" })
vim.keymap.set({ "n", "v" }, "<C-->", function() change_scale(-0.1) end, { desc = "Neovide: Zoom out" })
vim.keymap.set({ "n", "v" }, "<C-0>", function() vim.g.neovide_scale_factor = 1.0 end, { desc = "Neovide: Reset zoom" })

-- Standard clipboard paste inside Neovide input contexts
vim.keymap.set({ "i", "c", "t" }, "<C-S-v>", function()
  if vim.fn.mode() == "c" then
    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<C-r>+", true, false, true), "n", false)
  else
    vim.api.nvim_paste(vim.fn.getreg("+"), true, -1)
  end
end, { desc = "Neovide: Paste from system clipboard" })

if vim.uv.os_uname().sysname == "Darwin" then
  vim.keymap.set({ "i", "c", "t" }, "<D-v>", "<C-S-v>", { remap = true, desc = "Neovide: Paste (macOS)" })
end
