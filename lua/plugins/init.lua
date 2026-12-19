return {
	{
		"nvim-tree/nvim-tree.lua",
		cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeOpen" },
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		init = function()
			vim.g.loaded_netrw = 1
			vim.g.loaded_netrwPlugin = 1
		end,
		opts = {
			sync_root_with_cwd = false,
			respect_buf_cwd = false,
			update_focused_file = {
				enable = true,
				update_root = false,
			},
			prefer_startup_root = true,
			filters = {
				custom = { "^node_modules$", "^target$", "^build$", "^dist$", "^out$" },
				dotfiles = false,
			},
			git = {
				ignore = false,
			},
			on_attach = function(bufnr)
				local api = require("nvim-tree.api")
				local function opts(desc)
					return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
				end
				api.config.mappings.default_on_attach(bufnr)
				vim.keymap.set("n", "l", api.node.open.edit, opts("Open"))
				vim.keymap.set("n", "h", api.node.navigate.parent_close, opts("Close Directory"))
				vim.keymap.set("n", "<CR>", api.node.open.edit, opts("Open"))
			end,
			view = {
				adaptive_size = true,
				side = "left",
			},
			renderer = {
				indent_markers = {
					enable = false,
				},
			},
		},
	},
}
