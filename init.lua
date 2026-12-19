vim.g.mapleader = " "

require("configs.editor")
require("options")
require("transparancy")

vim.schedule(function()
	require("mappings")
end)
