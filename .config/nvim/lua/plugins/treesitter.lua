local ok, ts = pcall(require, "nvim-treesitter")
if not ok then
  return
end

-- Install core parsers asynchronously (nvim-treesitter `main` branch API)
if type(ts.install) == "function" then
  ts.install({
    "bash",
    "c",
    "cpp",
    "json",
    "lua",
    "markdown",
    "markdown_inline",
    "odin",
    "powershell",
    "query",
    "toml",
    "vim",
    "vimdoc",
    "yaml",
    "zig",
  })
end
