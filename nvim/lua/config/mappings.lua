local function map(m, k, v)
	vim.keymap.set(m, k, v, { noremap = true, silent = true })
end
    
map("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

map('n', '<leader>qq', '<Cmd>wa<CR><Cmd>qa<CR>')
map('n', '<Esc>', '<Cmd>noh<CR>')
map('n', 'q', '<Cmd>q<CR>')
map('n', 'yf', function()
	vim.fn.setreg('+', vim.fn.expand('%:t'))
end)
map('n', 'yp', function()
	vim.fn.setreg('+', vim.fn.expand('%:p'))
end)
map('n', '<leader><leader>', function()
	require('fzf-lua').files()
end)
map('n', '<leader>g', function()
	require('fzf-lua').live_grep()
end)
