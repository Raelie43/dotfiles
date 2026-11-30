-- Zhixu — Everything in its place.
-- Minimal, warm-neutral Neovim colorscheme with quiet ASCII UI lines.
-- Install as: ~/.config/nvim/colors/zhixu.lua
-- Load with:   vim.cmd.colorscheme('zhixu')
--
-- This file contains theme/highlight definitions only. It does not configure
-- plugins, mappings, editor behaviour, completion, formatting, or LSP clients.

vim.cmd("highlight clear")
vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "zhixu"

local c = {
	-- Surfaces
	bg = "#101112",
	panel = "#0D0E0F",
	raised = "#1A1C1E",
	line = "#181A1C",

	-- Text
	fg = "#E3DCD3",
	identifier = "#CEC8C0",
	ui = "#CFC3B7",
	dim = "#9B8D80",
	subtle = "#727D87",

	-- Syntax
	comment = "#8295A3",
	type = "#A8CAA0",
	keyword = "#DDB08C",
	string = "#B8ACD4",
	number = "#C3A6B6",
	macro = "#C7A68B",
	modifier = "#CAA28C",
	heading = "#D7AD8E",
	blue = "#91ADC7",
	cyan = "#91BEBB",

	-- Semantic/status colours
	error = "#D49A91",
	success = "#A8B59A",
	warning = "#DDB08C",
	info = "#91ADC7",
	hint = "#91BEBB",

	-- UI details
	border = "#303338",
	selection = "#39332D",
	search = "#59432F",
	occurrence = "#292522",
	inactive_selection = "#282522",
	bracket = "#38332E",

	-- Diff and diagnostic surfaces
	added = "#171C1A",
	removed = "#1F1819",
	changed = "#263341",
	diff_text = "#34485A",
	error_bg = "#44272A",
	warning_bg = "#3D3024",
	info_bg = "#202C36",
	hint_bg = "#223431",
}

local function hi(group, style)
	vim.api.nvim_set_hl(0, group, style)
end

-- ========================================================================== --
-- ==                              EDITOR UI                                == --
-- ========================================================================== --

