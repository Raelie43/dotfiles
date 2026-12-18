vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end

vim.g.colors_name = "marathon"
vim.o.background = "dark"

local c = {
	-- Matte Obsidian Surfaces (Graphic Realism chassis)
	bg = "#0B0D0F",
	panel = "#111418",
	bg_alt = "#161B22",
	surface = "#1E252E",
	border = "#2D3643",
	sel_bg = "#202E3D",

	-- Clinical Neutrals (high-contrast, low-glare reading)
	fg = "#E6EBF2",
	fg_bright = "#F5F8FC",
	fg_dim = "#9BA6B5",
	muted = "#687382",

	-- Pure Marathon UI Neons (used sparingly for punch)
	volt = "#C2FE0B",
	cyan = "#01FFFF",
	signal = "#FF0D1A",
	violet = "#5300FF",
	amber = "#FFD000",

	-- Calibrated Syntax Accents (vivid, zero peach/mud)
	volt_syn = "#B6F522", -- Strings, raw code
	cyan_syn = "#3AE8FF", -- Keywords, control flow
	signal_syn = "#FF5468", -- Returns, macros, exceptions, builtins
	violet_syn = "#9E86FF", -- Numbers, constants, booleans, types
	steel = "#89B4D8", -- Structs, types, modules
	amber_syn = "#F2C94C", -- Attributes, warnings, special tags

	-- Subtle Diff & Diagnostic Tints
	diff_add = "#142615",
	diff_change = "#122630",
	diff_delete = "#2B1419",
	diff_text = "#1E3B4A",
}

local set = vim.api.nvim_set_hl

