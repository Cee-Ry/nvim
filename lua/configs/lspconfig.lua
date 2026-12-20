local nvlsp = require("nvchad.configs.lspconfig")

vim.lsp.config("*", {
	on_init = nvlsp.on_init,
	on_attach = nvlsp.on_attach,
	capabilities = nvlsp.capabilities,
})

vim.lsp.enable({
	"html",
	"cssls",
	"ts_ls",
	"luals",
	"clangd",
})