local groups = {
	-- Main surfaces
	Normal = { fg = c.fg, bg = c.bg },
	NormalNC = { fg = c.fg, bg = c.bg },
	NormalFloat = { fg = c.ui, bg = c.raised },
	FloatBorder = { fg = c.border, bg = c.raised },
	FloatTitle = { fg = c.keyword, bg = c.raised },
	FloatFooter = { fg = c.dim, bg = c.raised },

	-- Cursor and current position
	Cursor = { fg = c.bg, bg = c.keyword },
	lCursor = { fg = c.bg, bg = c.keyword },
	CursorIM = { fg = c.bg, bg = c.keyword },
	TermCursor = { fg = c.bg, bg = c.keyword },
	CursorLine = { bg = c.line },
	CursorColumn = { bg = c.line },
	ColorColumn = { bg = "#1E1C1A" },

	-- Gutter and folds
	LineNr = { fg = c.subtle, bg = c.bg },
	LineNrAbove = { fg = c.subtle, bg = c.bg },
	LineNrBelow = { fg = c.subtle, bg = c.bg },
	CursorLineNr = { fg = c.keyword, bg = c.line },
	SignColumn = { bg = c.bg },
	CursorLineSign = { bg = c.line },
	CursorLineFold = { fg = c.subtle, bg = c.line },
	FoldColumn = { fg = c.subtle, bg = c.bg },
	Folded = { fg = c.subtle, bg = c.line },

	-- Quiet whitespace and separators
	NonText = { fg = c.subtle },
	EndOfBuffer = { fg = c.bg },
	Whitespace = { fg = c.subtle },
	SpecialKey = { fg = c.subtle },
	Conceal = { fg = c.subtle },
	WinSeparator = { fg = c.border, bg = "NONE" },
	VertSplit = { fg = c.border, bg = "NONE" },

	-- Statusline and tabline: no heavy blocks
	StatusLine = { fg = c.ui, bg = "NONE" },
	StatusLineNC = { fg = c.dim, bg = "NONE" },
	WinBar = { fg = c.ui, bg = "NONE" },
	WinBarNC = { fg = c.dim, bg = "NONE" },
	TabLine = { fg = c.dim, bg = "NONE" },
	TabLineFill = { fg = c.dim, bg = "NONE" },
	TabLineSel = { fg = c.keyword, bg = "NONE" },

	-- Popup menu and completion
	Pmenu = { fg = c.ui, bg = c.raised },
	PmenuBorder = { fg = c.border, bg = c.raised },
	PmenuSel = { fg = c.fg, bg = c.selection },
	PmenuSbar = { bg = c.panel },
	PmenuThumb = { bg = c.border },
	PmenuKind = { fg = c.type, bg = c.raised },
	PmenuKindSel = { fg = c.type, bg = c.selection },
	PmenuExtra = { fg = c.dim, bg = c.raised },
	PmenuExtraSel = { fg = c.dim, bg = c.selection },
	PmenuMatch = { fg = c.keyword },
	PmenuMatchSel = { fg = c.keyword, bg = c.selection },

	-- Selection, search and matching
	Visual = { fg = c.fg, bg = c.selection },
	VisualNOS = { fg = c.fg, bg = c.inactive_selection },
	Search = { fg = c.ui, bg = c.occurrence },
	IncSearch = { fg = c.fg, bg = c.search },
	CurSearch = { fg = c.fg, bg = c.search },
	Substitute = { fg = c.fg, bg = c.search },
	MatchParen = { fg = c.keyword, bg = c.bracket },
	QuickFixLine = { bg = c.selection },

	-- Messages and common UI text
	Title = { fg = c.keyword },
	Directory = { fg = c.blue },
	Question = { fg = c.cyan },
	MoreMsg = { fg = c.success },
	ModeMsg = { fg = c.ui },
	MsgArea = { fg = c.ui, bg = c.bg },
	MsgSeparator = { fg = c.border, bg = c.panel },
	ErrorMsg = { fg = c.error },
	WarningMsg = { fg = c.keyword },

	-- Diff
	Added = { fg = c.success },
	Removed = { fg = c.error },
	Changed = { fg = c.blue },
	DiffAdd = { bg = c.added },
	DiffDelete = { bg = c.removed },
	DiffChange = { bg = c.changed },
	DiffText = { bg = c.diff_text },

	-- Spellchecking and diagnostics
	SpellBad = { sp = c.error, undercurl = true },
	SpellCap = { sp = c.keyword, undercurl = true },
	SpellLocal = { sp = c.cyan, undercurl = true },
	SpellRare = { sp = c.blue, undercurl = true },

	-- LSP-related groups remain styled, without enabling an LSP client.
	LspReferenceText = { bg = c.occurrence },
	LspReferenceRead = { bg = c.occurrence },
	LspReferenceWrite = { bg = c.occurrence },
	LspReferenceTarget = { bg = c.occurrence },
	LspInlayHint = { fg = c.subtle, bg = c.line },
	LspCodeLens = { fg = c.subtle },
	LspCodeLensSeparator = { fg = c.subtle },
	LspSignatureActiveParameter = { underline = true },
}

-- ========================================================================== --
-- ==                            SYNTAX COLOURS                            == --
-- ========================================================================== --

groups.Comment = { fg = c.comment }
groups.Constant = { fg = c.identifier }
groups.String = { fg = c.string }
groups.Character = { fg = c.string }
groups.Number = { fg = c.number }
groups.Float = { fg = c.number }
groups.Boolean = { fg = c.fg }
groups.Identifier = { fg = c.identifier }
groups.Function = { fg = c.blue }
groups.Statement = { fg = c.keyword }
groups.Conditional = { fg = c.keyword }
groups.Repeat = { fg = c.keyword }
groups.Label = { fg = c.keyword }
groups.Keyword = { fg = c.keyword }
groups.Exception = { fg = c.keyword }
groups.Operator = { fg = c.fg }
groups.PreProc = { fg = c.modifier }
groups.Include = { fg = c.modifier }
groups.Define = { fg = c.modifier }
groups.PreCondit = { fg = c.modifier }
groups.Macro = { fg = c.macro }
groups.Type = { fg = c.type }
groups.StorageClass = { fg = c.modifier }
groups.Structure = { fg = c.keyword }
groups.Typedef = { fg = c.keyword }
groups.Special = { fg = c.fg }
groups.SpecialChar = { fg = c.string }
groups.Tag = { fg = c.keyword }
groups.Delimiter = { fg = c.fg }
groups.SpecialComment = { fg = c.comment }
groups.Debug = { fg = c.macro }
groups.Underlined = { fg = c.blue, underline = true }
groups.Ignore = { fg = c.subtle }
groups.Error = { sp = c.error, undercurl = true }
groups.Todo = { fg = c.macro }

