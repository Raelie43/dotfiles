vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "darkpaper"

local c = {
	bg = "#181715",
	bg_alt = "#211F1C",
	bg_visual = "#322F2B",
	fg = "#D8D3C8",
	fg_dim = "#9E9990",
	comment = "#6E6A63",
	border = "#2E2C28",
	accent = "#C89B6E",
	sage = "#8A9A86",
	rust = "#B85D55",
}

local hl = function(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- Core Editor UI (Zero clutter)
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_alt })
hl("FloatBorder", { fg = c.border, bg = c.bg_alt })
hl("CursorLine", { bg = c.bg_alt })
hl("CursorLineNr", { fg = c.fg, bold = true })
hl("LineNr", { fg = c.comment })
hl("SignColumn", { bg = c.bg })
hl("VertSplit", { fg = c.border, bg = c.bg })
hl("WinSeparator", { fg = c.border, bg = c.bg })
hl("StatusLine", { fg = c.fg_dim, bg = c.bg }) -- Blends into the paper
hl("StatusLineNC", { fg = c.comment, bg = c.bg })
hl("Visual", { bg = c.bg_visual })
hl("Search", { fg = c.bg, bg = c.accent })
hl("IncSearch", { fg = c.bg, bg = c.fg })
hl("Pmenu", { fg = c.fg, bg = c.bg_alt })
hl("PmenuSel", { fg = c.bg, bg = c.fg })
hl("MatchParen", { fg = c.accent, bold = true, underline = true })

-- Minimalist Syntax (Typographic contrast over color)
hl("Comment", { fg = c.comment, italic = true })
hl("Constant", { fg = c.accent })
hl("String", { fg = c.accent })
hl("Character", { fg = c.accent })
hl("Number", { fg = c.fg_dim })
hl("Boolean", { fg = c.fg, bold = true })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.fg, bold = true })
hl("Statement", { fg = c.fg_dim, bold = true })
hl("Keyword", { fg = c.fg_dim, bold = true })
hl("Operator", { fg = c.fg_dim })
hl("PreProc", { fg = c.fg_dim })
hl("Type", { fg = c.fg, italic = true })
hl("Special", { fg = c.fg_dim })
hl("Delimiter", { fg = c.comment })

-- Treesitter links
hl("@variable", { link = "Identifier" })
hl("@function", { link = "Function" })
hl("@keyword", { link = "Keyword" })
hl("@string", { link = "String" })
hl("@type", { link = "Type" })
hl("@comment", { link = "Comment" })
hl("@punctuation", { link = "Delimiter" })

-- Diagnostics (Subtle underlines instead of loud blocks)
hl("DiagnosticError", { fg = c.rust })
hl("DiagnosticWarn", { fg = c.accent })
hl("DiagnosticInfo", { fg = c.fg_dim })
hl("DiagnosticHint", { fg = c.comment })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.rust })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.accent })
