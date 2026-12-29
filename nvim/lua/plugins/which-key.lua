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
--	{ '<leader>y', group = 'copy' },
})
