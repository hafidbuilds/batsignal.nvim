vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.background = "light"
vim.g.colors_name = "batsignal-light"

local c = {
  bg = "#ffffff",
  bg_alt = "#f4f6fc",
  bg_highlight = "#f4f6fc",
  bg_visual = "#e4f0c0",
  bg_search = "#ffca00",
  bg_popup = "#ffffff",
  bg_sidebar = "#ffffff",
  bg_status = "#ffffff",
  fg = "#000000",
  fg_alt = "#5a5a5a",
  fg_dim = "#888888",
  fg_gutter = "#ebf0f5",
  fg_sidebar = "#6b7a88",
  comment = "#aaaaaa",
  keyword = "#959595",
  string = "#555555",
  func = "#969215",
  variable = "#000000",
  constant = "#555555",
  number = "#555555",
  type = "#666666",
  preproc = "#888888",
  special = "#4c4c4c",
  warning = "#ff9900",
  error = "#ff0032",
  info = "#5a5a5a",
  hint = "#6b7a88",
  git_add = "#00ff68",
  git_change = "#000000",
  git_delete = "#ff0032",
  diff_add = "#00ff68",
  diff_change = "#ffca00",
  diff_delete = "#ff0032",
  diff_text = "#e4f0c0",
  border = "#e7ecf2",
}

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
hi("ColorColumn", { bg = c.bg_alt })
hi("Cursor", { reverse = true })
hi("CursorLine", { bg = "#fff7cc" })
hi("CursorColumn", { bg = "#fff7cc" })
hi("CursorLineNr", { fg = "#bec9d3", bold = true })
hi("LineNr", { fg = c.fg_gutter })
hi("SignColumn", { fg = c.fg_gutter, bg = c.bg })
hi("FoldColumn", { fg = c.fg_gutter, bg = c.bg })
hi("Folded", { fg = c.fg_sidebar, bg = c.bg_alt })
hi("VertSplit", { fg = c.border })
hi("WinSeparator", { fg = c.border })
hi("StatusLine", { fg = "#65696e", bg = c.bg_status })
hi("StatusLineNC", { fg = "#bec9d3", bg = c.bg_status })
hi("TabLine", { fg = "#aaaaaa", bg = "#eeeeee" })
hi("TabLineSel", { fg = "#000000", bg = c.bg, bold = true })
hi("TabLineFill", { bg = "#eeeeee" })
hi("Pmenu", { fg = c.fg, bg = c.bg_popup })
hi("PmenuSel", { fg = c.fg, bg = "#dddddd" })
hi("PmenuSbar", { bg = "#dddddd" })
hi("PmenuThumb", { bg = "#bbbbbb" })
hi("WildMenu", { bg = c.bg_visual })
hi("Visual", { bg = c.bg_visual })
hi("VisualNOS", { bg = c.bg_visual })
hi("Search", { fg = "#000000", bg = c.bg_search, bold = true })
hi("IncSearch", { fg = "#000000", bg = c.bg_search, bold = true })
hi("CurSearch", "IncSearch")
hi("MatchParen", { fg = c.fg, bg = c.bg_visual, bold = true })
hi("Directory", { fg = c.fg_alt })
hi("Title", { fg = c.fg_alt, bold = true })
hi("NonText", { fg = "#bec9d3" })
hi("EndOfBuffer", { fg = c.bg })
hi("Whitespace", { fg = "#ebf0f5" })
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
hi("Tag", { fg = "#777777" })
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
hi("@punctuation.bracket", { fg = c.fg_dim })
hi("@punctuation.delimiter", { fg = c.fg_dim })
hi("@punctuation.special", { fg = c.fg_dim })
hi("@string", "String")
hi("@string.escape", "SpecialChar")
hi("@string.regexp", "String")
hi("@tag", "Tag")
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

hi("IndentBlanklineChar", { fg = c.bg_alt, nocombine = true })
hi("IndentBlanklineContextChar", { fg = c.fg_dim, nocombine = true })
hi("IblIndent", { fg = c.bg_alt, nocombine = true })
hi("IblScope", { fg = c.fg_dim, nocombine = true })

