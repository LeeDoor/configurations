require('which-key').setup({
	-- Show the popup after starting a mapping prefix (for example, <leader>).
	-- Keep the delay short so the hints feel immediate without interrupting typing.
	delay = 300,
})

-- Open the full mapping list for the current buffer, including buffer-local
-- mappings such as nvim-tree's file actions.
vim.keymap.set('n', '<C-Space>', function()
	require('which-key').show()
end, { desc = 'Show all keymaps' })

require('which-key').add({
	{ '<leader>y', group = 'copy' },
	{ '<leader>yf', desc = 'Copy file name' },
	{ '<leader>yp', desc = 'Copy full file path' },
	{ '<leader>yy', desc = 'Copy file name and line' },
	{ '<leader>g', group = 'search' },
	{ '<leader>c', group = 'clang' },
	{ '<leader>cf', desc = 'Format buffer with clang-format' },
	{ '<leader>b', group = 'buffers' },
	{ '<leader>bo', desc = 'Close other tabs' },
	{ '<leader>bp', desc = 'Pin or unpin tab' },
	{ '<leader>bP', desc = 'Close all unpinned tabs' },
	{ '<leader>bj', desc = 'Jump to tab by key' },
	{ '<leader>bH', desc = 'Move tab left' },
	{ '<leader>bL', desc = 'Move tab right' },
	{ '<leader>l', group = 'LSP' },
	{ '<leader>q', group = 'quit' },
})
