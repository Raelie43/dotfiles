vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end
vim.g.colors_name = "marathon"
vim.o.background = "dark"

local c = {
	-- Surfaces
	bg = "#101214",
	panel = "#14171B",
	bg_alt = "#181C22",
	surface = "#22272E",
	border = "#30363D",
	sel_bg = "#25303C", -- Tinted selection preserves syntax legibility

	-- Neutrals (Softened to prevent halation; muted meets WCAG AA 4.5:1+)
	fg = "#E4E8EE",
	fg_bright = "#F2F5F8",
	fg_dim = "#9BA4B0", -- Punctuation, operators, secondary UI
	muted = "#7D8590", -- Comments, line numbers

	-- UI Neons (Full-chroma accents reserved for chrome, badges, search, active states)
	volt = "#C8FF00",
	signal = "#FF3B1D",
	cyan = "#00E5FF",
	amber = "#FFD600",

	-- Syntax Accents (Desaturated ~25% to reduce eye strain & chromostereopsis)
	volt_soft = "#B2DB4B", -- Strings
	cyan_soft = "#5CD6E6", -- Keywords, control flow
	amber_soft = "#E5C65C", -- Constants, numbers, booleans
	signal_soft = "#F26D5B", -- Special, escape sequences, builtins
	steel = "#8EA8C3", -- Types, interfaces, classes

	-- Semantic Surface Tints (Diffs & Diagnostic Virtual Text)
	diff_add = "#192A1E",
	diff_change = "#182732",
	diff_delete = "#2E191B",
	diff_text = "#243B4A",
	diag_err_bg = "#281517",
	diag_warn_bg = "#282314",
	diag_info_bg = "#12252A",
	diag_hint_bg = "#1F2614",
}

local hl = function(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- ============================================================================
-- Core UI
-- ============================================================================
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalNC", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.panel })
hl("FloatBorder", { fg = c.border, bg = c.panel })
hl("FloatTitle", { fg = c.bg, bg = c.volt, bold = true })
hl("CursorLine", { bg = c.bg_alt })
hl("CursorColumn", { bg = c.bg_alt })
hl("ColorColumn", { bg = c.bg_alt })
hl("CursorLineNr", { fg = c.volt, bg = c.bg_alt, bold = true })
hl("LineNr", { fg = c.muted })
hl("SignColumn", { fg = c.muted, bg = c.bg })
hl("FoldColumn", { fg = c.muted, bg = c.bg })
hl("Folded", { fg = c.fg_dim, bg = c.bg_alt, italic = true })
hl("Visual", { bg = c.sel_bg })
hl("VisualNOS", { bg = c.sel_bg })
hl("Search", { fg = c.bg, bg = c.amber, bold = true })
hl("IncSearch", { fg = c.bg, bg = c.volt, bold = true })
hl("CurSearch", { fg = c.fg_bright, bg = c.signal, bold = true })
hl("Substitute", { fg = c.fg_bright, bg = c.signal, bold = true })
hl("MatchParen", { fg = c.volt, bg = c.surface, bold = true })
hl("WinSeparator", { fg = c.border })
hl("NonText", { fg = c.border })
hl("Whitespace", { fg = c.border })
hl("SpecialKey", { fg = c.border })
hl("Directory", { fg = c.cyan_soft, bold = true })
hl("Title", { fg = c.volt, bold = true })
hl("Question", { fg = c.cyan })
hl("MoreMsg", { fg = c.volt })
hl("WarningMsg", { fg = c.amber, bold = true })
hl("ErrorMsg", { fg = c.signal, bold = true })

-- Reusable Telemetry Badges
hl("MarathonBadgeVolt", { fg = c.bg, bg = c.volt, bold = true })
hl("MarathonBadgeCyan", { fg = c.bg, bg = c.cyan, bold = true })
hl("MarathonBadgeChalk", { fg = c.bg, bg = c.fg, bold = true })
hl("MarathonBarFill", { fg = c.muted, bg = c.bg_alt })
hl("MarathonTermNormal", { fg = c.fg, bg = c.bg })
hl("MarathonTermBorder", { fg = c.cyan, bg = c.bg })

-- Statusline, Winbar & Tabline
hl("StatusLine", { fg = c.bg, bg = c.fg, bold = true })
hl("StatusLineNC", { fg = c.muted, bg = c.bg_alt })
hl("WinBar", { fg = c.fg, bg = c.bg, bold = true })
hl("WinBarNC", { fg = c.muted, bg = c.bg })
hl("TabLine", { fg = c.muted, bg = c.bg_alt })
hl("TabLineSel", { fg = c.bg, bg = c.volt, bold = true })
hl("TabLineFill", { bg = c.bg_alt })

-- Popups / Completion
hl("Pmenu", { fg = c.fg, bg = c.panel })
hl("PmenuSel", { fg = c.bg, bg = c.volt, bold = true })
hl("PmenuSbar", { bg = c.bg_alt })
hl("PmenuThumb", { bg = c.cyan })
hl("PmenuMatch", { fg = c.cyan, bold = true })
hl("PmenuMatchSel", { fg = c.bg, bg = c.volt, bold = true, underline = true })

-- ============================================================================
-- Standard Syntax (Ergonomic, low-glare hierarchy)
-- ============================================================================
hl("Comment", { fg = c.muted, italic = true })
hl("Constant", { fg = c.amber_soft })
hl("String", { fg = c.volt_soft })
hl("Character", { fg = c.volt_soft })
hl("Number", { fg = c.amber_soft })
hl("Boolean", { fg = c.amber_soft, bold = true })
hl("Float", { fg = c.amber_soft })

hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.fg_bright, bold = true })

