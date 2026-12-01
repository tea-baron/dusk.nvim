-- Color palettes for the `dusk`, `dusk-distilled`, and `dusk-dawn` colorschemes.
-- Dark and light palettes share the exact same semantic keys so every editor UI, diff,
-- Treesitter, and plugin highlight group adapts automatically.

local M = {}

M.dark = {
	-- Base surfaces (from darkest to lightest)
	bg_dim = "#16191d",
	bg0 = "#1c2025", -- Main editor background
	bg1 = "#21262c", -- Floats, popup menus, subtle cursorline
	bg2 = "#2c323a", -- Statusline sections, inline code, subtle highlight
	bg3 = "#363d47", -- Visual selection, active surfaces
	bg4 = "#424a56", -- Subtle guides, dividers
	guide = "#4e5663", -- Inactive indent guides (`SnacksIndent`)
	virtcolumn = "#58606f", -- Column boundary guide (`VirtColumn`)

	-- Foregrounds
	fg = "#e3e2d9", -- Primary text & variables (warm off-white for `dusk`)
	fg_distilled = "#eceef0", -- Crisp neutral-white ink for `dusk-distilled` (mirrors `dusk-dawn` bg0)
	fg_bright = "#ececd5", -- High-contrast text (untracked files, etc.)
	fg_muted = "#c6ccd7", -- Secondary text (directories, subtle UI)
	fg_ui = "#dcdeef", -- Statusline foreground
	kw_muted = "#9aa6b8", -- Cool steel-slate keywords, decorators & builtins (`dusk-distilled`)
	fn_muted = "#d16872", -- Deep rich crimson-rose function & constructor definitions (`dusk-distilled`)
	type_muted = "#d16872", -- Unified crimson-rose types & classes (`dusk-distilled`)
	str_muted = "#d6a465", -- Warm honey-amber strings & static literals (`dusk-distilled`)
	const_muted = "#d6a465", -- Unified honey-amber constants, numbers, booleans & `None` (`dusk-distilled`)
	escape_muted = "#eceef0", -- Crisp white for string escapes inside amber strings
	doc_muted = "#7f8490", -- Docstrings merge with comments (`dusk-distilled`)
	grey = "#7f8490", -- Comments
	punct = "#7f8490", -- Brackets, delimiters, punctuation
	grey_dim = "#595f6f", -- Line numbers, non-text, whitespace
	indent = "#a8a8a8", -- Active indent scope / chunk
	float_border = "#70708f", -- Float & popup borders / muted float text (`dusk`)
	border_muted = "#687282", -- Crisp neutral slate 1px bounding-box borders (`dusk-distilled`)
	pmenu_sel_bg = "#c2c9ff", -- Selected completion item background
	pmenu_sel_fg = "#16191d", -- Selected completion item foreground

	-- Statusline mode pills
	mode_fg = "#1c2025",
	mode_normal_bg = "#7CAAD9",
	mode_insert_bg = "#61a670",
	mode_visual_bg = "#AF86D1",
	mode_replace_bg = "#C96D74",
	mode_command_bg = "#e5c07b",
	mode_other_bg = "#979ED2",

	-- Syntax accents (`dusk` full-detail dark palette)
	red = "#C96D74", -- Keywords, control flow, operators
	orange = "#f39660", -- Builtins, properties/fields, labels
	yellow = "#e5c07b", -- Warnings, titles, UI highlights
	type = "#e5c07b", -- Types, classes, enums, JSX tags, modules
	gold = "#ffcc66", -- Directories, emphasis
	green = "#61a670", -- Diffs, git added, snippets, accents
	string = "#8ab895", -- Soft pastel sage green for strings (`dusk`)
	string_doc = "#7da089", -- Slightly muted sage for docstrings (`dusk`)
	cyan = "#78b5b2", -- Soft muted teal (icons, secondary accents)
	blue = "#7CAAD9", -- Info, secondary accents
	purple = "#AF86D1", -- Functions, methods, decorators
	const = "#979ED2", -- Constants, numbers, booleans, enum members

	-- Diagnostics
	diag_error = "#e06c75",
	diag_warn = "#E5C07B",
	diag_hint = "#98c379",
	diag_info = "#74ade9",

	-- Diff, Git & Replacement
	diff_surface = "#232830",
	diff_staged = "#1e252e",
	diff_resolved = "#1d2627",
	diff_add = "#254231",
	diff_add_token = "#254231",
	diff_delete = "#47242c",
	diff_delete_fg = "#b8a8ad",
	diff_delete_token_bg = "#47242c",
	diff_delete_token_fg = "#f2cfd5",
	diff_change = "#212e3d",
	diff_text = "#324c69",
	git_add = "#61a670",
	git_change = "#e5c07b",
	git_delete = "#e06c75",
	replace_add_fg = "#f2fbf5",
	replace_add_bg = "#2e6e48",
	replace_del_fg = "#ffe4e8",
	replace_del_bg = "#7a2c3b",

	-- Search & Match
	search_bg = "#3e4b5b",
	inc_search_bg = "#e5c07b",
	inc_search_fg = "#1c2025",

	-- 16-color ANSI terminal palette (slots 0-15)
	ansi = {
		"#121519", -- 0  black (recessed pill & fzf selection surface below `#1c2025`)
		"#f28891", -- 1  red (bright coral-crimson)
		"#82cf8c", -- 2  green (crisp forest-mint)
		"#d6a465", -- 3  yellow (honey-amber)
		"#d6a465", -- 4  blue (honey-amber literal accent)
		"#af86d1", -- 5  magenta (lavender)
		"#78b5b2", -- 6  cyan (pastel teal)
		"#dcdfe6", -- 7  white (crisp light metadata fg)
		"#8b92a1", -- 8  bright black (grey)
		"#fa98a0", -- 9  bright red (vivid coral)
		"#98db9f", -- 10 bright green (bright sage)
		"#7caad9", -- 11 bright yellow (directory icon accent: Snacks steel-blue in dark)
		"#d6a465", -- 12 bright blue (honey-amber)
		"#c29de0", -- 13 bright magenta (bright lavender)
		"#8ec7c4", -- 14 bright cyan (bright teal)
		"#f5f7fa", -- 15 bright white (alabaster fg)
	},
}

