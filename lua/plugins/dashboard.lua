return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		dashboard = {
			width = 75,
			pane_gap = 10,
			autokeys = "1234567890abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ",
			preset = {
				keys = {
					{
						key = "f",
						desc = "Files",
						hidden = true,
						action = ":lua Snacks.dashboard.pick('files')",
					},
					{
						key = "r",
						desc = "Recent",
						hidden = true,
						action = ":lua Snacks.dashboard.pick('oldfiles')",
					},
					{
						key = "c",
						desc = "Config",
						hidden = true,
						action = function()
							require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
						end,
					},
					{
						key = "l",
						desc = "Lazy",
						hidden = true,
						action = ":Lazy",
					},
					{
						key = "q",
						desc = "Quit",
						hidden = true,
						action = ":qa",
					},
				},
			},
			formats = {
				key = { "" },
				file = function(item)
					return {
						{ item.key, hl = "key" },
						{ " " },
						{ item.file:sub(2):match("^(.*[/])") or "", hl = "NonText" },
						{ item.file:match("([^/]+)$") or item.file, hl = "Normal" },
					}
				end,
				icon = { "" },
			},
			sections = {
				{
					pane = 1,
					section = "terminal",
					cmd = "img2art "
						.. vim.fn.stdpath("config")
						.. "/images/hq.png --threshold 40 --scale .34 --quant 16 --with-color",
					height = 27,
					width = 100,
					indent = 0,
				},
				{
					pane = 2,
					indent = 15,
					{
						{ section = "startup", padding = 1 },
						{ text = "" },
						{
							text = {
								{ "    ", hl = "DiagnosticHint" },
								{ "[F] Files", hl = "Normal" },
								{ "", width = 20 },
								{ "    ", hl = "DiagnosticHint" },
								{ "[R] Recent", hl = "Normal" },
							},
						},
						{ text = "", padding = 1 },
						{
							text = {
								{ "    ", hl = "Number" },
								{ "[C] Config", hl = "Normal" },
								{ "", width = 19 },
								{ "󰒲    ", hl = "Label" },
								{ "[L] Lazy", hl = "Normal" },
							},
						},
						{ text = "", padding = 1 },
						{
							text = {
								{ "    ", hl = "Number" },
								{ "[Q] Quit", hl = "Normal" },
							},
						},
					},
					{ text = "", padding = 2 },
					{ title = "Projects", padding = 1, indent = 15 },
					{ section = "projects", limit = 5, padding = 2, indent = 15 },
					{ title = "Recent Files", padding = 1, indent = 15 },
					{ section = "recent_files", limit = 8, padding = 2, indent = 15 },
				},
				{ section = "keys", hidden = true },
			},
		},
	},
}
