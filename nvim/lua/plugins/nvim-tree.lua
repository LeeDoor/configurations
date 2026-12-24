-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- optionally enable 24-bit colour
vim.opt.termguicolors = true

local config = {
	on_attach = function(bufnr)
		local api = require("nvim-tree.api")
		api.map.on_attach.default(bufnr)

		local disabled = { "[c", "]c", "C", "I", "[e", "]e", "m", "M", "bd", "bt", "bmv", ".", "s" }
		for _, lhs in ipairs(disabled) do
			for _, mode in ipairs({ "n", "x" }) do
				pcall(vim.keymap.del, mode, lhs, { buffer = bufnr })
			end
		end

		-- l: open directory (expand) / open file
		vim.keymap.set("n", "l", function()
			api.node.open.edit()
		end, { buffer = bufnr, desc = "Open directory or file" })

		-- h: wrap/collapse directory, or go to parent
		vim.keymap.set("n", "h", function()
			local node = api.tree.get_node_under_cursor()
			if not node then return end
			if node.type == "directory" and node.open then
				api.node.open.toggle()
			elseif node.parent then
				api.node.navigate.parent()
			end
		end, { buffer = bufnr, desc = "Collapse directory / go to parent" })

		-- L: focus editor window from inside tree
		vim.keymap.set("n", "L", function()
			vim.cmd.wincmd("p")
		end, { buffer = bufnr, desc = "Focus editor window" })

		-- <CR>: change root on directory, open on file
		vim.keymap.set("n", "<CR>", function()
			local node = api.tree.get_node_under_cursor()
			if node and (node.type == "directory" or
				(node.type == "link" and node.fs_stat_target and node.fs_stat_target.type == "directory")) then
				api.tree.change_root_to_node(node)
			else
				api.node.open.edit()
			end
		end, { buffer = bufnr, desc = "Enter directory or open file" })
	end,
	sort = { sorter = "case_sensitive" },
	view = { width = 30 },
	renderer = { group_empty = true },
	filters = { dotfiles = true },
}

require("nvim-tree").setup(config)

local api = require("nvim-tree.api")

-- Shift-h (H): open/focus tree
vim.keymap.set("n", "H", api.tree.open, { desc = "Open/focus file tree" })

-- Shift-l (L): focus editor
vim.keymap.set("n", "L", function()
	vim.cmd.wincmd("p")
end, { desc = "Focus editor window" })

-- <leader>e: toggle tree
vim.keymap.set("n", "<leader>e", api.tree.toggle, { desc = "Toggle file tree" })
