local map = vim.keymap.set

map("n", "<leader>tt", function()
	require("transparancy").toggle()
end, { noremap = true, silent = true, desc = "Toggle Background Transparency" })

map("n", "<C-n>", "<cmd>NvimTreeToggle<CR>", { noremap = true, silent = true, desc = "Toggle NvimTree" })
