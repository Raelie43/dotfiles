vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end
vim.g.colors_name = "marathon"
vim.o.background = "dark"

local c = {
	bg = "#101214",
	panel = "#14171B",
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
hl("NormalFloat", { fg = c.fg, bg = c.panel })
hl("FloatBorder", { fg = c.border, bg = c.panel })
hl("FloatTitle", { fg = c.bg, bg = c.volt, bold = true })
hl("CursorLine", { bg = c.bg_alt })
hl("CursorLineNr", { fg = c.volt, bg = c.bg_alt, bold = true })
hl("LineNr", { fg = c.muted })
hl("Visual", { fg = c.bg, bg = c.fg })
hl("Search", { fg = c.bg, bg = c.volt, bold = true })
hl("IncSearch", { fg = c.white, bg = c.signal, bold = true })
hl("WinSeparator", { fg = c.border })

-- Reusable Telemetry Badges (Trouble winbar, custom bars, etc.)
hl("MarathonBadgeVolt", { fg = c.bg, bg = c.volt, bold = true })
hl("MarathonBadgeCyan", { fg = c.bg, bg = c.cyan, bold = true })
hl("MarathonBadgeChalk", { fg = c.bg, bg = c.fg, bold = true })
hl("MarathonBarFill", { fg = c.muted, bg = c.bg_alt })
hl("MarathonTermNormal", { fg = c.fg, bg = c.bg })
hl("MarathonTermBorder", { fg = c.cyan, bg = c.bg })

-- Bright High-Contrast Statusline & Tabline
hl("StatusLine", { fg = c.bg, bg = c.fg, bold = true })
hl("StatusLineNC", { fg = c.muted, bg = c.bg_alt })
hl("TabLine", { fg = c.muted, bg = c.bg_alt })
hl("TabLineSel", { fg = c.bg, bg = c.volt, bold = true })
hl("TabLineFill", { bg = c.bg_alt })

-- Popups / Completion
hl("Pmenu", { fg = c.fg, bg = c.panel })
hl("PmenuSel", { fg = c.bg, bg = c.volt, bold = true })
hl("PmenuSbar", { bg = c.bg_alt })
hl("PmenuThumb", { bg = c.cyan })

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

-- mini.statusline
hl("MiniStatuslineModeNormal", { fg = c.bg, bg = c.volt, bold = true })
hl("MiniStatuslineModeInsert", { fg = c.bg, bg = c.cyan, bold = true })
hl("MiniStatuslineModeVisual", { fg = c.bg, bg = c.amber, bold = true })
hl("MiniStatuslineModeReplace", { fg = c.white, bg = c.signal, bold = true })
hl("MiniStatuslineModeCommand", { fg = c.bg, bg = c.fg, bold = true })
hl("MiniStatuslineModeOther", { fg = c.bg, bg = c.fg, bold = true })
hl("MiniStatuslineDevinfo", { fg = c.fg, bg = c.surface, bold = true })
hl("MiniStatuslineFilename", { fg = c.bg, bg = c.fg, bold = true })
hl("MiniStatuslineFileinfo", { fg = c.fg, bg = c.bg_alt })
hl("MiniStatuslineInactive", { fg = c.muted, bg = c.bg_alt })

-- mini.clue
hl("MiniClueBorder", { fg = c.volt, bg = c.panel })
hl("MiniClueTitle", { fg = c.bg, bg = c.volt, bold = true })
hl("MiniClueNextKey", { fg = c.volt, bg = c.panel, bold = true })
hl("MiniClueNextKeyWithPostkeys", { fg = c.cyan, bg = c.panel, bold = true })
hl("MiniClueDescGroup", { fg = c.cyan, bg = c.panel, bold = true })
hl("MiniClueDescSingle", { fg = c.fg, bg = c.panel })
hl("MiniClueSeparator", { fg = c.border, bg = c.panel })

-- mini.notify
hl("MiniNotifyNormal", { fg = c.fg, bg = c.panel })
hl("MiniNotifyBorder", { fg = c.amber, bg = c.panel })
hl("MiniNotifyTitle", { fg = c.bg, bg = c.amber, bold = true })

-- fzf-lua
hl("FzfLuaNormal", { fg = c.fg, bg = c.panel })
hl("FzfLuaBorder", { fg = c.volt, bg = c.panel })
hl("FzfLuaTitle", { fg = c.bg, bg = c.volt, bold = true })
hl("FzfLuaPreviewNormal", { fg = c.fg, bg = c.bg })
hl("FzfLuaPreviewBorder", { fg = c.cyan, bg = c.bg })
hl("FzfLuaPreviewTitle", { fg = c.bg, bg = c.cyan, bold = true })
hl("FzfLuaHeaderBind", { fg = c.volt, bold = true })
hl("FzfLuaHeaderText", { fg = c.muted })
hl("FzfLuaPathColNr", { fg = c.cyan })
hl("FzfLuaPathLineNr", { fg = c.amber })

-- trouble.nvim
hl("TroubleNormal", { fg = c.fg, bg = c.panel })
hl("TroubleNormalNC", { fg = c.muted, bg = c.panel })
hl("TroubleCount", { fg = c.bg, bg = c.volt, bold = true })
hl("TroubleFilename", { fg = c.fg, bold = true })
hl("TroubleDirectory", { fg = c.muted })
hl("TroublePos", { fg = c.cyan })
hl("TroubleSource", { fg = c.muted })
hl("TroubleCode", { fg = c.amber })
hl("TroubleIndent", { fg = c.border })
hl("TroubleIndentFoldOpen", { fg = c.volt })
hl("TroubleIndentFoldClosed", { fg = c.cyan })

-- oil.nvim
hl("OilDir", { fg = c.cyan, bold = true })
hl("OilLink", { fg = c.amber })