local groups = {
	-- Core UI
	Normal = { fg = c.fg, bg = c.bg },
	NormalNC = { fg = c.fg, bg = c.bg },
	NormalFloat = { fg = c.fg, bg = c.panel },
	FloatBorder = { fg = c.border, bg = c.panel },
	FloatTitle = { fg = c.bg, bg = c.volt, bold = true },
	FloatFooter = { fg = c.muted, bg = c.panel },
	CursorLine = { bg = c.bg_alt },
	CursorColumn = { bg = c.bg_alt },
	ColorColumn = { bg = c.bg_alt },
	CursorLineNr = { fg = c.volt, bg = c.bg_alt, bold = true },
	LineNr = { fg = c.muted },
	SignColumn = { fg = c.muted, bg = c.bg },
	FoldColumn = { fg = c.muted, bg = c.bg },
	Folded = { fg = c.fg_dim, bg = c.bg_alt, italic = true },
	Conceal = { fg = c.muted },
	Visual = { bg = c.sel_bg },
	VisualNOS = { bg = c.sel_bg },
	Search = { fg = c.bg, bg = c.amber, bold = true },
	IncSearch = { fg = c.bg, bg = c.volt, bold = true },
	CurSearch = { fg = c.fg_bright, bg = c.signal, bold = true },
	Substitute = { fg = c.fg_bright, bg = c.signal, bold = true },
	MatchParen = { fg = c.volt, bg = c.surface, bold = true },
	WinSeparator = { fg = c.border },
	EndOfBuffer = { fg = c.bg },
	NonText = { fg = c.border },
	Whitespace = { fg = c.border },
	SpecialKey = { fg = c.border },
	Directory = { fg = c.cyan_syn, bold = true },
	Title = { fg = c.volt, bold = true },
	Question = { fg = c.cyan },
	MoreMsg = { fg = c.volt },
	ModeMsg = { fg = c.volt, bold = true },
	MsgArea = { fg = c.fg, bg = c.bg },
	MsgSeparator = { fg = c.border, bg = c.panel },
	WarningMsg = { fg = c.amber, bold = true },
	ErrorMsg = { fg = c.signal, bold = true },
	TermCursor = { fg = c.bg, bg = c.volt },

	-- Statusline, Winbar & Tabline
	StatusLine = { fg = c.fg, bg = c.panel },
	StatusLineNC = { fg = c.muted, bg = c.bg_alt },
	StatusLineTerm = { fg = c.fg, bg = c.panel },
	StatusLineTermNC = { fg = c.muted, bg = c.bg_alt },
	WinBar = { fg = c.fg_bright, bg = c.bg, bold = true },
	WinBarNC = { fg = c.muted, bg = c.bg },
	TabLine = { fg = c.muted, bg = c.bg_alt },
	TabLineSel = { fg = c.bg, bg = c.volt, bold = true },
	TabLineFill = { bg = c.bg_alt },

	-- Mini.statusline (Marathon tactical mode badges)
	MiniStatuslineModeNormal = { fg = c.bg, bg = c.volt, bold = true },
	MiniStatuslineModeInsert = { fg = c.bg, bg = c.cyan, bold = true },
	MiniStatuslineModeVisual = { fg = c.fg_bright, bg = c.violet, bold = true },
	MiniStatuslineModeReplace = { fg = c.fg_bright, bg = c.signal, bold = true },
	MiniStatuslineModeCommand = { fg = c.bg, bg = c.amber, bold = true },
	MiniStatuslineModeOther = { fg = c.bg, bg = c.steel, bold = true },
	MiniStatuslineDevinfo = { fg = c.cyan_syn, bg = c.surface, bold = true },
	MiniStatuslineFilename = { fg = c.fg, bg = c.panel },
	MiniStatuslineFileinfo = { fg = c.fg_dim, bg = c.surface },
	MiniStatuslineInactive = { fg = c.muted, bg = c.bg_alt },

	-- Mini.pick
	MiniPickNormal = { fg = c.fg, bg = c.panel },
	MiniPickBorder = { fg = c.cyan, bg = c.panel },
	MiniPickBorderBusy = { fg = c.amber, bg = c.panel },
	MiniPickBorderText = { fg = c.bg, bg = c.cyan, bold = true },
	MiniPickHeader = { fg = c.volt, bg = c.panel, bold = true },
	MiniPickPrompt = { fg = c.fg_bright, bg = c.bg_alt, bold = true },
	MiniPickPromptPrefix = { fg = c.volt, bg = c.bg_alt, bold = true },
	MiniPickPromptCaret = { fg = c.volt, bg = c.bg_alt },
	MiniPickMatchCurrent = { fg = c.fg_bright, bg = c.sel_bg, bold = true },
	MiniPickMatchMarked = { fg = c.bg, bg = c.amber, bold = true },
	MiniPickMatchRanges = { fg = c.volt, bold = true },
	MiniPickPreviewLine = { bg = c.sel_bg },
	MiniPickPreviewRegion = { bg = c.surface },
	MiniPickIconDirectory = { fg = c.cyan_syn },
	MiniPickIconFile = { fg = c.fg_dim },

	-- Mini.starter
	MiniStarterHeader = { fg = c.volt, bold = true },
	MiniStarterFooter = { fg = c.muted, italic = true },
	MiniStarterSection = { fg = c.cyan_syn, bold = true },
	MiniStarterItem = { fg = c.fg },
	MiniStarterItemBullet = { fg = c.border },
	MiniStarterItemPrefix = { fg = c.amber, bold = true },
	MiniStarterQuery = { fg = c.bg, bg = c.volt, bold = true },
	MiniStarterCurrent = { fg = c.fg_bright, bg = c.sel_bg, bold = true },
	MiniStarterInactive = { fg = c.muted },

	-- Mini.clue, Mini.jump, Mini.surround, Mini.notify
	MiniClueBorder = { fg = c.border, bg = c.panel },
	MiniClueDescGroup = { fg = c.cyan_syn, bold = true },
	MiniClueDescSingle = { fg = c.fg },
	MiniClueNextKey = { fg = c.volt, bold = true },
	MiniClueNextKeyWithPostkeys = { fg = c.signal_syn, bold = true },
	MiniClueSeparator = { fg = c.muted },
	MiniClueTitle = { fg = c.bg, bg = c.volt, bold = true },
	MiniJump = { fg = c.bg, bg = c.volt, bold = true },
	MiniSurround = { fg = c.bg, bg = c.cyan, bold = true },
	MiniNotifyNormal = { fg = c.fg, bg = c.panel },
	MiniNotifyBorder = { fg = c.cyan, bg = c.panel },
	MiniNotifyTitle = { fg = c.bg, bg = c.volt, bold = true }, -- Fixed: dark text on volt

    -- Mini.diff
	MiniDiffSignAdd = { fg = c.volt_syn, bg = c.bg },
	MiniDiffSignChange = { fg = c.cyan_syn, bg = c.bg },
	MiniDiffSignDelete = { fg = c.signal, bg = c.bg },
	MiniDiffOverAdd = { bg = c.diff_add },
	MiniDiffOverChange = { bg = c.diff_change },
	MiniDiffOverContext = { bg = c.bg_alt },
	MiniDiffOverDelete = { fg = c.signal_syn, bg = c.diff_delete },

	-- Native Completion (Pmenu) & Wildmenu
	Pmenu = { fg = c.fg, bg = c.panel },
	PmenuSel = { fg = c.bg, bg = c.volt, bold = true },
	PmenuKind = { fg = c.violet_syn, bg = c.panel },
	PmenuKindSel = { fg = c.bg, bg = c.volt, bold = true },
	PmenuExtra = { fg = c.muted, bg = c.panel },
	PmenuExtraSel = { fg = c.bg, bg = c.volt },
	PmenuSbar = { bg = c.bg_alt },
	PmenuThumb = { bg = c.cyan },
	PmenuMatch = { fg = c.cyan, bold = true },
	PmenuMatchSel = { fg = c.bg, bg = c.volt, bold = true, underline = true },
	WildMenu = { fg = c.bg, bg = c.volt, bold = true },

	-- Quickfix & Netrw
	QuickFixLine = { fg = c.fg_bright, bg = c.sel_bg, bold = true },
	qfFileName = { fg = c.cyan_syn, bold = true },
	qfLineNr = { fg = c.violet_syn },
	qfSeparator = { fg = c.muted },
	qfError = { fg = c.signal, bold = true },
	qfWarning = { fg = c.amber, bold = true },
	qfInfo = { fg = c.cyan },
	qfNote = { fg = c.volt },
	netrwDir = { link = "Directory" },
	netrwClassify = { fg = c.muted },
	netrwPlain = { fg = c.fg },
	netrwExe = { fg = c.volt_syn },
	netrwSymLink = { fg = c.violet_syn },
	netrwLink = { fg = c.muted },
	netrwTreeBar = { fg = c.border },
	netrwMarkFile = { fg = c.bg, bg = c.volt, bold = true },

	-- Native Diagnostics
	DiagnosticError = { fg = c.signal },
	DiagnosticWarn = { fg = c.amber },
	DiagnosticInfo = { fg = c.cyan },
	DiagnosticHint = { fg = c.violet_syn },
	DiagnosticOk = { fg = c.volt_syn },
	DiagnosticUnderlineError = { sp = c.signal, undercurl = true },
	DiagnosticUnderlineWarn = { sp = c.amber, undercurl = true },
	DiagnosticUnderlineInfo = { sp = c.cyan, undercurl = true },
	DiagnosticUnderlineHint = { sp = c.violet_syn, undercurl = true },

	-- Orgmode (~/orgfiles/)
	["@org.headline.level1"] = { fg = c.volt, bold = true },
	["@org.headline.level2"] = { fg = c.cyan_syn, bold = true },
	["@org.headline.level3"] = { fg = c.violet_syn, bold = true },
	["@org.headline.level4"] = { fg = c.steel, bold = true },
	["@org.headline.level5"] = { fg = c.fg_bright, bold = true },
	["@org.headline.level6"] = { fg = c.fg_dim, bold = true },
	["@org.keyword.todo"] = { fg = c.fg_bright, bg = c.signal, bold = true },
	["@org.keyword.done"] = { fg = c.bg, bg = c.volt, bold = true },
	["@org.timestamp.active"] = { fg = c.cyan_syn },
	["@org.timestamp.inactive"] = { fg = c.muted },
	["@org.tag"] = { fg = c.amber_syn, bold = true },
	["@org.bullet"] = { fg = c.volt },
	["@org.code"] = { fg = c.volt_syn, bg = c.bg_alt },
	["@org.verbatim"] = { fg = c.cyan_syn, bg = c.bg_alt },
	["@org.drawer"] = { fg = c.muted },
	["@org.agenda.scheduled"] = { fg = c.cyan_syn },
	["@org.agenda.deadline"] = { fg = c.signal_syn, bold = true },
	["@org.agenda.day"] = { fg = c.volt, bold = true },

	-- Standard Syntax
	Comment = { fg = c.muted, italic = true },
	Constant = { fg = c.violet_syn },
	String = { fg = c.volt_syn },
	Character = { fg = c.volt_syn },
	Number = { fg = c.violet_syn },
	Boolean = { fg = c.violet_syn, bold = true },
	Float = { fg = c.violet_syn },
	Identifier = { fg = c.fg },
	Function = { fg = c.fg_bright, bold = true },
	Statement = { fg = c.cyan_syn, bold = true },
	Conditional = { fg = c.cyan_syn, bold = true },
	Repeat = { fg = c.cyan_syn, bold = true },
	Label = { fg = c.cyan_syn },
	Operator = { fg = c.fg_dim },
	Keyword = { fg = c.cyan_syn, bold = true },
	Exception = { fg = c.signal_syn, bold = true },
	PreProc = { fg = c.cyan_syn },
	Include = { fg = c.cyan_syn },
	Define = { fg = c.cyan_syn },
	Macro = { fg = c.signal_syn },
	PreCondit = { fg = c.cyan_syn },
	Type = { fg = c.steel },
	StorageClass = { fg = c.cyan_syn },
	Structure = { fg = c.steel },
	Typedef = { fg = c.steel },
	Special = { fg = c.signal_syn },
	SpecialChar = { fg = c.signal_syn },
	Tag = { fg = c.cyan_syn },
	Delimiter = { fg = c.fg_dim },
	SpecialComment = { fg = c.fg_dim, italic = true },
	Debug = { fg = c.signal },
	Underlined = { underline = true },
	Ignore = { fg = c.muted },
	Error = { fg = c.fg_bright, bg = c.signal, bold = true },
	Todo = { fg = c.bg, bg = c.amber, bold = true },

	-- Treesitter (C, C++, Odin, Lua, Gleam, Haskell, Fish, PowerShell)
	["@variable"] = { fg = c.fg },
	["@variable.builtin"] = { fg = c.signal_syn, italic = true },
	["@variable.parameter"] = { fg = c.fg_dim, italic = true },
	["@variable.member"] = { fg = c.fg },
	["@property"] = { fg = c.fg },
	["@constant"] = { fg = c.violet_syn },
	["@constant.builtin"] = { fg = c.violet_syn, bold = true },
	["@module"] = { fg = c.steel },
	["@string.escape"] = { fg = c.signal_syn, bold = true },
	["@string.regexp"] = { fg = c.amber_syn },
	["@string.special.url"] = { fg = c.cyan_syn, underline = true },
	["@function.builtin"] = { fg = c.signal_syn, bold = true },
	["@function.call"] = { fg = c.fg_bright },
	["@function.method"] = { fg = c.fg_bright, bold = true },
	["@function.method.call"] = { fg = c.fg_bright },
	["@constructor"] = { fg = c.steel, bold = true },
	["@keyword.return"] = { fg = c.signal_syn, bold = true },
	["@keyword.operator"] = { fg = c.cyan_syn },
	["@keyword.function"] = { fg = c.cyan_syn, bold = true },
	["@keyword.type"] = { fg = c.cyan_syn, bold = true },
	["@type.builtin"] = { fg = c.steel, italic = true },
	["@type.qualifier"] = { fg = c.cyan_syn },
	["@attribute"] = { fg = c.amber_syn },
	["@punctuation.delimiter"] = { fg = c.fg_dim },
	["@punctuation.bracket"] = { fg = c.fg_dim },
	["@punctuation.special"] = { fg = c.signal_syn },
	["@comment.documentation"] = { fg = c.fg_dim, italic = true },
	["@comment.todo"] = { fg = c.bg, bg = c.amber, bold = true },
	["@comment.error"] = { fg = c.fg_bright, bg = c.signal, bold = true },
	["@comment.warning"] = { fg = c.bg, bg = c.amber, bold = true },
	["@comment.note"] = { fg = c.bg, bg = c.cyan, bold = true },
	["@markup.heading"] = { fg = c.volt, bold = true },
	["@markup.strong"] = { bold = true },
	["@markup.italic"] = { italic = true },
	["@markup.strikethrough"] = { strikethrough = true },
	["@markup.raw"] = { fg = c.volt_syn },
	["@markup.link"] = { fg = c.cyan_syn, underline = true },
	["@markup.list"] = { fg = c.cyan_syn },
	["@tag"] = { fg = c.cyan_syn },
	["@tag.attribute"] = { fg = c.amber_syn },
	["@tag.delimiter"] = { fg = c.fg_dim },

	-- Diff, Git & Native Spelling
	DiffAdd = { bg = c.diff_add },
	DiffChange = { bg = c.diff_change },
	DiffDelete = { fg = c.signal_syn, bg = c.diff_delete },
	DiffText = { bg = c.diff_text, bold = true },
	Added = { fg = c.volt_syn },
	Changed = { fg = c.cyan_syn },
	Removed = { fg = c.signal_syn },
	SpellBad = { sp = c.signal, undercurl = true },
	SpellCap = { sp = c.amber, undercurl = true },
	SpellLocal = { sp = c.cyan, undercurl = true },
	SpellRare = { sp = c.violet_syn, undercurl = true },
}

for group, opts in pairs(groups) do
	set(0, group, opts)
end

-- Embedded Terminal ANSI Palette
local ansi = {
	c.bg_alt,
	c.signal,
	c.volt_syn,
	c.amber_syn,
	c.steel,
	c.violet_syn,
	c.cyan_syn,
	c.fg,
	c.muted,
	c.signal_syn,
	c.volt,
	c.amber,
	c.cyan,
	c.violet,
	c.cyan,
	c.fg_bright,
}
for i, hex in ipairs(ansi) do
	vim.g["terminal_color_" .. (i - 1)] = hex
end
