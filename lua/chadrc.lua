-- lua/chadrc.lua
local stl_utils = require("nvchad.stl.utils")
local raw_stbufnr = stl_utils._nvim_tree_raw_stbufnr or stl_utils.stbufnr
stl_utils._nvim_tree_raw_stbufnr = raw_stbufnr

local function statusline_buffer()
	local bufnr = raw_stbufnr()
	if vim.bo[bufnr].filetype ~= "NvimTree" then
		return bufnr
	end

	local alternate = tonumber(vim.fn.bufnr("#"))
	if
		alternate
		and alternate > 0
		and vim.api.nvim_buf_is_valid(alternate)
		and vim.bo[alternate].buftype == ""
		and vim.bo[alternate].filetype ~= "NvimTree"
	then
		return alternate
	end

	return bufnr
end

-- All built-in NvChad modules use stbufnr(), not only the file module.
stl_utils.stbufnr = statusline_buffer

local function relative_file()
	local bufnr = statusline_buffer()
	local path = vim.api.nvim_buf_get_name(bufnr)
	local name = path == "" and "Empty" or path:match("([^/\\]+)[/\\]*$")
	local icon = ""

	if name ~= "Empty" then
		local devicons_ok, devicons = pcall(require, "nvim-web-devicons")
		if devicons_ok then
			icon = devicons.get_icon(name) or icon
		end

		local project_root = vim.uv.cwd()
		local relative = project_root and vim.fs.relpath(project_root, path)
		local project_name = project_root and vim.fn.fnamemodify(project_root, ":t")

		if relative and project_name and project_name ~= "" then
			name = project_name .. "/" .. relative
		end
	end

	local config = require("nvconfig").ui.statusline
	local separators = type(config.separator_style) == "table" and config.separator_style
		or stl_utils.separators[config.separator_style]

	return "%#St_file# "
		.. icon
		.. "%#St_file# "
		.. name
		.. (config.separator_style == "default" and " " or "")
		.. "%#St_file_sep#"
		.. separators.right
end

local function stable_cursor()
	local bufnr = statusline_buffer()
	local winid = vim.fn.bufwinid(bufnr)
	if winid == -1 or not vim.api.nvim_win_is_valid(winid) then
		winid = vim.g.statusline_winid
	end

	local position = vim.api.nvim_win_get_cursor(winid)
	local config = require("nvconfig").ui.statusline
	local separators = type(config.separator_style) == "table" and config.separator_style
		or stl_utils.separators[config.separator_style]

	return "%#St_pos_sep#"
		.. separators.left
		.. "%#St_pos_icon# %#St_pos_text# "
		.. position[1]
		.. "/"
		.. (position[2] + 1)
		.. " "
end

local M = {}

M.base46 = {
	theme = "posterpole",
	transparent = true,
	theme_toggle = { "kanagawa-dragon", "posterpole" },
}

M.ui = {
	tabufline = {
		enabled = true,
		lazyload = true,
	},
	statusline = {
		theme = "default",
		separator_style = "round",
		modules = {
			file = relative_file,
			cursor = stable_cursor,
		},
	},
}

return M