-- Extra plugin groups (tokyonight set)
local plugin_groups = {
  "ALEErrorSign",
  "ALEWarningSign",
  "AerialGuide",
  "AerialLine",
  "AerialNormal",
  "AlphaButtons",
  "AlphaFooter",
  "AlphaHeader",
  "AlphaHeaderLabel",
  "AlphaShortcut",
  "BlinkCmpDoc",
  "BlinkCmpDocBorder",
  "BlinkCmpGhostText",
  "BlinkCmpKindCodeium",
  "BlinkCmpKindCopilot",
  "BlinkCmpKindDefault",
  "BlinkCmpKindSupermaven",
  "BlinkCmpKindTabNine",
  "BlinkCmpLabel",
  "BlinkCmpLabelDeprecated",
  "BlinkCmpLabelMatch",
  "BlinkCmpMenu",
  "BlinkCmpMenuBorder",
  "BlinkCmpSignatureHelp",
  "BlinkCmpSignatureHelpBorder",
  "BufferAlternate",
  "BufferAlternateADDED",
  "BufferAlternateCHANGED",
  "BufferAlternateDELETED",
  "BufferAlternateERROR",
  "BufferAlternateHINT",
  "BufferAlternateINFO",
  "BufferAlternateIndex",
  "BufferAlternateMod",
  "BufferAlternateSign",
  "BufferAlternateTarget",
  "BufferAlternateWARN",
  "BufferCurrent",
  "BufferCurrentADDED",
  "BufferCurrentCHANGED",
  "BufferCurrentDELETED",
  "BufferCurrentERROR",
  "BufferCurrentHINT",
  "BufferCurrentINFO",
  "BufferCurrentIndex",
  "BufferCurrentMod",
  "BufferCurrentSign",
  "BufferCurrentTarget",
  "BufferCurrentWARN",
  "BufferInactive",
  "BufferInactiveADDED",
  "BufferInactiveCHANGED",
  "BufferInactiveDELETED",
  "BufferInactiveERROR",
  "BufferInactiveHINT",
  "BufferInactiveINFO",
  "BufferInactiveIndex",
  "BufferInactiveMod",
  "BufferInactiveSign",
  "BufferInactiveTarget",
  "BufferInactiveWARN",
  "BufferLineIndicatorSelected",
  "BufferOffset",
  "BufferTabpageFill",
  "BufferTabpages",
  "BufferVisible",
  "BufferVisibleADDED",
  "BufferVisibleCHANGED",
  "BufferVisibleDELETED",
  "BufferVisibleERROR",
  "BufferVisibleHINT",
  "BufferVisibleINFO",
  "BufferVisibleIndex",
  "BufferVisibleMod",
  "BufferVisibleSign",
  "BufferVisibleTarget",
  "BufferVisibleWARN",
  "CodeBlock",
  "CodeiumSuggestion",
  "CopilotAnnotation",
  "CopilotSuggestion",
  "DapStoppedLine",
  "DashboardDesc",
  "DashboardFiles",
  "DashboardFooter",
  "DashboardHeader",
  "DashboardIcon",
  "DashboardKey",
  "DashboardMruIcon",
  "DashboardMruTitle",
  "DashboardProjectIcon",
  "DashboardProjectTitle",
  "DashboardProjectTitleIcon",
  "DashboardShortCut",
  "DashboardShortCutIcon",
  "DefinitionCount",
  "DefinitionIcon",
  "DiagnosticInformation",
  "DiagnosticWarning",
  "FlashBackdrop",
  "FlashLabel",
  "FzfLuaBorder",
  "FzfLuaCursor",
  "FzfLuaDirPart",
  "FzfLuaFilePart",
  "FzfLuaFzfCursorLine",
  "FzfLuaFzfNormal",
  "FzfLuaFzfPointer",
  "FzfLuaFzfSeparator",
  "FzfLuaHeaderBind",
  "FzfLuaHeaderText",
  "FzfLuaNormal",
  "FzfLuaPath",
  "FzfLuaPreviewTitle",
  "FzfLuaTitle",
  "GitGutterAdd",
  "GitGutterAddLineNr",
  "GitGutterChange",
  "GitGutterChangeLineNr",
  "GitGutterDelete",
  "GitGutterDeleteLineNr",
  "GlyphPalette1",
  "GlyphPalette2",
  "GlyphPalette3",
  "GlyphPalette4",
  "GlyphPalette6",
  "GlyphPalette7",
  "GlyphPalette9",
  "GrugFarHelpHeader",
  "GrugFarHelpHeaderKey",
  "GrugFarInputLabel",
  "GrugFarInputPlaceholder",
  "GrugFarResultsChangeIndicator",
  "GrugFarResultsHeader",
  "GrugFarResultsLineColumn",
  "GrugFarResultsLineNo",
  "GrugFarResultsMatch",
  "GrugFarResultsStats",
  "Headline",
  "HopNextKey",
  "HopNextKey1",
  "HopNextKey2",
  "HopUnmatched",
  "IlluminatedWordRead",
  "IlluminatedWordText",
  "IlluminatedWordWrite",
  "IndentLine",
  "IndentLineCurrent",
  "LazyProgressDone",
  "LazyProgressTodo",
  "LeapBackdrop",
  "LeapLabel",
  "LeapMatch",
  "LspFloatWinBorder",
  "LspFloatWinNormal",
  "LspSagaBorderTitle",
  "LspSagaCodeActionBorder",
  "LspSagaCodeActionContent",
  "LspSagaCodeActionTitle",
  "LspSagaDefPreviewBorder",
  "LspSagaFinderSelection",
  "LspSagaHoverBorder",
  "LspSagaRenameBorder",
  "LspSagaSignatureHelpBorder",
  "MiniAnimateCursor",
  "MiniAnimateNormalFloat",
  "MiniClueBorder",
  "MiniClueDescGroup",
  "MiniClueDescSingle",
  "MiniClueNextKey",
  "MiniClueNextKeyWithPostkeys",
  "MiniClueSeparator",
  "MiniClueTitle",
  "MiniCompletionActiveParameter",
  "MiniCursorword",
  "MiniCursorwordCurrent",
  "MiniDepsChangeAdded",
  "MiniDepsChangeRemoved",
  "MiniDepsHint",
  "MiniDepsInfo",
  "MiniDepsMsgBreaking",
  "MiniDepsPlaceholder",
  "MiniDepsTitle",
  "MiniDepsTitleError",
  "MiniDepsTitleSame",
  "MiniDepsTitleUpdate",
  "MiniDiffOverAdd",
  "MiniDiffOverChange",
  "MiniDiffOverContext",
  "MiniDiffOverDelete",
  "MiniDiffSignAdd",
  "MiniDiffSignChange",
  "MiniDiffSignDelete",
  "MiniFilesBorder",
  "MiniFilesBorderModified",
  "MiniFilesCursorLine",
  "MiniFilesDirectory",
  "MiniFilesFile",
  "MiniFilesNormal",
  "MiniFilesTitle",
  "MiniFilesTitleFocused",
  "MiniHipatternsFixme",
  "MiniHipatternsHack",
  "MiniHipatternsNote",
  "MiniHipatternsTodo",
  "MiniIconsAzure",
  "MiniIconsBlue",
  "MiniIconsCyan",
  "MiniIconsGreen",
  "MiniIconsGrey",
  "MiniIconsOrange",
  "MiniIconsPurple",
  "MiniIconsRed",
  "MiniIconsYellow",
  "MiniIndentscopePrefix",
  "MiniIndentscopeSymbol",
  "MiniJump",
  "MiniJump2dDim",
  "MiniJump2dSpot",
  "MiniJump2dSpotAhead",
  "MiniJump2dSpotUnique",
  "MiniMapNormal",
  "MiniMapSymbolCount",
  "MiniMapSymbolLine",
  "MiniMapSymbolView",
  "MiniNotifyBorder",
  "MiniNotifyNormal",
  "MiniNotifyTitle",
  "MiniOperatorsExchangeFrom",
  "MiniPickBorder",
  "MiniPickBorderBusy",
  "MiniPickBorderText",
  "MiniPickHeader",
  "MiniPickIconDirectory",
  "MiniPickIconFile",
  "MiniPickMatchCurrent",
  "MiniPickMatchMarked",
  "MiniPickMatchRanges",
  "MiniPickNormal",
  "MiniPickPreviewLine",
  "MiniPickPreviewRegion",
  "MiniPickPrompt",
  "MiniStarterCurrent",
  "MiniStarterFooter",
  "MiniStarterHeader",
  "MiniStarterInactive",
  "MiniStarterItem",
  "MiniStarterItemBullet",
  "MiniStarterItemPrefix",
  "MiniStarterQuery",
  "MiniStarterSection",
  "MiniStatuslineDevinfo",
  "MiniStatuslineFileinfo",
  "MiniStatuslineFilename",
  "MiniStatuslineInactive",
  "MiniStatuslineModeCommand",
  "MiniStatuslineModeInsert",
  "MiniStatuslineModeNormal",
  "MiniStatuslineModeOther",
  "MiniStatuslineModeReplace",
  "MiniStatuslineModeVisual",
  "MiniSurround",
  "MiniTablineCurrent",
  "MiniTablineFill",
  "MiniTablineHidden",
  "MiniTablineModifiedCurrent",
  "MiniTablineModifiedHidden",
  "MiniTablineModifiedVisible",
  "MiniTablineTabpagesection",
  "MiniTablineVisible",
  "MiniTestEmphasis",
  "MiniTestFail",
  "MiniTestPass",
  "MiniTrailspace",
  "NavicSeparator",
  "NavicText",
  "NeoTreeDimText",
  "NeoTreeFileName",
  "NeoTreeGitModified",
  "NeoTreeGitStaged",
  "NeoTreeGitUntracked",
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "NeoTreeTabActive",
  "NeoTreeTabInactive",
  "NeoTreeTabSeparatorActive",
  "NeoTreeTabSeparatorInactive",
  "NeogitBranch",
  "NeogitDiffAddHighlight",
  "NeogitDiffContextHighlight",
  "NeogitDiffDeleteHighlight",
  "NeogitHunkHeader",
  "NeogitHunkHeaderHighlight",
  "NeogitRemote",
  "NeotestAdapterName",
  "NeotestBorder",
  "NeotestDir",
  "NeotestExpandMarker",
  "NeotestFailed",
  "NeotestFile",
  "NeotestFocused",
  "NeotestIndent",
  "NeotestMarked",
  "NeotestNamespace",
  "NeotestPassed",
  "NeotestRunning",
  "NeotestSkipped",
  "NeotestTarget",
  "NeotestTest",
  "NeotestWinSelect",
  "NoiceCmdlineIconInput",
  "NoiceCmdlineIconLua",
  "NoiceCmdlinePopupBorderInput",
  "NoiceCmdlinePopupBorderLua",
  "NoiceCmdlinePopupTitleInput",
  "NoiceCmdlinePopupTitleLua",
  "NoiceCompletionItemKindDefault",
  "NotifyBackground",
  "NotifyDEBUGBody",
  "NotifyDEBUGBorder",
  "NotifyDEBUGIcon",
  "NotifyDEBUGTitle",
  "NotifyERRORBody",
  "NotifyERRORBorder",
  "NotifyERRORIcon",
  "NotifyERRORTitle",
  "NotifyINFOBody",
  "NotifyINFOBorder",
  "NotifyINFOIcon",
  "NotifyINFOTitle",
  "NotifyTRACEBody",
  "NotifyTRACEBorder",
  "NotifyTRACEIcon",
  "NotifyTRACETitle",
  "NotifyWARNBody",
  "NotifyWARNBorder",
  "NotifyWARNIcon",
  "NotifyWARNTitle",
  "OctoDetailsLabel",
  "OctoDetailsValue",
  "OctoDirty",
  "OctoIssueTitle",
  "OctoStateChangesRequested",
  "OctoStateClosed",
  "OctoStateMerged",
  "OctoStateOpen",
  "OctoStatePending",
  "OctoStatusColumn",
  "RainbowDelimiterBlue",
  "RainbowDelimiterCyan",
  "RainbowDelimiterGreen",
  "RainbowDelimiterOrange",
  "RainbowDelimiterRed",
  "RainbowDelimiterViolet",
  "RainbowDelimiterYellow",
  "ReferencesCount",
  "ReferencesIcon",
  "RenderMarkdownBullet",
  "RenderMarkdownCode",
  "RenderMarkdownCodeInline",
  "RenderMarkdownDash",
  "RenderMarkdownTableHead",
  "RenderMarkdownTableRow",
  "ScrollbarError",
  "ScrollbarErrorHandle",
  "ScrollbarHandle",
  "ScrollbarHint",
  "ScrollbarHintHandle",
  "ScrollbarInfo",
  "ScrollbarInfoHandle",
  "ScrollbarMisc",
  "ScrollbarMiscHandle",
  "ScrollbarSearch",
  "ScrollbarSearchHandle",
  "ScrollbarWarn",
  "ScrollbarWarnHandle",
  "SidekickDiffAdd",
  "SidekickDiffContext",
  "SidekickDiffDelete",
  "SidekickSignAdd",
  "SidekickSignChange",
  "SidekickSignDelete",
  "SnacksDashboardDesc",
  "SnacksDashboardDir",
  "SnacksDashboardFooter",
  "SnacksDashboardHeader",
  "SnacksDashboardIcon",
  "SnacksDashboardKey",
  "SnacksDashboardSpecial",
  "SnacksFooterDesc",
  "SnacksFooterKey",
  "SnacksGhDiffHeader",
  "SnacksGhLabel",
  "SnacksIndent",
  "SnacksIndentScope",
  "SnacksInputBorder",
  "SnacksInputIcon",
  "SnacksInputTitle",
  "SnacksNotifierBorderDebug",
  "SnacksNotifierBorderError",
  "SnacksNotifierBorderInfo",
  "SnacksNotifierBorderTrace",
  "SnacksNotifierBorderWarn",
  "SnacksNotifierDebug",
  "SnacksNotifierError",
  "SnacksNotifierIconDebug",
  "SnacksNotifierIconError",
  "SnacksNotifierIconInfo",
  "SnacksNotifierIconTrace",
  "SnacksNotifierIconWarn",
  "SnacksNotifierInfo",
  "SnacksNotifierTitleDebug",
  "SnacksNotifierTitleError",
  "SnacksNotifierTitleInfo",
  "SnacksNotifierTitleTrace",
  "SnacksNotifierTitleWarn",
  "SnacksNotifierTrace",
  "SnacksNotifierWarn",
  "SnacksPickerBoxTitle",
  "SnacksPickerInputBorder",
  "SnacksPickerInputTitle",
  "SnacksPickerPickWin",
  "SnacksPickerPickWinCurrent",
  "SnacksPickerSelected",
  "SnacksPickerToggle",
  "SnacksProfilerBadgeInfo",
  "SnacksProfilerBadgeTrace",
  "SnacksProfilerIconInfo",
  "SnacksProfilerIconTrace",
  "SnacksZenIcon",
  "Sneak",
  "SneakScope",
  "SupermavenSuggestion",
  "TargetWord",
  "TreesitterContext",
  "TroubleCount",
  "TroubleNormal",
  "TroubleText",
  "VimwikiHR",
  "VimwikiHeaderChar",
  "VimwikiLink",
  "VimwikiList",
  "VimwikiMarkers",
  "VimwikiTag",
  "WhichKey",
  "WhichKeyDesc",
  "WhichKeyGroup",
  "WhichKeyNormal",
  "WhichKeySeparator",
  "WhichKeyValue",
  "YankyPut",
  "YankyYanked",
  "illuminatedCurWord",
  "illuminatedWord",
}