for group, style in pairs(groups) do
	hi(group, style)
end

-- ========================================================================== --
-- ==                         TREESITTER CAPTURES                           == --
-- ========================================================================== --

local captures = {
	["@comment"] = c.comment,
	["@comment.documentation"] = c.comment,
	["@string.documentation"] = c.comment,
	["@comment.todo"] = c.macro,
	["@comment.note"] = c.macro,
	["@comment.warning"] = c.keyword,
	["@comment.error"] = c.error,

	["@variable"] = c.identifier,
	["@variable.parameter"] = c.identifier,
	["@variable.member"] = c.identifier,
	["@property"] = c.identifier,
	["@variable.builtin"] = c.number,
	["@constant"] = c.identifier,
	["@constant.builtin"] = c.fg,
	["@constant.macro"] = c.macro,
	["@module"] = c.identifier,
	["@module.builtin"] = c.identifier,
	["@label"] = c.identifier,

	["@string"] = c.string,
	["@string.regexp"] = c.string,
	["@string.escape"] = c.string,
	["@string.special"] = c.string,
	["@string.special.symbol"] = c.string,
	["@string.special.path"] = c.string,
	["@character"] = c.string,
	["@character.special"] = c.string,
	["@boolean"] = c.fg,
	["@number"] = c.number,
	["@number.float"] = c.number,

	["@type"] = c.type,
	["@type.builtin"] = c.type,
	["@type.definition"] = c.type,
	["@attribute"] = c.modifier,
	["@attribute.builtin"] = c.modifier,

	["@function"] = c.fg,
	["@function.method"] = c.fg,
	["@function.call"] = c.blue,
	["@function.method.call"] = c.blue,
	["@function.builtin"] = c.macro,
	["@function.macro"] = c.macro,
	["@constructor"] = c.type,
	["@operator"] = c.fg,

	["@keyword"] = c.keyword,
	["@keyword.function"] = c.keyword,
	["@keyword.operator"] = c.keyword,
	["@keyword.modifier"] = c.modifier,
	["@keyword.directive"] = c.modifier,
	["@keyword.directive.define"] = c.modifier,
	["@keyword.import"] = c.modifier,
	["@keyword.type"] = c.keyword,

	["@punctuation"] = c.fg,
	["@punctuation.delimiter"] = c.fg,
	["@punctuation.bracket"] = c.fg,
	["@punctuation.special"] = c.fg,
	["@tag"] = c.keyword,
	["@tag.builtin"] = c.keyword,
	["@tag.attribute"] = c.modifier,
	["@tag.delimiter"] = c.fg,

	["@markup.heading"] = c.keyword,
	["@markup.heading.1"] = c.keyword,
	["@markup.raw"] = c.string,
	["@markup.raw.block"] = c.string,
	["@markup.quote"] = c.dim,
	["@markup.list"] = c.dim,
	["@markup.list.checked"] = c.success,
	["@markup.list.unchecked"] = c.dim,
	["@markup.link.label"] = c.blue,
	["@diff.plus"] = c.success,
	["@diff.minus"] = c.error,
	["@diff.delta"] = c.blue,
}

for group, color in pairs(captures) do
	hi(group, { fg = color })
end

for level = 2, 6 do
	hi("@markup.heading." .. level, { fg = c.heading })
end

hi("@string.special.url", { fg = c.blue, underline = true })
hi("@markup.link", { fg = c.blue, underline = true })
hi("@markup.link.url", { fg = c.blue, underline = true })
hi("@markup.strong", { bold = true })
hi("@markup.italic", { italic = true })
hi("@markup.underline", { underline = true })
hi("@markup.strikethrough", { strikethrough = true })

-- ========================================================================== --
-- ==                        SEMANTIC TOKEN FALLBACKS                       == --
-- ========================================================================== --