hl("Statement", { fg = c.cyan_soft, bold = true })
hl("Conditional", { fg = c.cyan_soft, bold = true })
hl("Repeat", { fg = c.cyan_soft, bold = true })
hl("Label", { fg = c.cyan_soft })
hl("Operator", { fg = c.fg_dim })
hl("Keyword", { fg = c.cyan_soft, bold = true })
hl("Exception", { fg = c.signal_soft, bold = true })

hl("PreProc", { fg = c.cyan_soft })
hl("Include", { fg = c.cyan_soft })
hl("Define", { fg = c.cyan_soft })
hl("Macro", { fg = c.signal_soft })

hl("Type", { fg = c.steel })
hl("StorageClass", { fg = c.cyan_soft })
hl("Structure", { fg = c.steel })
hl("Typedef", { fg = c.steel })

hl("Special", { fg = c.signal_soft })
hl("SpecialChar", { fg = c.signal_soft })
hl("Delimiter", { fg = c.fg_dim })
hl("SpecialComment", { fg = c.fg_dim, italic = true })
hl("Debug", { fg = c.signal })

hl("Underlined", { underline = true })
hl("Error", { fg = c.fg_bright, bg = c.signal, bold = true })
hl("Todo", { fg = c.bg, bg = c.amber, bold = true })

-- ============================================================================
-- Treesitter & LSP Semantic Tokens
-- ============================================================================
hl("@variable", { fg = c.fg })
hl("@variable.builtin", { fg = c.signal_soft, italic = true })
hl("@variable.parameter", { fg = c.fg_dim, italic = true })
hl("@variable.member", { fg = c.fg })

hl("@constant", { link = "Constant" })
hl("@constant.builtin", { fg = c.amber_soft, bold = true })
hl("@module", { fg = c.steel })
hl("@label", { fg = c.cyan_soft })

hl("@string", { link = "String" })
hl("@string.escape", { fg = c.signal_soft, bold = true })
hl("@string.regexp", { fg = c.amber_soft })
hl("@string.special.url", { fg = c.cyan_soft, underline = true })

hl("@function", { link = "Function" })
hl("@function.builtin", { fg = c.signal_soft, bold = true })
hl("@function.call", { fg = c.fg_bright })
hl("@function.method", { fg = c.fg_bright, bold = true })
hl("@constructor", { fg = c.steel, bold = true })

hl("@keyword", { link = "Keyword" })
hl("@keyword.function", { fg = c.cyan_soft, bold = true })
hl("@keyword.return", { fg = c.signal_soft, bold = true })
hl("@keyword.operator", { fg = c.cyan_soft })
hl("@operator", { link = "Operator" })

hl("@type", { link = "Type" })
hl("@type.builtin", { fg = c.steel, italic = true })
hl("@attribute", { fg = c.amber_soft })
hl("@property", { fg = c.fg })

