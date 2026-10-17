-- Run from the repository root: nvim --headless -u NONE -l tests/theme.lua
vim.opt.runtimepath:prepend(vim.fn.getcwd())

local failures = {}
local function check(name, condition)
	if not condition then
		failures[#failures + 1] = name
	end
end

local function hl(group)
	return vim.api.nvim_get_hl(0, { name = group, link = false })
end

local function luminance(rgb)
	local result = 0
	for i, weight in ipairs({ 0.2126, 0.7152, 0.0722 }) do
		local channel = math.floor(rgb / 256 ^ (3 - i)) % 256 / 255
		channel = channel <= 0.04045 and channel / 12.92 or ((channel + 0.055) / 1.055) ^ 2.4
		result = result + channel * weight
	end
	return result
end

local function contrast(fg, bg)
	local a, b = luminance(fg), luminance(bg)
	return (math.max(a, b) + 0.05) / (math.min(a, b) + 0.05)
end

-- Re-enter both variants to exercise cached Lua modules and colorscheme reloads.
local previous_background
for _, theme in ipairs({ "batsignal", "batsignal-light", "batsignal", "batsignal-light" }) do
	vim.cmd.colorscheme(theme)
	local prefix = theme .. ": "
	check(prefix .. "variant changes the canvas", hl("Normal").bg ~= previous_background)
	previous_background = hl("Normal").bg
	check(prefix .. "colorscheme identity follows the variant", vim.g.colors_name == theme)
	if theme == "batsignal" then
		check(prefix .. "original black editor canvas", hl("Normal").bg == 0x000000)
		check(prefix .. "inactive windows retain the black canvas", hl("NormalNC").bg == 0x000000)
	end
	check(
		prefix .. "inactive tabs differ from current tabs",
		not vim.deep_equal(hl("BufferInactive"), hl("BufferCurrent"))
	)
	check(prefix .. "Blink deprecated items are struck through", hl("BlinkCmpLabelDeprecated").strikethrough == true)
	check(prefix .. "ghost text differs from buffer text", hl("BlinkCmpGhostText").fg ~= hl("Normal").fg)
	check(prefix .. "inactive git badges preserve tab state", hl("BufferInactiveADDED").bg == hl("BufferInactive").bg)
	check(prefix .. "current git badges preserve tab state", hl("BufferCurrentADDED").bg == hl("BufferCurrent").bg)
	check(
		prefix .. "git signs have visible foregrounds",
		hl("MiniDiffSignAdd").fg ~= nil and hl("MiniDiffSignAdd").bg == nil
	)
	check(prefix .. "HTML and intrinsic JSX tags agree", hl("@tag").fg == hl("@tag.builtin").fg)
	for _, capture in ipairs({ "@punctuation.bracket", "@punctuation.delimiter", "@punctuation.special" }) do
		check(prefix .. capture .. " agrees with classic punctuation", hl(capture).fg == hl("Delimiter").fg)
	end
	local seen = {}
	for _, color in ipairs({ "Red", "Yellow", "Blue", "Orange", "Green", "Violet", "Cyan" }) do
		local fg = hl("RainbowDelimiter" .. color).fg
		check(prefix .. "distinct nesting level " .. color, fg ~= nil and not seen[fg])
		if fg then
			seen[fg] = true
		end
	end
	local code = hl("RenderMarkdownCode")
	check(prefix .. "code blocks differ from the canvas", code.bg ~= nil and code.bg ~= hl("Normal").bg)
	check(prefix .. "code block backgrounds preserve syntax foregrounds", code.fg == nil)
	for _, group in ipairs({ "Comment", "Keyword", "Function", "DiagnosticWarn", "DiagnosticInfo", "DiagnosticHint" }) do
		check(prefix .. group .. " text contrast", contrast(hl(group).fg, hl("Normal").bg) >= 4.5)
	end
	for _, level in ipairs({ "Error", "Warn", "Info", "Hint" }) do
		local text = hl("DiagnosticVirtualText" .. level)
		check(prefix .. level .. " diagnostic contrast", contrast(text.fg, text.bg) >= 4.5)
	end
	check(prefix .. "visible line numbers", contrast(hl("LineNr").fg, hl("Normal").bg) >= 3)
	check(prefix .. "visible completion selection", contrast(hl("PmenuSel").bg, hl("Pmenu").bg) >= 1.5)
	-- Plugin-provided defaults must not replace the theme, regardless of load order.
	vim.api.nvim_set_hl(0, "BlinkCmpLabelDeprecated", { fg = 0xff00ff, default = true })
	check(prefix .. "plugin defaults preserve deprecation", hl("BlinkCmpLabelDeprecated").strikethrough == true)
end

if #failures > 0 then
	error(table.concat(failures, "\n"))
end
print("PASS: theme readability, semantic roles, plugin states, and repeated variant switching")
vim.cmd("qa!")
