local state_file = vim.fn.stdpath("state") .. "/colorscheme"
local default_theme = "posterpole"

local function save_theme(name)
	vim.g.selected_colorscheme = name
	local dir = vim.fn.fnamemodify(state_file, ":h")
	vim.fn.mkdir(dir, "p")
	local f = io.open(state_file, "w")
	if f then
		f:write(name)
		f:close()
	end
end

local function load_theme()
	local f = io.open(state_file, "r")
	if not f then
		return default_theme
	end
	local name = vim.trim(f:read("*a") or "")
	f:close()
	return name ~= "" and name or default_theme
end

local function apply_saved_theme()
	local theme = load_theme()
	local ok = pcall(vim.cmd.colorscheme, theme)
	if ok then
		vim.g.selected_colorscheme = theme
		return
	end
	vim.g.selected_colorscheme = default_theme
	vim.cmd.colorscheme(default_theme)
end

return {
	{
		"xero/miasma.nvim",
		lazy = false,
		priority = 1000,
	},
	{
		"rebelot/kanagawa.nvim",
		lazy = false,
		priority = 1000,
	},
	{
		"ilof2/posterpole.nvim",
		lazy = false,
		priority = 999,
		config = function()
			require("posterpole").setup({
				transparent = false,
				dim_inactive = false,
				lualine = {
					transparent = true,
				},
			})
			apply_saved_theme()
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		cmd = "Telescope",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		opts = function()
			local actions = require("telescope.actions")
			local action_state = require("telescope.actions.state")

			return {
				pickers = {
					colorscheme = {
						enable_preview = true,
						attach_mappings = function(prompt_bufnr, map)
							local function confirm()
								local selection = action_state.get_selected_entry()
								if selection and selection.value then
									save_theme(selection.value)
								end
								actions.select_default(prompt_bufnr)
							end

							map({ "i", "n" }, "<CR>", confirm)
							return true
						end,
					},
				},
			}
		end,
	},
}