hl("@punctuation.delimiter", { fg = c.fg_dim })
hl("@punctuation.bracket", { fg = c.fg_dim })
hl("@punctuation.special", { fg = c.signal_soft })

hl("@comment", { link = "Comment" })
hl("@comment.todo", { fg = c.bg, bg = c.amber, bold = true })
hl("@comment.error", { fg = c.fg_bright, bg = c.signal, bold = true })
hl("@comment.warning", { fg = c.bg, bg = c.amber, bold = true })
hl("@comment.note", { fg = c.bg, bg = c.cyan, bold = true })

hl("@markup.heading", { fg = c.volt, bold = true })
hl("@markup.strong", { bold = true })
hl("@markup.italic", { italic = true })
hl("@markup.raw", { fg = c.volt_soft })
hl("@markup.link", { fg = c.cyan_soft, underline = true })
hl("@markup.list", { fg = c.cyan_soft })

hl("@tag", { fg = c.cyan_soft })
hl("@tag.attribute", { fg = c.amber_soft })
hl("@tag.delimiter", { fg = c.fg_dim })

-- LSP References & Inlay Hints
hl("LspReferenceText", { bg = c.surface })
hl("LspReferenceRead", { bg = c.surface })
hl("LspReferenceWrite", { bg = c.surface, underline = true })
hl("LspInlayHint", { fg = c.muted, bg = c.bg_alt, italic = true })
hl("LspCodeLens", { fg = c.muted, italic = true })

-- ============================================================================
-- Diagnostics
-- ============================================================================
hl("DiagnosticError", { fg = c.signal })
hl("DiagnosticWarn", { fg = c.amber })
hl("DiagnosticInfo", { fg = c.cyan })
hl("DiagnosticHint", { fg = c.volt })
hl("DiagnosticOk", { fg = c.volt_soft })

hl("DiagnosticVirtualTextError", { fg = c.signal, bg = c.diag_err_bg })
hl("DiagnosticVirtualTextWarn", { fg = c.amber, bg = c.diag_warn_bg })
hl("DiagnosticVirtualTextInfo", { fg = c.cyan, bg = c.diag_info_bg })
hl("DiagnosticVirtualTextHint", { fg = c.volt, bg = c.diag_hint_bg })

hl("DiagnosticUnderlineError", { sp = c.signal, undercurl = true })
hl("DiagnosticUnderlineWarn", { sp = c.amber, undercurl = true })
hl("DiagnosticUnderlineInfo", { sp = c.cyan, undercurl = true })
hl("DiagnosticUnderlineHint", { sp = c.volt, undercurl = true })

-- ============================================================================
-- Diff & Git
-- ============================================================================
hl("DiffAdd", { bg = c.diff_add })
hl("DiffChange", { bg = c.diff_change })
hl("DiffDelete", { fg = c.signal_soft, bg = c.diff_delete })
hl("DiffText", { bg = c.diff_text, bold = true })

-- gitsigns.nvim
hl("GitSignsAdd", { fg = c.volt_soft })
hl("GitSignsChange", { fg = c.cyan_soft })
hl("GitSignsDelete", { fg = c.signal })
hl("GitSignsCurrentLineBlame", { fg = c.muted, italic = true })

-- ============================================================================
-- Plugins
-- ============================================================================

-- mini.statusline
hl("MiniStatuslineModeNormal", { fg = c.bg, bg = c.volt, bold = true })
hl("MiniStatuslineModeInsert", { fg = c.bg, bg = c.cyan, bold = true })
hl("MiniStatuslineModeVisual", { fg = c.bg, bg = c.amber, bold = true })
hl("MiniStatuslineModeReplace", { fg = c.fg_bright, bg = c.signal, bold = true })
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

