local M = {}

local groups = {
	-- Core editor
	"Normal",
	"NormalNC",
	"SignColumn",
	"LineNr",
	"LineNrAbove",
	"LineNrBelow",
	"FoldColumn",
	"EndOfBuffer",
	"WinSeparator",
	"VertSplit",
	"MsgArea",

	-- Floats & popups
	"NormalFloat",
	"FloatBorder",
	"FloatTitle",
	"Pmenu",
	"PmenuSbar",
	"PmenuThumb",

	-- Bars
	"StatusLine",
	"StatusLineNC",
	"TabLine",
	"TabLineFill",
	"WinBar",
	"WinBarNC",

	-- Common plugins (safe even before installed)
	"NvimTreeNormal",
	"NvimTreeNormalNC",
	"NvimTreeEndOfBuffer",
	"NvimTreeWinSeparator",
	"TelescopeNormal",
	"TelescopeBorder",
	"TelescopePromptNormal",
	"TelescopePromptBorder",
	"TelescopeResultsNormal",
	"TelescopeResultsBorder",
	"TelescopePreviewNormal",
	"TelescopePreviewBorder",
}

local function clear_bg(group)
	local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = group, link = false })
	if not ok then
		return
	end

	hl = vim.tbl_extend("force", {}, hl)
	hl.bg = "NONE"
	hl.ctermbg = "NONE"
	vim.api.nvim_set_hl(0, group, hl)
end

function M.apply()
	for _, group in ipairs(groups) do
		clear_bg(group)
	end
end

function M.enable()
	vim.g.transparency = true
	M.apply()
end

function M.disable()
	vim.g.transparency = false
	vim.cmd.colorscheme(vim.g.selected_colorscheme or vim.g.colors_name or "default")
end

function M.toggle()
	if vim.g.transparency then
		M.disable()
	else
		M.enable()
	end
end

local group = vim.api.nvim_create_augroup("UserTransparency", { clear = true })

vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter" }, {
	group = group,
	callback = function()
		if vim.g.transparency then
			M.apply()
		end
	end,
})

M.enable()

return M
