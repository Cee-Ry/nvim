return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			-- Give LSP servers the extra features that blink.cmp supports (snippets, resolve, etc.)
			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			-- Each server below only starts in the filetypes listed for it.
			-- The filetypes table is the filter: Neovim starts the server only when
			-- the current buffer has one of those filetypes, so clangd never starts
			-- in a CSS file, bashls never starts in a TypeScript file, and so on.

			-- C / C++ (also Objective-C and CUDA, which use the same clangd server)
			vim.lsp.config("clangd", {
				filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
			})

			-- Bash / shell scripts
			vim.lsp.config("bashls", {
				filetypes = { "sh", "bash", "zsh" },
			})

			-- JavaScript / TypeScript (plain and .jsx / .tsx)
			vim.lsp.config("ts_ls", {
				filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
			})

			-- HTML
			vim.lsp.config("html", {
				filetypes = { "html" },
			})

			-- CSS / SCSS / LESS
			vim.lsp.config("cssls", {
				filetypes = { "css", "scss", "less" },
				settings = {
					css = { validate = true, lint = { unknownAtRules = "ignore" } },
					scss = { validate = true, lint = { unknownAtRules = "ignore" } },
					less = { validate = true, lint = { unknownAtRules = "ignore" } },
				},
			})

			-- Go (copied from reference config)
			vim.lsp.config("gopls", {
				filetypes = { "go", "gomod", "gowork", "gotmpl" },
				root_markers = { "go.work", "go.mod", ".git" },
			})

			-- Only enable a server if its program is installed on this machine.
			local servers = {
				clangd = "clangd",
				bashls = "bash-language-server",
				ts_ls = "typescript-language-server",
				html = "vscode-html-language-server",
				cssls = "vscode-css-language-server",
				gopls = "gopls",
			}

			for name, bin in pairs(servers) do
				if vim.fn.executable(bin) == 1 then
					vim.lsp.enable(name)
				end
			end
		end,
	},
	{
		-- Go plugin (copied from reference config).
		"ray-x/go.nvim",
		dependencies = {
			"ray-x/guihua.lua",
			"neovim/nvim-lspconfig",
			"nvim-treesitter/nvim-treesitter",
		},
		config = function()
			require("go").setup({
				lsp_codelens = false,
			})
		end,
		event = { "CmdlineEnter" },
		ft = { "go", "gomod" },
		build = "go install golang.org/x/tools/gopls@latest",
	},
	{
		-- Autocompletion menu: LSP items, snippets, file paths and words from the buffer.
		"saghen/blink.cmp",
		version = "1.*",
		event = { "InsertEnter" },
		dependencies = {
			-- Snippet collection used by the "snippets" source.
			"rafamadriz/friendly-snippets",
		},
		opts = {
			-- 'enter' preset: Enter accepts the highlighted item while the menu is open
			-- (and makes a new line when the menu is closed). C-space opens the menu,
			-- C-n/C-p select, C-e hides, C-y also accepts.
			keymap = { preset = "enter" },
			appearance = { nerd_font_variant = "mono" },
			completion = {
				documentation = { auto_show = true },
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
		},
	},
}