-- telescope.nvim
hl("TelescopeNormal", { fg = c.fg, bg = c.panel })
hl("TelescopeBorder", { fg = c.border, bg = c.panel })
hl("TelescopePromptNormal", { fg = c.fg, bg = c.bg_alt })
hl("TelescopePromptBorder", { fg = c.volt, bg = c.bg_alt })
hl("TelescopePromptTitle", { fg = c.bg, bg = c.volt, bold = true })
hl("TelescopeResultsTitle", { fg = c.bg, bg = c.fg, bold = true })
hl("TelescopePreviewTitle", { fg = c.bg, bg = c.cyan, bold = true })
hl("TelescopeSelection", { fg = c.fg_bright, bg = c.sel_bg, bold = true })
hl("TelescopeMatching", { fg = c.volt, bold = true })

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
hl("OilDir", { fg = c.cyan_soft, bold = true })
hl("OilLink", { fg = c.amber_soft })

-- blink.cmp / nvim-cmp
hl("BlinkCmpMenu", { fg = c.fg, bg = c.panel })
hl("BlinkCmpMenuBorder", { fg = c.border, bg = c.panel })
hl("BlinkCmpMenuSelection", { fg = c.bg, bg = c.volt, bold = true })
hl("BlinkCmpLabelMatch", { fg = c.cyan, bold = true })
hl("BlinkCmpKind", { fg = c.steel })
hl("BlinkCmpDoc", { fg = c.fg, bg = c.panel })
hl("BlinkCmpDocBorder", { fg = c.cyan, bg = c.panel })

hl("CmpItemAbbrMatch", { fg = c.cyan, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = c.cyan })
hl("CmpItemAbbrDeprecated", { fg = c.muted, strikethrough = true })
hl("CmpItemKindFunction", { fg = c.fg_bright })
hl("CmpItemKindMethod", { fg = c.fg_bright })
hl("CmpItemKindKeyword", { fg = c.cyan_soft })
hl("CmpItemKindVariable", { fg = c.fg })
hl("CmpItemKindTypeParameter", { fg = c.steel })
hl("CmpItemKindSnippet", { fg = c.volt_soft })

-- which-key.nvim
hl("WhichKey", { fg = c.volt, bold = true })
hl("WhichKeyGroup", { fg = c.cyan_soft, bold = true })
hl("WhichKeyDesc", { fg = c.fg })
hl("WhichKeySeparator", { fg = c.muted })
hl("WhichKeyFloat", { bg = c.panel })
hl("WhichKeyBorder", { fg = c.volt, bg = c.panel })

-- lazy.nvim
hl("LazyButton", { fg = c.fg, bg = c.surface })
hl("LazyButtonActive", { fg = c.bg, bg = c.volt, bold = true })
hl("LazyH1", { fg = c.bg, bg = c.volt, bold = true })
hl("LazySpecial", { fg = c.cyan_soft })
hl("LazyProgressDone", { fg = c.volt })
hl("LazyProgressTodo", { fg = c.border })

-- indent-blankline.nvim
hl("IblIndent", { fg = c.surface })
hl("IblScope", { fg = c.border })

-- snacks.nvim (Picker)
hl("SnacksPickerNormal", { fg = c.fg, bg = c.panel })
hl("SnacksPickerBorder", { fg = c.border, bg = c.panel })
hl("SnacksPickerTitle", { fg = c.bg, bg = c.volt, bold = true })
hl("SnacksPickerInput", { fg = c.fg, bg = c.bg_alt })
hl("SnacksPickerInputBorder", { fg = c.volt, bg = c.bg_alt })
hl("SnacksPickerInputTitle", { fg = c.bg, bg = c.volt, bold = true })
hl("SnacksPickerPrompt", { fg = c.volt, bg = c.bg_alt, bold = true })
hl("SnacksPickerList", { fg = c.fg, bg = c.panel })
hl("SnacksPickerListBorder", { fg = c.border, bg = c.panel })
hl("SnacksPickerListTitle", { fg = c.bg, bg = c.fg, bold = true })
hl("SnacksPickerListCursorLine", { fg = c.fg_bright, bg = c.sel_bg, bold = true })
hl("SnacksPickerPreview", { fg = c.fg, bg = c.bg })
hl("SnacksPickerPreviewBorder", { fg = c.cyan, bg = c.bg })
hl("SnacksPickerPreviewTitle", { fg = c.bg, bg = c.cyan, bold = true })
hl("SnacksPickerMatch", { fg = c.volt, bold = true })
hl("SnacksPickerDir", { fg = c.muted })
hl("SnacksPickerFile", { fg = c.fg })
hl("SnacksPickerSelected", { fg = c.amber, bold = true })
hl("SnacksPickerToggle", { fg = c.bg, bg = c.cyan, bold = true })