local semantic = {
	type = c.type,
	class = c.type,
	struct = c.type,
	interface = c.type,
	enum = c.type,
	typeParameter = c.type,
	variable = c.identifier,
	parameter = c.identifier,
	property = c.identifier,
	enumMember = c.identifier,
	namespace = c.identifier,
	event = c.identifier,
	label = c.identifier,
	["function"] = c.blue,
	method = c.blue,
	macro = c.macro,
	decorator = c.modifier,
	modifier = c.modifier,
	keyword = c.keyword,
	operator = c.fg,
	boolean = c.fg,
	number = c.number,
	string = c.string,
	regexp = c.string,
	comment = c.comment,
}

for _, modifier in ipairs({
	"defaultLibrary",
	"readonly",
	"static",
	"async",
	"abstract",
	"declaration",
	"definition",
	"modification",
	"documentation",
}) do
	hi("@lsp.mod." .. modifier, {})
end

for token, color in pairs(semantic) do
	hi("@lsp.type." .. token, { fg = color })
	hi("@lsp.typemod." .. token .. ".documentation", { fg = c.comment })
end

for _, token in ipairs({ "type", "class", "struct", "interface", "enum", "typeParameter" }) do
	hi("@lsp.typemod." .. token .. ".defaultLibrary", { fg = c.type })
end

hi("@lsp.typemod.variable.defaultLibrary", { fg = c.number })
hi("@lsp.typemod.function.defaultLibrary", { fg = c.macro })
hi("@lsp.typemod.method.defaultLibrary", { fg = c.macro })
hi("@lsp.mod.deprecated", { strikethrough = true })

-- ========================================================================== --
-- ==                              DIAGNOSTICS                             == --
-- ========================================================================== --

local diagnostics = {
	Error = { fg = c.error, bg = c.error_bg },
	Warn = { fg = c.keyword, bg = c.warning_bg },
	Info = { fg = c.blue, bg = c.info_bg },
	Hint = { fg = c.cyan, bg = c.hint_bg },
	Ok = { fg = c.success, bg = "#26352C" },
}

for severity, style in pairs(diagnostics) do
	hi("Diagnostic" .. severity, { fg = style.fg })
	hi("DiagnosticSign" .. severity, { fg = style.fg, bg = c.bg })
	hi("DiagnosticFloating" .. severity, { fg = style.fg, bg = c.raised })
	hi("DiagnosticVirtualText" .. severity, { fg = style.fg, bg = style.bg })
	hi("DiagnosticVirtualLines" .. severity, { fg = style.fg })
	hi("DiagnosticUnderline" .. severity, { sp = style.fg, undercurl = true })
end

hi("DiagnosticUnnecessary", { undercurl = true, sp = c.subtle })
hi("DiagnosticDeprecated", { strikethrough = true })

-- ========================================================================== --
-- ==                         BUILTIN / COMMON GROUPS                       == --
-- ========================================================================== --

local links = {
	goFunction = "@function",
	goFunctionCall = "@function.call",
	goBuiltins = "@function.builtin",
	goType = "Type",
	goTypeName = "Type",
	goDeclaration = "Keyword",
	goSignedInts = "Type",
	goUnsignedInts = "Type",
	goFloats = "Type",
	goComplexes = "Type",
	goBoolean = "Boolean",
	goConstants = "Boolean",

	pythonFunction = "@function",
	pythonBuiltin = "@function.builtin",
	pythonEscape = "String",
	pythonDocString = "Comment",

	markdownH1 = "Title",
	markdownCode = "String",
	markdownCodeBlock = "String",
	markdownCodeDelimiter = "String",
	markdownUrl = "Underlined",
	markdownLinkText = "Underlined",

	GitSignsAdd = "Added",
	GitSignsChange = "Changed",
	GitSignsDelete = "Removed",
	GitSignsAddNr = "Added",
	GitSignsChangeNr = "Changed",
	GitSignsDeleteNr = "Removed",

	TelescopeNormal = "NormalFloat",
	TelescopeBorder = "FloatBorder",
	TelescopeSelection = "Visual",
	TelescopeMatching = "Keyword",
	CmpItemAbbr = "NormalFloat",
	CmpItemAbbrMatch = "Keyword",
	CmpItemAbbrMatchFuzzy = "Keyword",
	CmpItemKind = "Type",
	CmpItemMenu = "Comment",
	CmpItemAbbrDeprecated = "DiagnosticDeprecated",
}