local function link_if_missing(group, target)
  local ok, current = pcall(vim.api.nvim_get_hl, 0, { name = group })
  if ok and next(current) ~= nil then
    return
  end
  hi(group, target)
end

local plugin_explicit = {
  BufferLineIndicatorSelected = "TabLineSel",
  BufferTabpageFill = "TabLineFill",
  BufferTabpages = "TabLine",
  DapStoppedLine = "Visual",
  FlashBackdrop = "Comment",
  FlashLabel = "Search",
  HopNextKey = "Search",
  HopNextKey1 = "Search",
  HopNextKey2 = "Search",
  HopUnmatched = "Comment",
  LeapBackdrop = "Comment",
  LeapLabel = "Search",
  LeapMatch = "Search",
  Sneak = "Search",
  SneakScope = "Comment",
  TreesitterContext = "CursorLine",
  CodeBlock = "Visual",
  Headline = "Title",
  MiniTablineFill = "TabLineFill",
  MiniStatuslineInactive = "StatusLineNC",
  MiniStatuslineModeNormal = "StatusLine",
  MiniStatuslineModeInsert = "StatusLine",
  MiniStatuslineModeVisual = "StatusLine",
  MiniStatuslineModeReplace = "StatusLine",
  MiniStatuslineModeCommand = "StatusLine",
  MiniStatuslineModeOther = "StatusLine",
  MiniCursorword = "LspReferenceText",
  MiniCursorwordCurrent = "LspReferenceText",
  IlluminatedWordRead = "LspReferenceRead",
  IlluminatedWordText = "LspReferenceText",
  IlluminatedWordWrite = "LspReferenceWrite",
  illuminatedCurWord = "LspReferenceText",
  illuminatedWord = "LspReferenceText",
  NotifyBackground = "NormalFloat",
}

