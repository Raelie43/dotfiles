vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end

vim.g.colors_name = "vellum"
vim.o.background = "light"

local c = {
	-- Low-Glare Linen / Kraft Paper Surfaces
	bg = "#D6CCB8",         -- Main canvas (dimmed warm linen)
    bg_nc = "#CFC4AE",      -- Slightly dimmed canvas for inactive splits
	panel = "#CCC0AA",      -- Floats, statusline, pmenu
	bg_alt = "#C4B79F",     -- CursorLine, subtle shading
	surface = "#B8AA90",    -- Hover, active headers, LspReference
	border = "#A3947A",     -- Splits, borders, subtle rules
	sel_bg = "#B2BEC7",     -- Soft slate-blue visual selection
	comment_bg = "#CBC0A8", -- Subtle warm highlight for comments

	-- Deep Warm Ink Neutrals
	fg = "#1E1C19",         -- Primary ink (~10.5:1 contrast)
	fg_bright = "#0F0E0C",  -- Maximum emphasis ink
	fg_dim = "#454038",     -- Punctuation, subtle delimiters
	muted = "#5E574C",      -- Line numbers, UI metadata (~4.6:1 contrast)

	-- High-Contrast UI Accents (Badges, Modes, Search, Diagnostics)
	accent = "#14495C",     -- Deep teal-blue (Normal mode, primary UI)
	cyan = "#0A5461",       -- Deep cerulean (Insert, info)
	signal = "#961D16",     -- Iron-oxide crimson (Errors, Replace)
	violet = "#492B73",     -- Deep plum (Visual mode, hints)
	amber = "#7D4700",      -- Burnt ochre (Warnings, Command mode)
	olive = "#295021",      -- Deep botanical green (Done, Ok)

	-- The 4 Alabaster Syntax Pigments (darkened for #D6CCB8)
	--    syn_def = "#7A1F24",    -- 1. Definitions (deep oxblood)
	-- syn_str = "#264B21",    -- 2. Strings (deep forest)
	-- syn_const = "#4F316E",  -- 3. Constants (muted plum)
	-- syn_comm = "#6E3C0A",   -- 4. Comments (burnt ochre)

    syn_def = "#0F0E0C",    -- 1. Definitions (pure bold ink)
	syn_str = "#264B21",    -- 2. Strings (deep forest)
	syn_const = "#6E3C0A",  -- 3. Constants (burnt ochre)
	syn_comm = "#5E574C",   -- 4. Comments (warm charcoal on comment_bg)

	-- Secondary UI Pigments (Git, Oil, Orgmode)
	steel = "#214654",
	amber_ui = "#6E3C0A",
	red_ui = "#8A2424",

	-- Muted Watercolor Diff Tints
	diff_add = "#C0CEB5",
	diff_change = "#BAC8D1",
	diff_delete = "#D6BCBD",
	diff_text = "#A1B8CC",
}

local set = vim.api.nvim_set_hl

local groups = {
	-- Core UI (also used by dir.lua, Undotree, and ui2)
	Normal = { fg = c.fg, bg = c.bg },
    -- Subtle inactive split dimming
	NormalNC = { fg = c.fg_dim, bg = c.bg_nc },
	NormalFloat = { fg = c.fg, bg = c.panel },
	FloatBorder = { fg = c.border, bg = c.panel },
	FloatTitle = { fg = c.bg, bg = c.accent, bold = true },
	FloatFooter = { fg = c.muted, bg = c.panel },
	-- High-contrast terracotta cursor (swap c.signal for c.fg_bright for pure ink)
	Cursor = { fg = c.bg, bg = c.signal },
	lCursor = { fg = c.bg, bg = c.signal },
	CursorIM = { fg = c.bg, bg = c.signal },
	TermCursor = { fg = c.bg, bg = c.signal },
	CursorLine = { bg = c.bg_alt },
	CursorColumn = { bg = c.bg_alt },
	ColorColumn = { bg = c.bg_alt },
	CursorLineNr = { fg = c.accent, bg = c.bg_alt, bold = true },
	CursorLineSign = { bg = c.bg_alt },
	CursorLineFold = { bg = c.bg_alt },
	LineNr = { fg = c.muted },
	SignColumn = { fg = c.muted, bg = c.bg },
	FoldColumn = { fg = c.muted, bg = c.bg },
	Folded = { fg = c.fg_dim, bg = c.bg_alt, italic = true },
	Conceal = { fg = c.muted },
	Visual = { bg = c.sel_bg },
	VisualNOS = { bg = c.sel_bg },
	Search = { fg = c.fg_bright, bg = "#EBD399", bold = true },
	IncSearch = { fg = c.bg, bg = c.accent, bold = true },
	CurSearch = { fg = c.bg, bg = c.signal, bold = true },
	Substitute = { fg = c.bg, bg = c.signal, bold = true },
	MatchParen = { fg = c.fg_bright, bg = c.surface, bold = true, underline = true },
	WinSeparator = { fg = c.border },
	EndOfBuffer = { fg = c.bg },
	NonText = { fg = c.border },
	Whitespace = { fg = c.surface },
	SpecialKey = { fg = c.border },
	Directory = { fg = c.syn_def, bold = true },
	Title = { fg = c.accent, bold = true },
	Question = { fg = c.cyan },
	MoreMsg = { fg = c.olive },
	ModeMsg = { fg = c.accent, bold = true },
	MsgArea = { fg = c.fg, bg = c.bg },
	MsgSeparator = { fg = c.border, bg = c.panel },
	WarningMsg = { fg = c.amber, bold = true },
	ErrorMsg = { fg = c.signal, bold = true },

	-- Statusline, Winbar & Tabline
	StatusLine = { fg = c.fg, bg = c.panel },
	StatusLineNC = { fg = c.muted, bg = c.bg_alt },
	StatusLineTerm = { fg = c.fg, bg = c.panel },
	StatusLineTermNC = { fg = c.muted, bg = c.bg_alt },
	WinBar = { fg = c.fg_bright, bg = c.bg, bold = true },
	WinBarNC = { fg = c.muted, bg = c.bg },
	TabLine = { fg = c.muted, bg = c.bg_alt },
	TabLineSel = { fg = c.bg, bg = c.accent, bold = true },
	TabLineFill = { bg = c.bg_alt },

	-- Native Completion (0.12+ autocomplete) & Wildmenu
	Pmenu = { fg = c.fg, bg = c.panel },
	PmenuSel = { fg = c.bg, bg = c.accent, bold = true },
	PmenuKind = { fg = c.steel, bg = c.panel },
	PmenuKindSel = { fg = c.bg, bg = c.accent, bold = true },
	PmenuExtra = { fg = c.muted, bg = c.panel },
	PmenuExtraSel = { fg = c.bg, bg = c.accent },
	PmenuSbar = { bg = c.bg_alt },
	PmenuThumb = { bg = c.border },
	PmenuMatch = { fg = c.syn_def, bold = true },
	PmenuMatchSel = { fg = c.bg, bg = c.accent, bold = true, underline = true },
	WildMenu = { fg = c.bg, bg = c.accent, bold = true },

	-- Quickfix
	QuickFixLine = { fg = c.fg_bright, bg = c.sel_bg, bold = true },
	qfFileName = { fg = c.syn_def, bold = true },
	qfLineNr = { fg = c.amber_ui },
	qfSeparator = { fg = c.muted },
	qfError = { fg = c.signal, bold = true },
	qfWarning = { fg = c.amber, bold = true },
	qfInfo = { fg = c.cyan },
	qfNote = { fg = c.olive },

	-- Native Diagnostics & LSP UI
	DiagnosticError = { fg = c.signal },
	DiagnosticWarn = { fg = c.amber },
	DiagnosticInfo = { fg = c.cyan },
	DiagnosticHint = { fg = c.syn_const },
	DiagnosticOk = { fg = c.olive },
	DiagnosticSignError = { fg = c.signal, bg = c.bg },
	DiagnosticSignWarn = { fg = c.amber, bg = c.bg },
	DiagnosticSignInfo = { fg = c.cyan, bg = c.bg },
	DiagnosticSignHint = { fg = c.syn_const, bg = c.bg },
	DiagnosticSignOk = { fg = c.olive, bg = c.bg },
	DiagnosticFloatingError = { fg = c.signal, bg = c.panel },
	DiagnosticFloatingWarn = { fg = c.amber, bg = c.panel },
	DiagnosticFloatingInfo = { fg = c.cyan, bg = c.panel },
	DiagnosticFloatingHint = { fg = c.syn_const, bg = c.panel },
	DiagnosticFloatingOk = { fg = c.olive, bg = c.panel },
	DiagnosticUnderlineError = { sp = c.signal, undercurl = true },
	DiagnosticUnderlineWarn = { sp = c.amber, undercurl = true },
	DiagnosticUnderlineInfo = { sp = c.cyan, undercurl = true },
	DiagnosticUnderlineHint = { sp = c.syn_const, undercurl = true },
	LspReferenceText = { bg = c.surface },
	LspReferenceRead = { bg = c.surface },
	LspReferenceWrite = { bg = c.sel_bg, bold = true },
	LspSignatureActiveParameter = { fg = c.bg, bg = c.cyan, bold = true },
	LspInlayHint = { fg = c.muted, bg = c.bg_alt, italic = true },
	LspCodeLens = { fg = c.muted, italic = true },
	LspCodeLensSeparator = { fg = c.border },

	-- Oil.nvim
	OilDir = { fg = c.syn_def, bold = true },
	OilDirIcon = { fg = c.syn_def },
	OilFile = { fg = c.fg },
	OilLink = { fg = c.syn_const, italic = true },
	OilLinkTarget = { fg = c.muted },
	OilOrphanLink = { fg = c.signal, underline = true },
	OilOrphanLinkTarget = { fg = c.red_ui },
	OilCreate = { fg = c.syn_str, bold = true },
	OilDelete = { fg = c.red_ui, bold = true },
	OilMove = { fg = c.amber_ui, bold = true },
	OilCopy = { fg = c.syn_def, bold = true },
	OilChange = { fg = c.syn_const, bold = true },
	OilRestore = { fg = c.steel },
	OilHidden = { fg = c.muted },
	OilSize = { fg = c.amber_ui },
	OilMtime = { fg = c.muted },
	OilPermissionRead = { fg = c.amber_ui },
	OilPermissionWrite = { fg = c.red_ui },
	OilPermissionExecute = { fg = c.syn_str },
	OilPermissionNone = { fg = c.muted },

	-- Neogit
	NeogitBranch = { fg = c.olive, bold = true },
	NeogitRemote = { fg = c.syn_def, bold = true },
	NeogitTagName = { fg = c.amber_ui, bold = true },
	NeogitTagDistance = { fg = c.muted },
	NeogitStash = { fg = c.syn_const },
	NeogitObjectId = { fg = c.muted },
	NeogitFilePath = { fg = c.syn_def },
	NeogitSectionHeader = { fg = c.accent, bold = true },
	NeogitHunkHeader = { fg = c.fg_dim, bg = c.bg_alt },
	NeogitHunkHeaderHighlight = { fg = c.fg_bright, bg = c.surface, bold = true },
	NeogitDiffContext = { fg = c.fg_dim, bg = c.bg },
	NeogitDiffContextHighlight = { fg = c.fg, bg = c.bg_alt },
	NeogitDiffAdd = { fg = c.syn_str, bg = c.diff_add },
	NeogitDiffAddHighlight = { fg = c.olive, bg = c.diff_add, bold = true },
	NeogitDiffDelete = { fg = c.red_ui, bg = c.diff_delete },
	NeogitDiffDeleteHighlight = { fg = c.signal, bg = c.diff_delete, bold = true },
	NeogitDiffHeader = { fg = c.steel, bg = c.panel, bold = true },
	NeogitDiffHeaderHighlight = { fg = c.fg_bright, bg = c.surface, bold = true },
	NeogitCommitViewHeader = { fg = c.bg, bg = c.cyan, bold = true },
	NeogitChangeAdded = { fg = c.syn_str, bold = true },
	NeogitChangeModified = { fg = c.syn_def, bold = true },
	NeogitChangeDeleted = { fg = c.red_ui, bold = true },
	NeogitChangeRenamed = { fg = c.syn_const, bold = true },
	NeogitChangeCopied = { fg = c.steel, bold = true },
	NeogitChangeUpdated = { fg = c.amber_ui, bold = true },
	NeogitChangeUnmerged = { fg = c.signal, bold = true },
	NeogitChangeNewFile = { fg = c.syn_str, bold = true },
	NeogitPopupSectionTitle = { fg = c.accent, bold = true },
	NeogitPopupActionKey = { fg = c.cyan, bold = true },
	NeogitPopupSwitchKey = { fg = c.amber, bold = true },
	NeogitPopupOptionKey = { fg = c.syn_const, bold = true },
	NeogitPopupConfigKey = { fg = c.steel, bold = true },
	NeogitPopupBold = { bold = true },
	NeogitGraphRed = { fg = c.red_ui },
	NeogitGraphGreen = { fg = c.syn_str },
	NeogitGraphYellow = { fg = c.amber_ui },
	NeogitGraphBlue = { fg = c.steel },
	NeogitGraphPurple = { fg = c.syn_const },
	NeogitGraphCyan = { fg = c.syn_def },
	NeogitGraphWhite = { fg = c.fg_bright },
	NeogitGraphGray = { fg = c.muted },

	-- Mini.nvim (icons, statusline, pick, jump, surround, diff)
	MiniIconsAzure = { fg = c.steel },
	MiniIconsBlue = { fg = c.syn_def },
	MiniIconsCyan = { fg = c.cyan },
	MiniIconsGreen = { fg = c.syn_str },
	MiniIconsGrey = { fg = c.muted },
	MiniIconsOrange = { fg = c.amber_ui },
	MiniIconsPurple = { fg = c.syn_const },
	MiniIconsRed = { fg = c.red_ui },
	MiniIconsYellow = { fg = c.amber },

	MiniStatuslineModeNormal = { fg = c.bg, bg = c.accent, bold = true },
	MiniStatuslineModeInsert = { fg = c.bg, bg = c.olive, bold = true },
	MiniStatuslineModeVisual = { fg = c.bg, bg = c.violet, bold = true },
	MiniStatuslineModeReplace = { fg = c.bg, bg = c.signal, bold = true },
	MiniStatuslineModeCommand = { fg = c.bg, bg = c.amber, bold = true },
	MiniStatuslineModeOther = { fg = c.bg, bg = c.steel, bold = true },
	MiniStatuslineDevinfo = { fg = c.syn_def, bg = c.surface, bold = true },
	MiniStatuslineFilename = { fg = c.fg, bg = c.panel },
	MiniStatuslineFileinfo = { fg = c.fg_dim, bg = c.surface },
	MiniStatuslineInactive = { fg = c.muted, bg = c.bg_alt },

	MiniPickNormal = { fg = c.fg, bg = c.panel },
	MiniPickBorder = { fg = c.border, bg = c.panel },
	MiniPickBorderBusy = { fg = c.amber, bg = c.panel },
	MiniPickBorderText = { fg = c.bg, bg = c.accent, bold = true },
	MiniPickHeader = { fg = c.accent, bg = c.panel, bold = true },
	MiniPickPrompt = { fg = c.fg_bright, bg = c.bg_alt, bold = true },
	MiniPickPromptPrefix = { fg = c.accent, bg = c.bg_alt, bold = true },
	MiniPickPromptCaret = { fg = c.accent, bg = c.bg_alt },
	MiniPickMatchCurrent = { fg = c.fg_bright, bg = c.sel_bg, bold = true },
	MiniPickMatchMarked = { fg = c.bg, bg = c.amber, bold = true },
	MiniPickMatchRanges = { fg = c.signal, bold = true },
	MiniPickPreviewLine = { bg = c.sel_bg },
	MiniPickPreviewRegion = { bg = c.surface },
	MiniPickIconDirectory = { fg = c.syn_def },
	MiniPickIconFile = { fg = c.fg_dim },

	MiniJump = { fg = c.bg, bg = c.signal, bold = true },
	MiniSurround = { fg = c.bg, bg = c.cyan, bold = true },

	MiniDiffSignAdd = { fg = c.syn_str, bg = c.bg },
	MiniDiffSignChange = { fg = c.syn_def, bg = c.bg },
	MiniDiffSignDelete = { fg = c.signal, bg = c.bg },
	MiniDiffOverAdd = { bg = c.diff_add },
	MiniDiffOverChange = { bg = c.diff_change },
	MiniDiffOverContext = { bg = c.bg_alt },
	MiniDiffOverDelete = { fg = c.red_ui, bg = c.diff_delete },

	-- Orgmode
	["@org.headline.level1"] = { fg = c.accent, bold = true },
	["@org.headline.level2"] = { fg = c.syn_def, bold = true },
	["@org.headline.level3"] = { fg = c.syn_const, bold = true },
	["@org.headline.level4"] = { fg = c.amber_ui, bold = true },
	["@org.headline.level5"] = { fg = c.fg_bright, bold = true },
	["@org.headline.level6"] = { fg = c.fg_dim, bold = true },
	["@org.keyword.todo"] = { fg = c.bg, bg = c.signal, bold = true },
	["@org.keyword.done"] = { fg = c.bg, bg = c.olive, bold = true },
	["@org.timestamp.active"] = { fg = c.syn_def },
	["@org.timestamp.inactive"] = { fg = c.muted },
	["@org.tag"] = { fg = c.amber_ui, bold = true },
	["@org.bullet"] = { fg = c.accent },
	["@org.code"] = { fg = c.syn_str, bg = c.bg_alt },
	["@org.verbatim"] = { fg = c.syn_def, bg = c.bg_alt },
	["@org.drawer"] = { fg = c.muted },
	["@org.agenda.scheduled"] = { fg = c.syn_def },
	["@org.agenda.deadline"] = { fg = c.signal, bold = true },
	["@org.agenda.day"] = { fg = c.accent, bold = true },

	-- =======================================================================
	-- Standard Syntax (Alabaster: Strings, Constants, Comments, Definitions)
	-- =======================================================================
	Comment = { fg = c.syn_comm, bg = c.comment_bg },
	SpecialComment = { fg = c.syn_comm, bg = c.comment_bg, bold = true },

	String = { fg = c.syn_str },
	Character = { fg = c.syn_str },

	Constant = { fg = c.syn_const },
	Number = { fg = c.syn_const },
	Boolean = { fg = c.syn_const },
	Float = { fg = c.syn_const },

	Function = { fg = c.syn_def },

	-- Everything else stays in calm primary/dim ink
	Identifier = { fg = c.fg },
	Statement = { fg = c.fg },
	Conditional = { fg = c.fg },
	Repeat = { fg = c.fg },
	Label = { fg = c.fg },
	Operator = { fg = c.fg_dim },
	Keyword = { fg = c.fg },
	Exception = { fg = c.fg },
	PreProc = { fg = c.fg },
	Include = { fg = c.fg },
	Define = { fg = c.fg },
	Macro = { fg = c.fg },
	PreCondit = { fg = c.fg },
	Type = { fg = c.fg },
	StorageClass = { fg = c.fg },
	Structure = { fg = c.fg },
	Typedef = { fg = c.fg },
	Special = { fg = c.fg },
	SpecialChar = { fg = c.syn_const },
	Tag = { fg = c.syn_def },
	Delimiter = { fg = c.fg_dim },
	Debug = { fg = c.signal },
	Underlined = { underline = true },
	Ignore = { fg = c.muted },
	Error = { fg = c.bg, bg = c.signal, bold = true },
	Todo = { fg = c.bg, bg = c.amber, bold = true },

	-- =======================================================================
	-- Treesitter (Strict 4-Category Alabaster Mapping)
	-- =======================================================================
	-- 1. Definitions
	["@function"] = { fg = c.syn_def, bold = true },
	["@function.method"] = { fg = c.syn_def, bold = true },
	["@type.definition"] = { fg = c.syn_def, bold = true },
	["@module"] = { fg = c.fg },

	-- 2. Strings
	["@string"] = { fg = c.syn_str },
    ["@string.special"] = { fg = c.syn_str },
	["@string.special.symbol"] = { fg = c.syn_const }, -- Elixir atoms, Clojure keywords
	["@string.documentation"] = { fg = c.syn_comm, bg = c.comment_bg },
	["@character.printf"] = { fg = c.syn_const, bold = true },
	["@constant.builtin"] = { fg = c.syn_const }, -- nil, true, false
	["@string.regexp"] = { fg = c.syn_str },
	["@string.escape"] = { fg = c.syn_const },
	["@string.special.url"] = { fg = c.syn_def, underline = true },

	-- 3. Constants
	["@constant"] = { fg = c.syn_const },
	["@constant.builtin"] = { fg = c.syn_const },
	["@constant.macro"] = { fg = c.syn_const },
	["@number"] = { fg = c.syn_const },
	["@boolean"] = { fg = c.syn_const },

	-- 4. Comments
	["@comment"] = { fg = c.syn_comm, bg = c.comment_bg },
	["@comment.documentation"] = { fg = c.syn_comm, bg = c.comment_bg },
	["@comment.todo"] = { fg = c.bg, bg = c.amber, bold = true },
	["@comment.error"] = { fg = c.bg, bg = c.signal, bold = true },
	["@comment.warning"] = { fg = c.bg, bg = c.amber, bold = true },
	["@comment.note"] = { fg = c.bg, bg = c.cyan, bold = true },

	-- Unhighlighted (Plain Ink)
	["@variable"] = { fg = c.fg },
	["@variable.builtin"] = { fg = c.fg },
	["@variable.parameter"] = { fg = c.fg },
	["@variable.member"] = { fg = c.fg },
	["@property"] = { fg = c.fg },
	["@function.builtin"] = { fg = c.fg },
	["@function.call"] = { fg = c.fg },
	["@function.method.call"] = { fg = c.fg },
	["@constructor"] = { fg = c.fg },
	["@keyword"] = { fg = c.fg },
	["@keyword.return"] = { fg = c.fg },
	["@keyword.operator"] = { fg = c.fg },
	["@keyword.function"] = { fg = c.fg },
	["@keyword.type"] = { fg = c.fg },
	["@keyword.import"] = { fg = c.fg },
	["@keyword.directive"] = { fg = c.fg },
	["@type"] = { fg = c.fg },
	["@type.builtin"] = { fg = c.fg },
	["@type.qualifier"] = { fg = c.fg },
	["@attribute"] = { fg = c.fg_dim },
	["@punctuation.delimiter"] = { fg = c.fg_dim },
	["@punctuation.bracket"] = { fg = c.fg_dim },
	["@punctuation.special"] = { fg = c.fg_dim },

	-- HTML / Markup
	["@markup.heading"] = { fg = c.accent, bold = true },
	["@markup.heading.1"] = { fg = c.accent, bold = true },
	["@markup.heading.2"] = { fg = c.syn_def, bold = true },
	["@markup.heading.3"] = { fg = c.syn_const, bold = true },
	["@markup.heading.4"] = { fg = c.steel, bold = true },
	["@markup.heading.5"] = { fg = c.fg_bright, bold = true },
	["@markup.heading.6"] = { fg = c.fg_dim, bold = true },
	["@markup.strong"] = { bold = true },
	["@markup.italic"] = { italic = true },
	["@markup.strikethrough"] = { strikethrough = true },
	["@markup.raw"] = { fg = c.syn_str, bg = c.bg_alt },
	["@markup.raw.block"] = { fg = c.syn_str },
	["@markup.quote"] = { fg = c.fg_dim, italic = true },
	["@markup.link"] = { fg = c.syn_def, underline = true },
	["@markup.list"] = { fg = c.syn_def },
	["@markup.list.checked"] = { fg = c.syn_str, bold = true },
	["@markup.list.unchecked"] = { fg = c.red_ui, bold = true },
	["@tag"] = { fg = c.syn_def },
	["@tag.attribute"] = { fg = c.fg },
	["@tag.delimiter"] = { fg = c.fg_dim },

	-- LSP Semantic Tokens (Keep calls/usages plain, highlight declarations)
	["@lsp.type.comment"] = {},
	["@lsp.type.variable"] = {},
	["@lsp.type.function"] = {},
	["@lsp.type.method"] = {},
	["@lsp.type.macro"] = {},
	["@lsp.type.namespace"] = {},
	["@lsp.type.parameter"] = {},
	["@lsp.type.property"] = {},
	["@lsp.type.struct"] = {},
	["@lsp.type.type"] = {},
	["@lsp.type.typeParameter"] = {},
	["@lsp.type.enum"] = {},
	["@lsp.type.enumMember"] = { link = "@constant" },
	["@lsp.mod.deprecated"] = { strikethrough = true },
	["@lsp.typemod.function.declaration"] = { link = "@function" },
	["@lsp.typemod.function.definition"] = { link = "@function" },
	["@lsp.typemod.method.declaration"] = { link = "@function.method" },
	["@lsp.typemod.method.definition"] = { link = "@function.method" },
	["@lsp.typemod.type.declaration"] = { link = "@type.definition" },
	["@lsp.typemod.struct.declaration"] = { link = "@type.definition" },
	["@lsp.typemod.enum.declaration"] = { link = "@type.definition" },

	-- Diff, Git & Native Spelling
	DiffAdd = { bg = c.diff_add },
	DiffChange = { bg = c.diff_change },
	DiffDelete = { fg = c.red_ui, bg = c.diff_delete },
	DiffText = { bg = c.diff_text, bold = true },
	Added = { fg = c.syn_str },
	Changed = { fg = c.syn_def },
	Removed = { fg = c.red_ui },
	SpellBad = { sp = c.signal, undercurl = true },
	SpellCap = { sp = c.amber, undercurl = true },
	SpellLocal = { sp = c.cyan, undercurl = true },
	SpellRare = { sp = c.syn_const, undercurl = true },
}

for group, opts in pairs(groups) do
	set(0, group, opts)
end

-- Embedded Terminal ANSI Palette
local ansi = {
	c.fg,        -- 0: black
	c.signal,    -- 1: red
	c.syn_str,   -- 2: green
	c.amber_ui,  -- 3: yellow
	c.syn_def,   -- 4: blue
	c.syn_const, -- 5: magenta
	c.cyan,      -- 6: cyan
	c.bg_alt,    -- 7: white
	c.muted,     -- 8: bright black
	c.red_ui,    -- 9: bright red
	c.olive,     -- 10: bright green
	c.amber,     -- 11: bright yellow
	c.steel,     -- 12: bright blue
	c.violet,    -- 13: bright magenta
	c.accent,    -- 14: bright cyan
	c.fg_bright, -- 15: bright white
}
for i, hex in ipairs(ansi) do
	vim.g["terminal_color_" .. (i - 1)] = hex
end
