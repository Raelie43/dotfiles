-- lualine.nvim is explicitly installed in lua/plugins/init.lua so tabnv can hook into it.
-- Pass options matching tabnv's README / :help tabnv if you want to tweak defaults.
local ok, tabnv = pcall(require, "tabnv")
if ok and type(tabnv.setup) == "function" then
  tabnv.setup({})
else
  vim.notify("tabnv.nvim could not be loaded; verify repo/module name.", vim.log.levels.WARN)
end
