local map = vim.keymap.set

map("n", "<leader>tt", function()
	require("transparancy").toggle()
end, { noremap = true, silent = true, desc = "Toggle Background Transparency" })
