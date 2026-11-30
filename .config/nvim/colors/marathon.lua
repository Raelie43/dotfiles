vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end
vim.g.colors_name = "marathon"
vim.o.background = "dark"

local c = {
	bg = "#101214",
	bg_alt = "#181B20",
	surface = "#22272E",
	border = "#30363D",
	fg = "#EAECEF",
	muted = "#6E7681",
	volt = "#C8FF00",
	signal = "#FF3B1D",
	cyan = "#00E5FF",
	amber = "#FFD600",
	white = "#FFFFFF",
}

local hl = function(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- Core UI
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_alt })
hl("FloatBorder", { fg = c.volt, bg = c.bg_alt })
hl("CursorLine", { bg = c.bg_alt })
hl("CursorLineNr", { fg = c.volt, bg = c.bg_alt, bold = true })
hl("LineNr", { fg = c.muted })
hl("Visual", { fg = c.bg, bg = c.fg })
hl("Search", { fg = c.bg, bg = c.volt, bold = true })
hl("IncSearch", { fg = c.white, bg = c.signal, bold = true })
hl("WinSeparator", { fg = c.border })

-- Bright High-Contrast Statusline & Tabline
hl("StatusLine", { fg = c.bg, bg = c.fg, bold = true })
hl("StatusLineNC", { fg = c.muted, bg = c.bg_alt })
hl("TabLine", { fg = c.muted, bg = c.bg_alt })
hl("TabLineSel", { fg = c.bg, bg = c.volt, bold = true })
hl("TabLineFill", { bg = c.bg_alt })

-- Popups / Completion
hl("Pmenu", { fg = c.fg, bg = c.bg_alt })
hl("PmenuSel", { fg = c.bg, bg = c.volt, bold = true })

-- Syntax (Restrained, high-legibility)
hl("Comment", { fg = c.muted, italic = true })
hl("Constant", { fg = c.amber })
hl("String", { fg = c.volt })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.white, bold = true })
hl("Statement", { fg = c.cyan, bold = true })
hl("Keyword", { fg = c.cyan, bold = true })
hl("Type", { fg = c.fg, underline = true })
hl("Special", { fg = c.signal })
hl("Error", { fg = c.white, bg = c.signal, bold = true })

-- Diagnostics
hl("DiagnosticError", { fg = c.signal })
hl("DiagnosticWarn", { fg = c.amber })
hl("DiagnosticInfo", { fg = c.cyan })
hl("DiagnosticHint", { fg = c.volt })
