local function map(m, k, v)
	vim.keymap.set(m, k, v, { noremap = true, silent = true })
end

map("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

map('n', '<leader>qq', '<Cmd>wa<CR><Cmd>qa<CR>')