local function plugin_link(group)
  local lower = group:lower()
  if lower:find("error") then
    return "DiagnosticError"
  end
  if lower:find("warn") then
    return "DiagnosticWarn"
  end
  if lower:find("hint") then
    return "DiagnosticHint"
  end
  if lower:find("info") or lower:find("information") then
    return "DiagnosticInfo"
  end
  if lower:find("trace") or lower:find("debug") then
    return "Comment"
  end
  if lower:find("border") then
    return "FloatBorder"
  end
  if lower:find("title") or lower:find("header") then
    return "Title"
  end
  if lower:find("footer") then
    return "Comment"
  end
  if lower:find("separator") then
    return "VertSplit"
  end
  if lower:find("normal") then
    return "NormalFloat"
  end
  if lower:find("prompt") then
    return "Question"
  end
  if lower:find("icon") then
    return "Identifier"
  end
  if lower:find("key") then
    return "Keyword"
  end
  if lower:find("desc") then
    return "Comment"
  end
  if lower:find("directory") or lower:find("dir") then
    return "Directory"
  end
  if lower:find("file") then
    return "Normal"
  end
  if lower:find("match") then
    return "Search"
  end
  if lower:find("selected") or lower:find("current") or lower:find("active") or lower:find("target") then
    return "Visual"
  end
  if lower:find("inactive") or lower:find("hidden") or lower:find("dim") then
    return "Comment"
  end
  if lower:find("added") or lower:find("add") then
    return "DiffAdd"
  end
  if lower:find("delete") or lower:find("removed") then
    return "DiffDelete"
  end
  if lower:find("change") or lower:find("modified") then
    return "DiffChange"
  end
  if lower:find("indent") then
    return "IndentBlanklineChar"
  end
  if lower:find("scope") then
    return "IndentBlanklineContextChar"
  end
  if lower:find("tabline") then
    return "TabLine"
  end
  if lower:find("statusline") then
    return "StatusLine"
  end
  if lower:find("line") then
    return "CursorLine"
  end
  if lower:find("count") then
    return "Number"
  end
  if lower:find("label") then
    return "Label"
  end
  if lower:find("sign") then
    return "SignColumn"
  end
  return "Normal"
end

for _, group in ipairs(plugin_groups) do
  local target = plugin_explicit[group] or plugin_link(group)
  link_if_missing(group, target)
end

-- Terminal
vim.g.terminal_color_0 = "#000000"
vim.g.terminal_color_1 = "#ff0032"
vim.g.terminal_color_2 = "#00ff68"
vim.g.terminal_color_3 = "#ffca00"
vim.g.terminal_color_4 = "#5a5a5a"
vim.g.terminal_color_5 = "#7d46fc"
vim.g.terminal_color_6 = "#00d2ff"
vim.g.terminal_color_7 = "#ffffff"
vim.g.terminal_color_8 = "#000000"
vim.g.terminal_color_9 = "#ff0032"
vim.g.terminal_color_10 = "#00ff68"
vim.g.terminal_color_11 = "#ffca00"
vim.g.terminal_color_12 = "#7a7a7a"
vim.g.terminal_color_13 = "#7d46fc"
vim.g.terminal_color_14 = "#00d2ff"
vim.g.terminal_color_15 = "#ffffff"
