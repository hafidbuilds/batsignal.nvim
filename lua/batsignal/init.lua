return function(variant)
	local c = require("batsignal.palettes")[variant]
	-- Changing background must not reload the previously selected colorscheme.
	vim.g.colors_name = nil
	vim.o.background = variant
	vim.cmd("hi clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end
	vim.g.colors_name = variant == "dark" and "batsignal" or "batsignal-light"

	local function hi(group, opts)
		if type(opts) == "string" then
			vim.api.nvim_set_hl(0, group, { link = opts })
			return
		end
		vim.api.nvim_set_hl(0, group, opts)
	end

	-- UI
	hi("Normal", { fg = c.fg, bg = c.bg })
	hi("NormalNC", { fg = c.fg, bg = c.bg })
	hi("NormalFloat", { fg = c.fg, bg = c.bg_popup })
	hi("FloatBorder", { fg = c.border, bg = c.bg_popup })
	hi("FloatTitle", { fg = c.fg_alt, bg = c.bg_popup, bold = true })
	hi("ColorColumn", { bg = c.color_column })
	hi("Cursor", { reverse = true })
	hi("CursorLine", { bg = c.cursorline })
	hi("CursorColumn", { bg = c.cursorline })
	hi("CursorLineNr", { fg = c.cursorline_nr, bold = true })
	hi("LineNr", { fg = c.fg_gutter })
	hi("SignColumn", { fg = c.fg_gutter, bg = c.bg })
	hi("FoldColumn", { fg = c.fg_gutter, bg = c.bg })
	hi("Folded", { fg = c.folded_fg, bg = c.folded_bg })
	hi("VertSplit", { fg = c.border })
	hi("WinSeparator", { fg = c.border })
	hi("StatusLine", { fg = c.status_fg, bg = c.bg_status })
	hi("StatusLineNC", { fg = c.status_nc, bg = c.bg_status })
	hi("TabLine", { fg = c.tab_fg, bg = c.tab_bg })
	hi("TabLineSel", { fg = c.tab_sel_fg, bg = c.tab_sel_bg, bold = true })
	hi("TabLineFill", { bg = c.tab_bg })
	hi("Pmenu", { fg = c.fg, bg = c.bg_popup })
	hi("PmenuSel", { fg = c.variable, bg = c.pmenu_sel, bold = true })
	hi("PmenuSbar", { bg = c.pmenu_sbar })
	hi("PmenuThumb", { bg = c.pmenu_thumb })
	hi("WildMenu", { bg = c.bg_visual })
	hi("Visual", { bg = c.bg_visual })
	hi("VisualNOS", { bg = c.bg_visual })
	hi("Search", { fg = c.search_fg, bg = c.bg_search, bold = true })
	hi("IncSearch", { fg = c.incsearch_fg, bg = c.incsearch_bg, bold = true })
	hi("CurSearch", "IncSearch")
	hi("MatchParen", { fg = c.fg, bg = c.match_bg, bold = true })
	hi("Directory", { fg = c.fg_alt })
	hi("Title", { fg = c.fg_alt, bold = true })
	hi("NonText", { fg = c.nontext })
	hi("EndOfBuffer", { fg = c.bg })
	hi("Whitespace", { fg = c.whitespace })
	hi("SpecialKey", { fg = c.fg_gutter })
	hi("Conceal", { fg = c.fg_dim })
	hi("Question", { fg = c.fg_alt, bold = true })
	hi("ErrorMsg", { fg = c.error })
	hi("WarningMsg", { fg = c.warning })
	hi("MoreMsg", { fg = c.fg_alt })
	hi("ModeMsg", { fg = c.fg_alt, bold = true })
	hi("QuickFixLine", { bg = c.bg_visual, bold = true })
	hi("DiffAdd", { bg = c.diff_add })
	hi("DiffChange", { bg = c.diff_change })
	hi("DiffDelete", { bg = c.diff_delete })
	hi("DiffText", { bg = c.diff_text })

	-- Syntax
	hi("Comment", { fg = c.comment })
	hi("Constant", { fg = c.constant })
	hi("String", { fg = c.string })
	hi("Character", { fg = c.string })
	hi("Number", { fg = c.number })
	hi("Boolean", { fg = c.number })
	hi("Float", { fg = c.number })
	hi("Identifier", { fg = c.variable })
	hi("Function", { fg = c.func })
	hi("Statement", { fg = c.keyword })
	hi("Keyword", { fg = c.keyword })
	hi("Conditional", { fg = c.keyword })
	hi("Repeat", { fg = c.keyword })
	hi("Exception", { fg = c.keyword })
	hi("Label", { fg = c.type })
	hi("Operator", { fg = c.special })
	hi("PreProc", { fg = c.preproc })
	hi("Include", { fg = c.preproc })
	hi("Define", { fg = c.preproc })
	hi("Macro", { fg = c.preproc })
	hi("Type", { fg = c.type })
	hi("StorageClass", { fg = c.preproc })
	hi("Structure", { fg = c.type })
	hi("Typedef", { fg = c.type })
	hi("Special", { fg = c.special })
	hi("SpecialChar", { fg = c.special })
	hi("Tag", { fg = c.tag })
	hi("Delimiter", { fg = c.special })
	hi("SpecialComment", { fg = c.comment })
	hi("Debug", { fg = c.warning })
	hi("Todo", { fg = c.bg, bg = c.warning, bold = true })
	hi("Underlined", { underline = true })
	hi("Ignore", { fg = c.bg })
	hi("Error", { fg = c.error })

	-- Spell
	hi("SpellBad", { sp = c.error, undercurl = true })
	hi("SpellCap", { sp = c.warning, undercurl = true })
	hi("SpellLocal", { sp = c.info, undercurl = true })
	hi("SpellRare", { sp = c.hint, undercurl = true })

	-- LSP & diagnostics
	hi("LspReferenceText", { bg = c.bg_highlight })
	hi("LspReferenceRead", { bg = c.bg_highlight })
	hi("LspReferenceWrite", { bg = c.bg_highlight })
	hi("LspSignatureActiveParameter", { bg = c.bg_visual, bold = true })
	hi("LspInlayHint", { fg = c.fg_dim, bg = c.bg_alt })
	hi("DiagnosticError", { fg = c.error })
	hi("DiagnosticWarn", { fg = c.warning })
	hi("DiagnosticInfo", { fg = c.info })
	hi("DiagnosticHint", { fg = c.hint })
	hi("DiagnosticOk", { fg = c.string })
	hi("DiagnosticVirtualTextError", { fg = c.error, bg = c.bg_highlight })
	hi("DiagnosticVirtualTextWarn", { fg = c.warning, bg = c.bg_highlight })
	hi("DiagnosticVirtualTextInfo", { fg = c.info, bg = c.bg_highlight })
	hi("DiagnosticVirtualTextHint", { fg = c.hint, bg = c.bg_highlight })
	hi("DiagnosticUnderlineError", { undercurl = true, sp = c.error })
	hi("DiagnosticUnderlineWarn", { undercurl = true, sp = c.warning })
	hi("DiagnosticUnderlineInfo", { undercurl = true, sp = c.info })
	hi("DiagnosticUnderlineHint", { undercurl = true, sp = c.hint })

	-- Treesitter
	hi("@annotation", "PreProc")
	hi("@attribute", "PreProc")
	hi("@boolean", "Boolean")
	hi("@character", "Character")
	hi("@comment", "Comment")
	hi("@comment.error", { fg = c.error })
	hi("@comment.warning", { fg = c.warning })
	hi("@comment.hint", { fg = c.hint })
	hi("@comment.info", { fg = c.info })
	hi("@comment.todo", "Todo")
	hi("@constant", "Constant")
	hi("@constant.builtin", "Constant")
	hi("@constant.macro", "Define")
	hi("@constructor", { fg = c.fg_alt })
	hi("@diff.delta", "DiffChange")
	hi("@diff.minus", "DiffDelete")
	hi("@diff.plus", "DiffAdd")
	hi("@function", "Function")
	hi("@function.builtin", "Special")
	hi("@function.macro", "Macro")
	hi("@function.method", "Function")
	hi("@keyword", "Keyword")
	hi("@keyword.conditional", "Conditional")
	hi("@keyword.directive", "PreProc")
	hi("@keyword.exception", "Exception")
	hi("@keyword.function", "Keyword")
	hi("@keyword.import", "Include")
	hi("@keyword.operator", "Operator")
	hi("@keyword.repeat", "Repeat")
	hi("@keyword.return", "Keyword")
	hi("@label", "Label")
	hi("@markup", "Normal")
	hi("@markup.heading", "Title")
	hi("@markup.strong", { bold = true })
	hi("@markup.italic", { italic = true })
	hi("@markup.underline", { underline = true })
	hi("@markup.link", "Underlined")
	hi("@markup.list", { fg = c.fg_alt })
	hi("@markup.raw", "String")
	hi("@module", "Include")
	hi("@namespace", "Include")
	hi("@number", "Number")
	hi("@operator", "Operator")
	hi("@property", { fg = c.fg })
	hi("@punctuation.bracket", "Delimiter")
	hi("@punctuation.delimiter", "Delimiter")
	hi("@punctuation.special", "Delimiter")
	hi("@string", "String")
	hi("@string.escape", "SpecialChar")
	hi("@string.regexp", "String")
	hi("@tag", "Tag")
	hi("@tag.builtin", "@tag")
	hi("@tag.attribute", { fg = c.fg_alt })
	hi("@tag.delimiter", { fg = c.fg_alt })
	hi("@type", "Type")
	hi("@type.builtin", "Type")
	hi("@type.definition", "Typedef")
	hi("@variable", "Identifier")
	hi("@variable.builtin", "Identifier")
	hi("@variable.member", { fg = c.fg })
	hi("@variable.parameter", { fg = c.fg })

	-- LSP semantic tokens
	hi("@lsp.type.boolean", "@boolean")
	hi("@lsp.type.builtinType", "@type.builtin")
	hi("@lsp.type.comment", "@comment")
	hi("@lsp.type.decorator", "@attribute")
	hi("@lsp.type.enum", "@type")
	hi("@lsp.type.enumMember", "@constant")
	hi("@lsp.type.interface", "@type")
	hi("@lsp.type.keyword", "@keyword")
	hi("@lsp.type.namespace", "@module")
	hi("@lsp.type.number", "@number")
	hi("@lsp.type.operator", "@operator")
	hi("@lsp.type.parameter", "@variable.parameter")
	hi("@lsp.type.property", "@property")
	hi("@lsp.type.string", "@string")
	hi("@lsp.type.typeAlias", "@type.definition")
	hi("@lsp.type.variable", "@variable")
	hi("@lsp.type.struct", "@type")
	hi("@lsp.typemod.variable.static", "@constant")

	-- LSP kinds (and cmp kinds)
	local lsp_kinds = {
		Array = "@punctuation.bracket",
		Boolean = "@boolean",
		Class = "@type",
		Color = "Special",
		Constant = "@constant",
		Constructor = "@constructor",
		Enum = "@lsp.type.enum",
		EnumMember = "@lsp.type.enumMember",
		Event = "Special",
		Field = "@variable.member",
		File = "Normal",
		Folder = "Directory",
		Function = "@function",
		Interface = "@lsp.type.interface",
		Key = "@variable.member",
		Keyword = "@lsp.type.keyword",
		Method = "@function.method",
		Module = "@module",
		Namespace = "@module",
		Null = "@constant",
		Number = "@number",
		Object = "@constant",
		Operator = "@operator",
		Package = "@module",
		Property = "@property",
		Reference = "@markup.link",
		Snippet = "Conceal",
		String = "@string",
		Struct = "@lsp.type.struct",
		Text = "@markup",
		TypeParameter = "@type",
		Variable = "@variable",
		Value = "@string",
	}

	for kind, link in pairs(lsp_kinds) do
		hi("LspKind" .. kind, link)
		hi("CmpItemKind" .. kind, "LspKind" .. kind)
	end

	-- Plugins
	hi("CmpDocumentation", { fg = c.fg, bg = c.bg_popup })
	hi("CmpDocumentationBorder", { fg = c.border, bg = c.bg_popup })
	hi("CmpGhostText", { fg = c.fg_dim })
	hi("CmpItemAbbr", { fg = c.fg, bg = c.bg_popup })
	hi("CmpItemAbbrDeprecated", { fg = c.fg_dim, bg = c.bg_popup, strikethrough = true })
	hi("CmpItemAbbrMatch", { fg = c.func, bg = c.bg_popup })
	hi("CmpItemAbbrMatchFuzzy", { fg = c.func, bg = c.bg_popup })
	hi("CmpItemKindDefault", { fg = c.fg_dim, bg = c.bg_popup })
	hi("CmpItemMenu", { fg = c.comment, bg = c.bg_popup })

	hi("TelescopeBorder", { fg = c.border, bg = c.bg_popup })
	hi("TelescopeNormal", { fg = c.fg, bg = c.bg_popup })
	hi("TelescopePromptBorder", { fg = c.warning, bg = c.bg_popup })
	hi("TelescopePromptTitle", { fg = c.warning, bg = c.bg_popup })
	hi("TelescopeResultsComment", { fg = c.comment })

	hi("GitSignsAdd", { fg = c.git_add })
	hi("GitSignsChange", { fg = c.git_change })
	hi("GitSignsDelete", { fg = c.git_delete })

	hi("NvimTreeFolderIcon", { fg = c.fg_alt, bg = c.bg_sidebar })
	hi("NvimTreeGitDeleted", { fg = c.git_delete })
	hi("NvimTreeGitDirty", { fg = c.git_change })
	hi("NvimTreeGitNew", { fg = c.git_add })
	hi("NvimTreeImageFile", { fg = c.fg_sidebar })
	hi("NvimTreeIndentMarker", { fg = c.fg_gutter })
	hi("NvimTreeNormal", { fg = c.fg_sidebar, bg = c.bg_sidebar })
	hi("NvimTreeNormalNC", { fg = c.fg_sidebar, bg = c.bg_sidebar })
	hi("NvimTreeOpenedFile", { bg = c.bg_highlight })
	hi("NvimTreeRootFolder", { fg = c.fg_alt, bold = true })
	hi("NvimTreeSpecialFile", { fg = c.fg_alt, underline = true })
	hi("NvimTreeSymlink", { fg = c.fg_alt })
	hi("NvimTreeWinSeparator", { fg = c.border, bg = c.bg_sidebar })

	hi("IndentBlanklineChar", { fg = c.indent, nocombine = true })
	hi("IndentBlanklineContextChar", { fg = c.indent_scope, nocombine = true })
	hi("IblIndent", "IndentBlanklineChar")
	hi("IblScope", "IndentBlanklineContextChar")

	require("batsignal.plugins")(c, hi)

	for index, color in ipairs(c.terminal) do
		vim.g["terminal_color_" .. (index - 1)] = color
	end
end
