local palettes = require("dusk.palettes")
local groups = require("dusk.groups")

local M = {}

local SCHEMES = {
	dusk = { background = "dark", style = "full" },
	["dusk-distilled"] = { background = "dark", style = "minimal" },
	["dusk-dawn"] = { background = "light", style = "minimal" },
}

local user_opts = {
	dark_terminal = true,
	overrides = nil,
}

---@class dusk.Config
---@field dark_terminal? boolean Keep embedded terminal highlights & ANSI palette dark even in `dusk-dawn` (default: true)
---@field overrides? fun(highlights: table<string, vim.api.keyset.highlight>, palette: table) Optional hook to adjust highlight specs before applying

---@param opts? dusk.Config
function M.setup(opts)
	user_opts = vim.tbl_deep_extend("force", user_opts, opts or {})
end

---@param variant? "dark"|"light"
---@return table
function M.palette(variant)
	local key = variant or vim.o.background
	return palettes[key] or palettes.dark
end

---@param p table
local function set_terminal_colors(p)
	-- Neovim only reads `g:terminal_color_0..15` during `TermOpen`, so keeping the dark
	-- ANSI palette active prevents already-open terminal buffers from clashing across dark/light switches.
	local ansi = (user_opts.dark_terminal and palettes.dark.ansi) or p.ansi or palettes.dark.ansi
	if not ansi then
		return
	end
	for i, color in ipairs(ansi) do
		vim.g["terminal_color_" .. (i - 1)] = color
	end
end

---@param name? "dusk"|"dusk-distilled"|"dusk-dawn"
function M.load(name)
	local scheme_name = name or (vim.o.background == "light" and "dusk-dawn" or "dusk-distilled")
	local spec = SCHEMES[scheme_name] or SCHEMES["dusk-distilled"]
	local p = palettes[spec.background] or palettes.dark

	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	vim.o.termguicolors = true
	vim.o.background = spec.background
	vim.g.colors_name = scheme_name

	local highlights = groups.build(p, {
		style = spec.style,
		dark_terminal = user_opts.dark_terminal,
	})
	if type(user_opts.overrides) == "function" then
		user_opts.overrides(highlights, p)
	end

	for hl_name, hl_spec in pairs(highlights) do
		vim.api.nvim_set_hl(0, hl_name, hl_spec)
	end
	set_terminal_colors(p)
end

return M