-- Daylight twin of `dusk-distilled`: calm neutral stone-grey paper + crisp ink (`:colorscheme dusk-dawn`)
M.light = {
	-- Base surfaces (clean neutral stone-grey — low glare, zero chromatic tint)
	bg_dim = "#dadde2", -- Tabline fill, recessed chrome
	bg0 = "#eceef0", -- Main editor background (clean neutral stone paper)
	bg1 = "#e2e5e9", -- Floats, popup menus, cursorline, statusline
	bg2 = "#d7dbe1", -- Statusline sections, inline code, active list row
	bg3 = "#c9ced6", -- Visual selection, active surfaces
	bg4 = "#7d8594", -- Split dividers, window separators, table borders
	guide = "#9aa2b0", -- Inactive indent guides (`SnacksIndent`)
	virtcolumn = "#8c94a3", -- Column boundary guide (`VirtColumn`)

	-- Foregrounds (adapted for crisp ink contrast on `#eceef0`)
	fg = "#0b0d11", -- Primary text & variables (razor-sharp near-black ink)
	fg_bright = "#050608", -- High-contrast headings & active labels
	fg_muted = "#464d59", -- Secondary text, directories, popup labels
	fg_ui = "#1b1f26", -- Statusline foreground
	kw_muted = "#0b0d11", -- Bold near-black ink keywords & `self`/`cls`/`this` (`dusk-dawn`)
	kw_bold = true, -- Differentiate control flow by weight instead of extra hue
	fn_muted = "#59269e", -- Royal indigo-violet function & constructor definitions
	fn_bold = true, -- Give function definitions crisp ink weight on light paper
	type_bold = true, -- Match function crispness on royal purple types & classes
	str_muted = "#853706", -- Rich burnt amber-orange strings & static literals
	const_muted = "#853706", -- Unified burnt amber-orange constants, numbers, booleans & `None`
	escape_muted = "#0b0d11", -- Crisp dark ink for string escapes (`\n`, `\22`) inside amber strings
	doc_muted = "#505763", -- Deeper cool slate docstrings for comfortable multi-line reading
	grey = "#5b626e", -- Comments
	punct = "#7f8794", -- Lighter recessive operators, brackets, delimiters & punctuation
	grey_dim = "#747c8a", -- Line numbers, non-text, whitespace
	indent = "#565e6b", -- Active indent scope / chunk
	float_border = "#48505e", -- Crisp float & popup borders
	border_muted = "#48505e", -- Crisp dark slate 1px bounding-box borders (`dusk-dawn`)
	pmenu_sel_bg = "#c8d7f2", -- Pastel sky-periwinkle completion selection
	pmenu_sel_fg = "#162136", -- Crisp navy text on selection

	-- Statusline mode pills (clean pastel washes with crisp dark ink)
	mode_fg = "#0b0d11",
	mode_normal_bg = "#bad4f2",
	mode_insert_bg = "#bae0c6",
	mode_visual_bg = "#d4c0ee",
	mode_replace_bg = "#eebbc5",
	mode_command_bg = "#ebd69b",
	mode_other_bg = "#bddbe3",

	-- Semantic & UI accents (`dusk-dawn`)
	red = "#8f1d2e", -- Deep burgundy-crimson (errors, UI accents)
	orange = "#b3541e", -- Warm sienna (UI/headings/icons)
	yellow = "#964008", -- Deep burnt amber-orange (warnings, titles, UI highlights)
	type = "#59269e", -- Royal indigo-violet (bold, unified with function definitions)
	gold = "#964008", -- Directories, emphasis
	green = "#076325", -- Vivid forest green (git added, diffs, ok)
	string = "#853706", -- Rich burnt amber-orange strings
	string_doc = "#505763", -- Calm slate docstrings (italic)
	cyan = "#1e747a", -- Calm deep teal (icons, resolved diffs, secondary accents)
	blue = "#1f629c", -- Crisp cerulean blue (info, secondary accents)
	purple = "#59269e", -- Rich royal indigo-violet (UI headings, which-key, ANSI)
	const = "#853706", -- Rich burnt amber-orange constants & links

	-- Diagnostics (vivid enough to stand out cleanly from syntax & comments)
	diag_error = "#c2213b",
	diag_warn = "#a35c00",
	diag_hint = "#1f7a52",
	diag_info = "#1d65a6",

	-- Diff, Git & Replacement (clean pastel washes on light grey)
	diff_surface = "#e3e6ea",
	diff_staged = "#d2dff0",
	diff_resolved = "#cee5e8",
	diff_add = "#d2e8d9",
	diff_add_token = "#aedbba",
	diff_delete = "#efd4da",
	diff_delete_fg = "#704b54",
	diff_delete_token_bg = "#e5aeb8",
	diff_delete_token_fg = "#5c0f1e",
	diff_change = "#d3e0f2",
	diff_text = "#b4cceb",
	git_add = "#156333",
	git_change = "#8a5600",
	git_delete = "#c21f39",
	replace_add_fg = "#0d4020",
	replace_add_bg = "#aadbbd",
	replace_del_fg = "#611020",
	replace_del_bg = "#ebaeb9",

	-- Search & Match
	search_bg = "#c4daf5",
	inc_search_bg = "#e8c25c",
	inc_search_fg = "#1d180a",

	-- File & folder icons (softer medium-contrast tones for solid filled glyphs)
	icon_azure = "#3b73a8",
	icon_blue = "#6c5ca8",
	icon_cyan = "#2e7d82",
	icon_green = "#387a4e",
	icon_grey = "#686f7b",
	icon_orange = "#b8642d",
	icon_purple = "#8259b0",
	icon_red = "#a84856",
	icon_yellow = "#9e6d24",

	-- 16-color ANSI terminal palette tuned for `#eceef0` (matches WezTerm `dusk-dawn`)
	ansi = {
		"#d7dbe1", -- 0  black (bg2 surface for pills & fzf selection)
		"#730f20", -- 1  red (deep dark garnet)
		"#054f1d", -- 2  green (deep emerald-pine)
		"#6e2c04", -- 3  yellow (deep burnt amber-orange for high contrast on `#eceef0`)
		"#6e2c04", -- 4  blue (deep burnt amber-orange literal accent)
		"#59269e", -- 5  magenta (royal purple)
		"#16686e", -- 6  cyan (deep teal)
		"#3a414d", -- 7  white (crisp slate metadata fg)
		"#434a57", -- 8  bright black (darker high-contrast secondary grey)
		"#a3152c", -- 9  bright red (deep error red)
		"#0d5e2b", -- 10 bright green (deep emerald)
		"#3b73a8", -- 11 bright yellow (directory icon accent: Snacks steel-blue in light)
		"#6e2c04", -- 12 bright blue (deep burnt amber-orange)
		"#6f3ab8", -- 13 bright magenta (bright royal purple)
		"#1c767d", -- 14 bright cyan (bright teal)
		"#0b0d11", -- 15 bright white (crisp ink so SGR 97 stays readable on light)
	},
}

return M