for group, target in pairs(links) do
	hi(group, { link = target })
end

for level = 2, 6 do
	hi("markdownH" .. level, { fg = c.heading })
end

-- ========================================================================== --
-- ==                         PLUGIN INTEGRATIONS                           == --
-- ========================================================================== --

-- These are highlight definitions only. No plugin is loaded or configured.
-- The schedule reapplies plugin groups after the rest of init.lua has had a
-- chance to run plugin setup, preventing setup-time defaults from winning.

local plugin_hl = {
	-- mini.statusline: restrained, unboxed mode and information segments
	MiniStatuslineModeNormal = { fg = c.type, bg = "NONE" },
	MiniStatuslineModeInsert = { fg = c.cyan, bg = "NONE" },
	MiniStatuslineModeVisual = { fg = c.keyword, bg = "NONE" },
	MiniStatuslineModeReplace = { fg = c.error, bg = "NONE" },
	MiniStatuslineModeCommand = { fg = c.blue, bg = "NONE" },
	MiniStatuslineModeOther = { fg = c.dim, bg = "NONE" },
	MiniStatuslineDevinfo = { fg = c.dim, bg = "NONE" },
	MiniStatuslineFilename = { fg = c.fg, bg = "NONE" },
	MiniStatuslineFileinfo = { fg = c.dim, bg = "NONE" },
	MiniStatuslineLocation = { fg = c.dim, bg = "NONE" },
	MiniStatuslineSearch = { fg = c.keyword, bg = "NONE" },
	MiniStatuslineInactive = { fg = c.dim, bg = "NONE" },

	-- mini.clue
	MiniClueBorder = { fg = c.border, bg = c.raised },
	MiniClueTitle = { fg = c.keyword, bg = c.raised },
	MiniClueDescGroup = { fg = c.type },
	MiniClueDescSingle = { fg = c.ui },
	MiniClueNextKey = { fg = c.keyword },
	MiniClueNextKeyWithPostkeys = { fg = c.cyan },
	MiniClueSeparator = { fg = c.border },
	MiniClueValue = { fg = c.dim },

	-- mini.notify
	MiniNotifyBorder = { fg = c.border, bg = c.raised },
	MiniNotifyTitle = { fg = c.keyword, bg = c.raised },
	MiniNotifyLspProgress = { fg = c.blue, bg = c.raised },
	MiniNotifyNormal = { fg = c.ui, bg = c.raised },
	MiniNotifyError = { fg = c.error, bg = c.raised },
	MiniNotifyWarn = { fg = c.keyword, bg = c.raised },
	MiniNotifyInfo = { fg = c.blue, bg = c.raised },
	MiniNotifyDebug = { fg = c.dim, bg = c.raised },
	MiniNotifyTrace = { fg = c.cyan, bg = c.raised },
	MiniNotifyTime = { fg = c.dim, bg = c.raised },

	-- mini.completion
	MiniCompletionActiveParameter = { underline = true },

	-- mini.jump
	MiniJump = { fg = c.bg, bg = c.keyword },
	MiniJump2dSpot = { fg = c.bg, bg = c.keyword, bold = true },
	MiniJump2dSpotUnique = { fg = c.bg, bg = c.cyan, bold = true },

	-- mini.icons
	MiniIconsAzure = { fg = c.blue },
	MiniIconsBlue = { fg = c.blue },
	MiniIconsCyan = { fg = c.cyan },
	MiniIconsGreen = { fg = c.type },
	MiniIconsGrey = { fg = c.dim },
	MiniIconsOrange = { fg = c.keyword },
	MiniIconsPurple = { fg = c.string },
	MiniIconsRed = { fg = c.error },
	MiniIconsYellow = { fg = c.number },

	-- mini.pairs / mini.snippets / mini.surround
	MiniPairs = { fg = c.keyword },
	MiniPairsNoMatch = { fg = c.error },
	MiniSnippetsCurrent = { underline = true, sp = c.keyword },
	MiniSnippetsCurrentReplace = { underline = true, sp = c.cyan },
	MiniSnippetsFinal = { fg = c.success },
	MiniSurround = { fg = c.bg, bg = c.keyword },
	MiniSurroundActive = { fg = c.bg, bg = c.cyan },
	MiniSurroundUnmatched = { fg = c.error },

	-- oil.nvim
	OilDir = { fg = c.blue },
	OilDirIcon = { fg = c.subtle },
	OilDirHidden = { fg = c.dim },
	OilFile = { fg = c.fg },
	OilFileHidden = { fg = c.dim },
	OilHidden = { fg = c.dim },
	OilLink = { fg = c.cyan },
	OilLinkHidden = { fg = c.dim },
	OilLinkTarget = { fg = c.cyan },
	OilOrphanLink = { fg = c.error },
	OilOrphanLinkHidden = { fg = c.error },
	OilOrphanLinkTarget = { fg = c.error },
	OilSocket = { fg = c.macro },
	OilCreate = { fg = c.success },
	OilDelete = { fg = c.error },
	OilMove = { fg = c.keyword },
	OilCopy = { fg = c.blue },
	OilChange = { fg = c.keyword },
	OilRestore = { fg = c.success },
	OilPurge = { fg = c.error },
	OilEmpty = { fg = c.dim },

	-- trouble.nvim
	TroubleNormal = { fg = c.ui, bg = c.raised },
	TroubleNormalNC = { fg = c.ui, bg = c.raised },
	TroubleText = { fg = c.fg },
	TroubleCount = { fg = c.keyword },
	TroubleIndent = { fg = c.border },
	TroubleIndentFoldClosed = { fg = c.keyword },
	TroubleIndentFoldOpen = { fg = c.border },
	TroubleIndentLast = { fg = c.border },
	TroubleIndentMiddle = { fg = c.border },
	TroubleIndentTop = { fg = c.border },
	TroubleIndentWs = { fg = c.border },
	TroubleSource = { fg = c.dim },
	TroubleCode = { fg = c.subtle },
	TroubleFilename = { fg = c.blue },
	TroubleBasename = { fg = c.fg },
	TroubleDirectory = { fg = c.dim },
	TroublePos = { fg = c.dim },
	TroublePreview = { fg = c.fg, bg = c.selection },

	-- fzf-lua: floating windows and their preview panes
	FzfLuaNormal = { fg = c.ui, bg = c.raised },
	FzfLuaBorder = { fg = c.border, bg = c.raised },
	FzfLuaTitle = { fg = c.keyword, bg = c.raised },
	FzfLuaTitleFlags = { fg = c.dim, bg = c.raised },
	FzfLuaBackdrop = { bg = c.panel },
	FzfLuaHelpNormal = { fg = c.ui, bg = c.raised },
	FzfLuaHelpBorder = { fg = c.border, bg = c.raised },
	FzfLuaPreviewNormal = { fg = c.ui, bg = c.raised },
	FzfLuaPreviewBorder = { fg = c.border, bg = c.raised },
	FzfLuaPreviewTitle = { fg = c.keyword, bg = c.raised },
	FzfLuaCursor = { fg = c.bg, bg = c.keyword },
	FzfLuaCursorLine = { fg = c.fg, bg = c.selection },
	FzfLuaCursorLineNr = { fg = c.keyword, bg = c.selection },
	FzfLuaSearch = { fg = c.keyword, underline = true },
	FzfLuaScrollBorderEmpty = { fg = c.border, bg = c.raised },
	FzfLuaScrollBorderFull = { fg = c.keyword, bg = c.raised },
	FzfLuaHeaderBind = { fg = c.keyword },
	FzfLuaHeaderText = { fg = c.dim },
	FzfLuaPathColNr = { fg = c.dim },
	FzfLuaPathLineNr = { fg = c.subtle },
	FzfLuaBufName = { fg = c.fg },
	FzfLuaBufId = { fg = c.dim },
	FzfLuaBufNr = { fg = c.dim },
	FzfLuaBufLineNr = { fg = c.subtle },
	FzfLuaBufFlagCur = { fg = c.type },
	FzfLuaBufFlagAlt = { fg = c.dim },
	FzfLuaTabTitle = { fg = c.fg },
	FzfLuaTabMarker = { fg = c.keyword },
	FzfLuaDirIcon = { fg = c.blue },
	FzfLuaDirPart = { fg = c.dim },
	FzfLuaFilePart = { fg = c.fg },
	FzfLuaLivePrompt = { fg = c.keyword },
	FzfLuaLiveSym = { fg = c.blue },
	FzfLuaCmdEx = { fg = c.keyword },
	FzfLuaCmdBuf = { fg = c.success },
	FzfLuaCmdGlobal = { fg = c.blue },

	-- fzf-lua's embedded fzf interface
	FzfLuaFzfNormal = { fg = c.ui, bg = c.raised },
	FzfLuaFzfCursorLine = { fg = c.fg, bg = c.selection },
	FzfLuaFzfMatch = { fg = c.keyword, bold = true },
	FzfLuaFzfBorder = { fg = c.border, bg = c.raised },
	FzfLuaFzfScrollbar = { fg = c.border, bg = c.raised },
	FzfLuaFzfSeparator = { fg = c.border, bg = c.raised },
	FzfLuaFzfGutter = { fg = c.border, bg = c.raised },
	FzfLuaFzfHeader = { fg = c.dim, bg = c.raised },
	FzfLuaFzfInfo = { fg = c.dim, bg = c.raised },
	FzfLuaFzfPointer = { fg = c.keyword, bg = c.raised },
	FzfLuaFzfMarker = { fg = c.success, bg = c.raised },
	FzfLuaFzfSpinner = { fg = c.cyan, bg = c.raised },
	FzfLuaFzfPrompt = { fg = c.keyword, bg = c.raised },
	FzfLuaFzfQuery = { fg = c.fg, bg = c.raised },

	-- toggleterm.nvim
	ToggleTerm1 = { fg = c.ui, bg = c.raised },
	ToggleTerm1FloatBorder = { fg = c.border, bg = c.raised },

	-- zen-mode.nvim
	ZenMode = { fg = c.fg, bg = c.bg },
	ZenModeNormal = { fg = c.fg, bg = c.bg },

	-- orgmode
	OrgHeadline1 = { fg = c.keyword, bold = true },
	OrgHeadline2 = { fg = c.heading, bold = true },
	OrgHeadline3 = { fg = c.blue, bold = true },
	OrgHeadline4 = { fg = c.type, bold = true },
	OrgHeadline5 = { fg = c.dim, bold = true },
	OrgHeadline6 = { fg = c.dim },
	OrgCode = { fg = c.string },
	OrgVerbatim = { fg = c.string },
	OrgLink = { fg = c.blue, underline = true },
	OrgTodo = { fg = c.error, bold = true },
	OrgDone = { fg = c.success },
	OrgAgendaDate = { fg = c.blue },
	OrgAgendaDateToday = { fg = c.keyword, bold = true },
	OrgAgendaDateWeekday = { fg = c.ui },
	OrgAgendaDateWeekend = { fg = c.dim },
	OrgAgendaScheduled = { fg = c.type },
	OrgAgendaDeadline = { fg = c.keyword },
	OrgAgendaOverdue = { fg = c.error },
}