-- snacks.nvim (Dashboard)
hl("SnacksDashboardNormal", { fg = c.fg, bg = c.bg })
hl("SnacksDashboardHeader", { fg = c.volt, bold = true })
hl("SnacksDashboardTitle", { fg = c.cyan_soft, bold = true })
hl("SnacksDashboardIcon", { fg = c.cyan })
hl("SnacksDashboardKey", { fg = c.volt, bold = true })
hl("SnacksDashboardDesc", { fg = c.fg })
hl("SnacksDashboardDir", { fg = c.muted })
hl("SnacksDashboardFile", { fg = c.fg })
hl("SnacksDashboardSpecial", { fg = c.amber, bold = true })
hl("SnacksDashboardFooter", { fg = c.muted, italic = true })

-- snacks.nvim (Indent & Scope)
hl("SnacksIndent", { fg = c.surface })
hl("SnacksIndentScope", { fg = c.cyan_soft })
hl("SnacksIndentChunk", { fg = c.cyan_soft })

-- snacks.nvim (Notifier)
hl("SnacksNotifierInfo", { fg = c.fg, bg = c.panel })
hl("SnacksNotifierBorderInfo", { fg = c.cyan, bg = c.panel })
hl("SnacksNotifierTitleInfo", { fg = c.cyan, bg = c.panel, bold = true })
hl("SnacksNotifierIconInfo", { fg = c.cyan, bg = c.panel })
hl("SnacksNotifierFooterInfo", { fg = c.muted, bg = c.panel })

hl("SnacksNotifierWarn", { fg = c.fg, bg = c.panel })
hl("SnacksNotifierBorderWarn", { fg = c.amber, bg = c.panel })
hl("SnacksNotifierTitleWarn", { fg = c.amber, bg = c.panel, bold = true })
hl("SnacksNotifierIconWarn", { fg = c.amber, bg = c.panel })
hl("SnacksNotifierFooterWarn", { fg = c.muted, bg = c.panel })

hl("SnacksNotifierError", { fg = c.fg, bg = c.panel })
hl("SnacksNotifierBorderError", { fg = c.signal, bg = c.panel })
hl("SnacksNotifierTitleError", { fg = c.signal, bg = c.panel, bold = true })
hl("SnacksNotifierIconError", { fg = c.signal, bg = c.panel })
hl("SnacksNotifierFooterError", { fg = c.muted, bg = c.panel })

hl("SnacksNotifierDebug", { fg = c.fg_dim, bg = c.panel })
hl("SnacksNotifierBorderDebug", { fg = c.border, bg = c.panel })
hl("SnacksNotifierTitleDebug", { fg = c.muted, bg = c.panel, bold = true })
hl("SnacksNotifierIconDebug", { fg = c.muted, bg = c.panel })

hl("SnacksNotifierTrace", { fg = c.fg_dim, bg = c.panel })
hl("SnacksNotifierBorderTrace", { fg = c.steel, bg = c.panel })
hl("SnacksNotifierTitleTrace", { fg = c.steel, bg = c.panel, bold = true })
hl("SnacksNotifierIconTrace", { fg = c.steel, bg = c.panel })


-- ============================================================================
-- Embedded Terminal ANSI Palette
-- ============================================================================
vim.g.terminal_color_0 = c.bg_alt
vim.g.terminal_color_1 = c.signal
vim.g.terminal_color_2 = c.volt_soft
vim.g.terminal_color_3 = c.amber_soft
vim.g.terminal_color_4 = c.steel
vim.g.terminal_color_5 = c.signal_soft
vim.g.terminal_color_6 = c.cyan_soft
vim.g.terminal_color_7 = c.fg
vim.g.terminal_color_8 = c.muted
vim.g.terminal_color_9 = c.signal
vim.g.terminal_color_10 = c.volt
vim.g.terminal_color_11 = c.amber
vim.g.terminal_color_12 = c.cyan
vim.g.terminal_color_13 = c.signal_soft
vim.g.terminal_color_14 = c.cyan
vim.g.terminal_color_15 = c.fg_bright
