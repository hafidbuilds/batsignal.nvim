return function(c, hi)
	-- Explicit semantic roles: plugin names never determine their appearance.
	local groups = {
		["CmpGhostText"] = {
			"BlinkCmpGhostText",
		},
		["CmpItemAbbrDeprecated"] = {
			"BlinkCmpLabelDeprecated",
		},
		["CmpItemAbbrMatch"] = {
			"BlinkCmpLabelMatch",
		},
		["Comment"] = {
			"AerialLine",
			"AlphaFooter",
			"BufferOffset",
			"DashboardDesc",
			"DashboardFooter",
			"FlashBackdrop",
			"GrugFarInputPlaceholder",
			"GrugFarResultsChangeIndicator",
			"HopUnmatched",
			"LazyProgressTodo",
			"LeapBackdrop",
			"MiniClueDescGroup",
			"MiniClueDescSingle",
			"MiniDepsPlaceholder",
			"MiniDepsTitleSame",
			"MiniJump2dDim",
			"MiniMapSymbolLine",
			"MiniStarterFooter",
			"MiniStarterInactive",
			"MiniTablineHidden",
			"MiniTablineModifiedHidden",
			"MiniTestEmphasis",
			"NavicSeparator",
			"NeoTreeDimText",
			"NeotestSkipped",
			"NotifyDEBUGIcon",
			"NotifyTRACEIcon",
			"ScrollbarHandle",
			"ScrollbarMisc",
			"ScrollbarMiscHandle",
			"ScrollbarSearch",
			"ScrollbarSearchHandle",
			"SnacksDashboardDesc",
			"SnacksFooterDesc",
			"SnacksNotifierBorderDebug",
			"SnacksNotifierBorderTrace",
			"SnacksNotifierDebug",
			"SnacksNotifierIconDebug",
			"SnacksNotifierIconTrace",
			"SnacksNotifierTitleDebug",
			"SnacksNotifierTitleTrace",
			"SnacksNotifierTrace",
			"SnacksProfilerBadgeTrace",
			"SneakScope",
			"VimwikiHeaderChar",
			"WhichKeyDesc",
		},
		["Cursor"] = {
			"MiniAnimateCursor",
		},
		["CursorLine"] = {
			"FzfLuaFzfCursorLine",
			"MiniFilesCursorLine",
			"MiniPickPreviewLine",
			"TreesitterContext",
		},
		["DiagnosticError"] = {
			"ALEErrorSign",
			"MiniDepsTitleError",
			"MiniHipatternsFixme",
			"MiniHipatternsHack",
			"MiniOperatorsExchangeFrom",
			"MiniTestFail",
			"NeotestFailed",
			"NotifyERRORBorder",
			"NotifyERRORIcon",
			"NotifyERRORTitle",
			"OctoStateChangesRequested",
			"OctoStateClosed",
			"ScrollbarError",
			"ScrollbarErrorHandle",
			"SnacksNotifierBorderError",
			"SnacksNotifierError",
			"SnacksNotifierIconError",
			"SnacksNotifierTitleError",
		},
		["DiagnosticHint"] = {
			"MiniDepsHint",
			"ScrollbarHint",
			"ScrollbarHintHandle",
		},
		["DiagnosticInfo"] = {
			"DiagnosticInformation",
			"MiniDepsInfo",
			"MiniDepsTitleUpdate",
			"MiniHipatternsNote",
			"NotifyINFOBorder",
			"NotifyINFOIcon",
			"NotifyINFOTitle",
			"ScrollbarInfo",
			"ScrollbarInfoHandle",
			"SnacksNotifierBorderInfo",
			"SnacksNotifierIconInfo",
			"SnacksNotifierInfo",
			"SnacksNotifierTitleInfo",
			"SnacksProfilerBadgeInfo",
		},
		["DiagnosticOk"] = {
			"LazyProgressDone",
			"MiniTestPass",
			"NeogitBranch",
			"NeotestPassed",
			"OctoStateMerged",
			"OctoStateOpen",
		},
		["DiagnosticWarn"] = {
			"ALEWarningSign",
			"DiagnosticWarning",
			"MiniDepsMsgBreaking",
			"MiniFilesBorderModified",
			"MiniPickBorderBusy",
			"NeotestRunning",
			"NotifyWARNBorder",
			"NotifyWARNIcon",
			"NotifyWARNTitle",
			"OctoDirty",
			"OctoStatePending",
			"ScrollbarWarn",
			"ScrollbarWarnHandle",
			"SnacksNotifierBorderWarn",
			"SnacksNotifierIconWarn",
			"SnacksNotifierTitleWarn",
			"SnacksNotifierWarn",
		},
		["DiffAdd"] = {
			"MiniDepsChangeAdded",
			"NeogitDiffAddHighlight",
		},
		["DiffDelete"] = {
			"MiniDepsChangeRemoved",
			"NeogitDiffDeleteHighlight",
		},
		["Directory"] = {
			"FzfLuaDirPart",
			"MiniFilesDirectory",
			"MiniPickIconDirectory",
			"NeotestDir",
			"SnacksDashboardDir",
		},
		["Error"] = {
			"MiniTrailspace",
		},
		["FloatBorder"] = {
			"BlinkCmpDocBorder",
			"BlinkCmpMenuBorder",
			"BlinkCmpSignatureHelpBorder",
			"FzfLuaBorder",
			"LspFloatWinBorder",
			"LspSagaCodeActionBorder",
			"LspSagaDefPreviewBorder",
			"LspSagaHoverBorder",
			"LspSagaRenameBorder",
			"LspSagaSignatureHelpBorder",
			"MiniClueBorder",
			"MiniFilesBorder",
			"MiniNotifyBorder",
			"MiniPickBorder",
			"NeotestBorder",
			"NoiceCmdlinePopupBorderInput",
			"NoiceCmdlinePopupBorderLua",
			"NotifyDEBUGBorder",
			"NotifyTRACEBorder",
			"SnacksInputBorder",
			"SnacksPickerInputBorder",
		},
		["GitSignsAdd"] = {
			"NeoTreeGitStaged",
			"NeoTreeGitUntracked",
		},
		["GitSignsChange"] = {
			"NeoTreeGitModified",
		},
		["Identifier"] = {
			"AlphaButtons",
			"AlphaHeader",
			"AlphaHeaderLabel",
			"BlinkCmpKindCodeium",
			"BlinkCmpKindCopilot",
			"BlinkCmpKindDefault",
			"BlinkCmpKindSupermaven",
			"BlinkCmpKindTabNine",
			"DashboardIcon",
			"DashboardMruIcon",
			"DashboardProjectIcon",
			"DashboardProjectTitleIcon",
			"DefinitionIcon",
			"GlyphPalette1",
			"GlyphPalette2",
			"GlyphPalette3",
			"GlyphPalette4",
			"GlyphPalette6",
			"GlyphPalette7",
			"GlyphPalette9",
			"MiniIconsAzure",
			"MiniIconsBlue",
			"MiniIconsCyan",
			"MiniIconsGreen",
			"MiniIconsGrey",
			"MiniIconsOrange",
			"MiniIconsPurple",
			"MiniIconsRed",
			"MiniIconsYellow",
			"NavicText",
			"NeogitRemote",
			"NeotestAdapterName",
			"NeotestExpandMarker",
			"NeotestNamespace",
			"NeotestTarget",
			"NeotestTest",
			"NeotestWinSelect",
			"NoiceCompletionItemKindDefault",
			"ReferencesIcon",
			"SnacksDashboardIcon",
			"SnacksGhLabel",
			"SnacksInputIcon",
			"SnacksProfilerIconInfo",
			"SnacksProfilerIconTrace",
			"SnacksZenIcon",
			"WhichKey",
		},
		["IncSearch"] = {
			"YankyYanked",
		},
		["IndentBlanklineChar"] = {
			"AerialGuide",
			"IndentLine",
			"MiniIndentscopePrefix",
			"NeotestIndent",
		},
		["IndentBlanklineContextChar"] = {
			"IndentLineCurrent",
			"MiniIndentscopeSymbol",
		},
		["Keyword"] = {
			"AlphaShortcut",
			"DashboardKey",
			"DashboardShortCut",
			"DashboardShortCutIcon",
			"FzfLuaHeaderBind",
			"GrugFarHelpHeaderKey",
			"MiniClueNextKey",
			"MiniClueNextKeyWithPostkeys",
			"MiniStarterItemPrefix",
			"MiniStarterQuery",
			"NoiceCmdlineIconInput",
			"NoiceCmdlineIconLua",
			"SnacksDashboardKey",
			"SnacksFooterKey",
			"SnacksPickerToggle",
			"WhichKeyValue",
		},
		["Label"] = {
			"GrugFarInputLabel",
		},
		["LspReferenceRead"] = {
			"IlluminatedWordRead",
		},
		["LspReferenceText"] = {
			"IlluminatedWordText",
			"MiniCursorword",
			"MiniCursorwordCurrent",
			"illuminatedCurWord",
			"illuminatedWord",
		},
		["LspReferenceWrite"] = {
			"IlluminatedWordWrite",
		},
		["LspSignatureActiveParameter"] = {
			"MiniCompletionActiveParameter",
		},
		["Normal"] = {
			"DashboardFiles",
			"FzfLuaFilePart",
			"FzfLuaPath",
			"MiniFilesFile",
			"MiniPickIconFile",
			"MiniStarterItem",
			"NeoTreeFileName",
			"OctoDetailsValue",
			"TroubleText",
		},
		["NormalFloat"] = {
			"AerialNormal",
			"BlinkCmpDoc",
			"BlinkCmpMenu",
			"BlinkCmpSignatureHelp",
			"FzfLuaFzfNormal",
			"FzfLuaNormal",
			"LspFloatWinNormal",
			"LspSagaCodeActionContent",
			"MiniAnimateNormalFloat",
			"MiniFilesNormal",
			"MiniMapNormal",
			"MiniNotifyNormal",
			"MiniPickNormal",
			"NeoTreeNormal",
			"NeoTreeNormalNC",
			"NotifyBackground",
			"NotifyDEBUGBody",
			"NotifyERRORBody",
			"NotifyINFOBody",
			"NotifyTRACEBody",
			"NotifyWARNBody",
			"SnacksPickerPickWin",
			"TroubleNormal",
			"WhichKeyNormal",
		},
		["Number"] = {
			"DefinitionCount",
			"GrugFarResultsLineColumn",
			"GrugFarResultsLineNo",
			"GrugFarResultsStats",
			"MiniMapSymbolCount",
			"OctoStatusColumn",
			"ReferencesCount",
			"TroubleCount",
		},
		["Pmenu"] = {
			"BlinkCmpLabel",
		},
		["PmenuSel"] = {
			"BlinkCmpMenuSelection",
			"TelescopeSelection",
		},
		["Question"] = {
			"MiniPickPrompt",
		},
		["Search"] = {
			"FlashLabel",
			"FzfLuaCursor",
			"FzfLuaFzfPointer",
			"GrugFarResultsMatch",
			"HopNextKey",
			"HopNextKey1",
			"HopNextKey2",
			"LeapLabel",
			"LeapMatch",
			"MiniJump",
			"MiniJump2dSpot",
			"MiniJump2dSpotAhead",
			"MiniJump2dSpotUnique",
			"MiniPickMatchCurrent",
			"MiniPickMatchRanges",
			"MiniSurround",
			"Sneak",
			"TargetWord",
			"YankyPut",
		},
		["Special"] = {
			"MiniStarterItemBullet",
			"RenderMarkdownBullet",
			"RenderMarkdownDash",
			"SnacksDashboardSpecial",
			"VimwikiList",
			"VimwikiMarkers",
		},
		["SpecialKey"] = {
			"VimwikiHR",
		},
		["StatusLine"] = {
			"MiniStatuslineDevinfo",
			"MiniStatuslineFileinfo",
			"MiniStatuslineFilename",
			"MiniStatuslineModeCommand",
			"MiniStatuslineModeInsert",
			"MiniStatuslineModeNormal",
			"MiniStatuslineModeOther",
			"MiniStatuslineModeReplace",
			"MiniStatuslineModeVisual",
		},
		["StatusLineNC"] = {
			"MiniStatuslineInactive",
			"SnacksDashboardFooter",
		},
		["TabLine"] = {
			"BufferTabpages",
			"MiniTablineTabpagesection",
			"MiniTablineVisible",
			"NeoTreeTabInactive",
			"NeoTreeTabSeparatorInactive",
		},
		["TabLineFill"] = {
			"BufferTabpageFill",
			"MiniTablineFill",
		},
		["TabLineSel"] = {
			"BufferLineIndicatorSelected",
			"MiniTablineCurrent",
			"NeoTreeTabActive",
			"NeoTreeTabSeparatorActive",
		},
		["Title"] = {
			"DashboardHeader",
			"DashboardMruTitle",
			"DashboardProjectTitle",
			"FzfLuaHeaderText",
			"FzfLuaPreviewTitle",
			"FzfLuaTitle",
			"GrugFarHelpHeader",
			"GrugFarResultsHeader",
			"Headline",
			"LspSagaBorderTitle",
			"LspSagaCodeActionTitle",
			"MiniClueTitle",
			"MiniDepsTitle",
			"MiniFilesTitle",
			"MiniFilesTitleFocused",
			"MiniNotifyTitle",
			"MiniPickBorderText",
			"MiniPickHeader",
			"MiniStarterHeader",
			"MiniStarterSection",
			"NeogitHunkHeader",
			"NeogitHunkHeaderHighlight",
			"NoiceCmdlinePopupTitleInput",
			"NoiceCmdlinePopupTitleLua",
			"NotifyDEBUGTitle",
			"NotifyTRACETitle",
			"OctoDetailsLabel",
			"OctoIssueTitle",
			"SnacksDashboardHeader",
			"SnacksGhDiffHeader",
			"SnacksInputTitle",
			"SnacksPickerBoxTitle",
			"SnacksPickerInputTitle",
		},
		["Todo"] = {
			"MiniHipatternsTodo",
		},
		["Type"] = {
			"VimwikiTag",
			"WhichKeyGroup",
		},
		["Underlined"] = {
			"VimwikiLink",
		},
		["VertSplit"] = {
			"FzfLuaFzfSeparator",
			"MiniClueSeparator",
			"WhichKeySeparator",
		},
		["Visual"] = {
			"DapStoppedLine",
			"LspSagaFinderSelection",
			"MiniMapSymbolView",
			"MiniPickMatchMarked",
			"MiniPickPreviewRegion",
			"MiniStarterCurrent",
			"NeotestFocused",
			"NeotestMarked",
			"SnacksPickerPickWinCurrent",
			"SnacksPickerSelected",
		},
		["WarningMsg"] = {
			"MiniTablineModifiedCurrent",
			"MiniTablineModifiedVisible",
		},
	}
	for target, names in pairs(groups) do
		for _, name in ipairs(names) do
			hi(name, target)
		end
	end

	hi("CodeBlock", { bg = c.bg_alt })
	hi("NeogitDiffContextHighlight", { bg = c.bg_alt })
	hi("RenderMarkdownCode", { bg = c.bg_alt })
	hi("SidekickDiffContext", { bg = c.bg_alt })
	hi("RenderMarkdownCodeInline", { bg = c.bg_highlight })
	hi("MiniDiffOverAdd", { bg = c.diff_add })
	hi("SidekickDiffAdd", { bg = c.diff_add })
	hi("MiniDiffOverChange", { bg = c.diff_change })
	hi("MiniDiffOverDelete", { bg = c.diff_delete })
	hi("SidekickDiffDelete", { bg = c.diff_delete })
	hi("MiniDiffOverContext", { bg = c.diff_text })
	hi("RenderMarkdownTableRow", { fg = c.fg, bg = c.bg })
	hi("RenderMarkdownTableHead", { fg = c.fg_alt, bg = c.bg_alt, bold = true })
	hi("CodeiumSuggestion", { fg = c.fg_dim, italic = true })
	hi("CopilotAnnotation", { fg = c.fg_dim, italic = true })
	hi("CopilotSuggestion", { fg = c.fg_dim, italic = true })
	hi("SupermavenSuggestion", { fg = c.fg_dim, italic = true })
	hi("GitGutterAdd", { fg = c.git_add })
	hi("GitGutterAddLineNr", { fg = c.git_add })
	hi("MiniDiffSignAdd", { fg = c.git_add })
	hi("SidekickSignAdd", { fg = c.git_add })
	hi("GitGutterChange", { fg = c.git_change })
	hi("GitGutterChangeLineNr", { fg = c.git_change })
	hi("MiniDiffSignChange", { fg = c.git_change })
	hi("SidekickSignChange", { fg = c.git_change })
	hi("GitGutterDelete", { fg = c.git_delete })
	hi("GitGutterDeleteLineNr", { fg = c.git_delete })
	hi("MiniDiffSignDelete", { fg = c.git_delete })
	hi("SidekickSignDelete", { fg = c.git_delete })
	hi("SnacksIndent", { fg = c.indent })
	hi("SnacksIndentScope", { fg = c.indent_scope })

	-- Barbar state backgrounds survive git/diagnostic foreground modifiers.
	local states = {
		Current = { fg = c.tab_sel_fg, bg = c.tab_sel_bg, bold = true },
		Visible = { fg = c.tab_fg, bg = c.tab_bg },
		Alternate = { fg = c.fg_dim, bg = c.tab_bg },
		Inactive = { fg = c.comment, bg = c.tab_bg },
	}
	local modifiers = {
		ADDED = c.git_add,
		CHANGED = c.git_change,
		DELETED = c.git_delete,
		ERROR = c.error,
		WARN = c.warning,
		INFO = c.info,
		HINT = c.hint,
		Mod = c.warning,
	}
	for state, style in pairs(states) do
		local name = "Buffer" .. state
		hi(name, style)
		hi(name .. "Index", name)
		hi(name .. "Sign", name)
		hi(name .. "Target", "Search")
		for suffix, fg in pairs(modifiers) do
			hi(name .. suffix, { fg = fg, bg = style.bg, bold = style.bold })
		end
	end

	local rainbow = { "Red", "Orange", "Yellow", "Green", "Cyan", "Blue", "Violet" }
	for index, name in ipairs(rainbow) do
		hi("RainbowDelimiter" .. name, { fg = c.rainbow[index] })
	end
end