local function apply_plugin_highlights()
	for group, style in pairs(plugin_hl) do
		hi(group, style)
	end
end

apply_plugin_highlights()
vim.schedule(apply_plugin_highlights)

-- ========================================================================== --
-- ==                              ANSI COLOURS                             == --
-- ========================================================================== --

local ansi = {
	"#25282C",
	"#D49A91",
	"#A8CAA0",
	"#DDB08C",
	"#91ADC7",
	"#B8ACD4",
	"#91BEBB",
	"#E3DCD3",
	"#8295A3",
	"#E2ADA3",
	"#BEDBB6",
	"#E9C49D",
	"#ABC5DC",
	"#CEBEE7",
	"#ABD5D1",
	"#F0E9E1",
}

for index, color in ipairs(ansi) do
	vim.g["terminal_color_" .. (index - 1)] = color
end

-- ========================================================================== --
-- ==                       ASCII UI APPEARANCE                             == --
-- ========================================================================== --

-- Single-line borders and plain ASCII split/fold separators. These are visual
-- options only; they do not affect mappings, editing, or plugin behaviour.
vim.o.winborder = "+,-,+,|,+,-,+,|"
vim.opt.fillchars = {
	horiz = "-",
	horizup = "+",
	horizdown = "+",
	vert = "|",
	vertleft = "+",
	vertright = "+",
	verthoriz = "+",
	fold = ".",
	foldopen = "-",
	foldclose = "+",
	foldsep = "|",
	diff = "-",
	msgsep = "-",
	eob = " ",
}
