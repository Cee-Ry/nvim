local map = vim.keymap.set

map("n", "<leader>tt", function()
	require("transparancy").toggle()
end, { noremap = true, silent = true, desc = "Toggle Background Transparency" })

map("n", "<leader>th", "<cmd>Telescope colorscheme<CR>", { noremap = true, silent = true, desc = "Select Theme" })

-- Shared NvimTree across all tabs
local function tree_win_in_tab(tab)
	for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
		if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "NvimTree" then
			return win
		end
	end
	return nil
end

local function other_win_in_tab(tab, exclude)
	for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
		if win ~= exclude then
			return win
		end
	end
	return nil
end

local function set_tree_all(open)
	local cur_tab = vim.api.nvim_get_current_tabpage()
	local cur_win = vim.api.nvim_get_current_win()

	for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
		local tree_win = tree_win_in_tab(tab)
		if open and not tree_win then
			local focus = vim.api.nvim_tabpage_get_win(tab)
			vim.api.nvim_set_current_tabpage(tab)
			vim.cmd("NvimTreeOpen")
			if vim.api.nvim_win_is_valid(focus) then
				vim.api.nvim_set_current_win(focus)
			end
		elseif not open and tree_win then
			local focus = other_win_in_tab(tab, tree_win) or vim.api.nvim_tabpage_get_win(tab)
			vim.api.nvim_set_current_tabpage(tab)
			vim.api.nvim_set_current_win(tree_win)
			vim.cmd("NvimTreeClose")
			if vim.api.nvim_win_is_valid(focus) then
				vim.api.nvim_set_current_win(focus)
			end
		end
	end

	vim.api.nvim_set_current_tabpage(cur_tab)
	if open then
		local tree_win = tree_win_in_tab(cur_tab)
		if tree_win then
			vim.api.nvim_set_current_win(tree_win)
		end
	elseif vim.api.nvim_win_is_valid(cur_win) then
		vim.api.nvim_set_current_win(cur_win)
	else
		local win = vim.api.nvim_tabpage_get_win(cur_tab)
		if vim.api.nvim_win_is_valid(win) then
			vim.api.nvim_set_current_win(win)
		end
	end
end

local function find_dashboard()
	for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
		for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
			local buf = vim.api.nvim_win_get_buf(win)
			if vim.b[buf].snacks_main then
				return { buf = buf, tab = tab }
			end
		end
	end
	return nil
end

local dashboard_tab = nil

local function toggle_tree()
	local opening = tree_win_in_tab(vim.api.nvim_get_current_tabpage()) == nil

	if opening then
		local dash = find_dashboard()
		if dash then
			-- Delete the dashboard before the tree resizes the window, so it does not render at a bad size.
			dashboard_tab = dash.tab
			vim.api.nvim_buf_delete(dash.buf, { force = true })
		end
	end

	set_tree_all(opening)

	-- Bring the dashboard back at full size after the tree closes.
	if not opening and dashboard_tab then
		local tab = dashboard_tab
		dashboard_tab = nil
		vim.schedule(function()
			if not vim.api.nvim_tabpage_is_valid(tab) then
				return
			end
			if vim.api.nvim_get_current_tabpage() ~= tab then
				return
			end
			-- Do not cover an open file. Only restore the dashboard over an empty buffer.
			local buf = vim.api.nvim_get_current_buf()
			if
				vim.api.nvim_buf_get_name(buf) ~= ""
				or vim.bo[buf].filetype ~= ""
				or vim.bo[buf].buftype ~= ""
			then
				return
			end
			pcall(function()
				require("snacks").dashboard.open()
			end)
		end)
	end
end

map("n", "<C-n>", toggle_tree, { noremap = true, silent = true, desc = "Toggle NvimTree" })

local function new_tab()
	local tree_open = tree_win_in_tab(vim.api.nvim_get_current_tabpage()) ~= nil
	vim.cmd("tabnew")
	if tree_open then
		vim.cmd("NvimTreeOpen")
		vim.cmd("wincmd p")
	end
end

map("n", "<leader>n", new_tab, { noremap = true, silent = true, desc = "New Tab" })

-- Navigate through tabs
map("n", "<A-Tab>", "<cmd>tabnext<CR>", { noremap = true, silent = true, desc = "Next Tab" })
map("t", "<A-Tab>", "<cmd>tabnext<CR>", { noremap = true, silent = true, desc = "Next Tab" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { noremap = true, silent = true, desc = "Go to Left Window" })
map("n", "<C-l>", "<C-w>l", { noremap = true, silent = true, desc = "Go to Right Window" })
map("t", "<C-h>", "<C-\\><C-n><C-w>h", { noremap = true, silent = true, desc = "Go to Left Window" })
map("t", "<C-l>", "<C-\\><C-n><C-w>l", { noremap = true, silent = true, desc = "Go to Right Window" })

-- Floating terminal toggle
local float_buf = nil
local float_win = nil

local function toggle_float_term()
	if float_win and vim.api.nvim_win_is_valid(float_win) then
		vim.api.nvim_win_hide(float_win)
		return
	end

	if not (float_buf and vim.api.nvim_buf_is_valid(float_buf)) then
		float_buf = vim.api.nvim_create_buf(false, true)
		vim.bo[float_buf].bufhidden = "hide"
	end

	local width = math.floor(vim.o.columns * 0.5)
	local height = math.floor(vim.o.lines * 0.5)
	float_win = vim.api.nvim_open_win(float_buf, true, {
		relative = "editor",
		row = math.floor((vim.o.lines - height) / 2),
		col = math.floor((vim.o.columns - width) / 2),
		width = width,
		height = height,
		style = "minimal",
		border = "rounded",
	})

	if vim.b[float_buf].terminal_job_id == nil then
		vim.fn.termopen(vim.o.shell)

		-- Clear the screen after the shell has loaded, so the fastfetch banner is removed.
		local buf = float_buf
		local job = vim.b[buf].terminal_job_id
		local last, stable = "", 0
		local timer = vim.uv.new_timer()
		timer:start(200, 200, vim.schedule_wrap(function()
			if not vim.api.nvim_buf_is_valid(buf) then
				timer:stop()
				timer:close()
				return
			end
			local lines = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), "\n")
			if lines ~= "" and lines == last then
				stable = stable + 1
				-- The output did not change for about 600 ms, so the shell is ready.
				if stable >= 3 then
					timer:stop()
					timer:close()
					if vim.fn.jobwait({ job }, 0)[1] == -1 then
						vim.api.nvim_chan_send(job, "clear\r")
					end
				end
			else
				last = lines
				stable = 0
			end
		end))
	end

	vim.cmd("startinsert")
end

map({ "n", "t" }, "<A-t>", toggle_float_term, { noremap = true, silent = true, desc = "Toggle Floating Terminal" })

-- Vertical split
map("n", "<leader>v", "<cmd>vsplit<CR>", { noremap = true, silent = true, desc = "Vertical Split" })

-- Telescope shortcuts (copied from reference config)
map("n", "<leader>fr", function()
	require("telescope.builtin").oldfiles()
end, { desc = "Recent Files" })

map("n", "<leader>fp", function()
	require("telescope").extensions.projects.projects({})
end, { desc = "Find Projects" })

map("n", "<leader>fc", function()
	require("telescope.builtin").find_files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Configuration" })
