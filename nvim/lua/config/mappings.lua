local function map(m, k, v)
	vim.keymap.set(m, k, v, { noremap = true, silent = true })
end
    
map("", "<Space>", "<Nop>")
vim.g.mapleader = " "
vim.g.maplocalleader = " "

map('n', '<leader>qq', '<Cmd>wa<CR><Cmd>qa<CR>')
map('n', '<Esc>', '<Cmd>noh<CR>')
map('n', 'q', '<Cmd>BufferClose<CR>')
map('n', 'yf', function()
	vim.fn.setreg('+', vim.fn.expand('%:t'))
end)
map('n', 'yp', function()
	vim.fn.setreg('+', vim.fn.expand('%:p'))
end)
vim.keymap.set('n', '<leader>yf', function()
	vim.fn.setreg('+', vim.fn.expand('%:t'))
end, { noremap = true, silent = true, desc = 'Copy file name' })
vim.keymap.set('n', '<leader>yp', function()
	vim.fn.setreg('+', vim.fn.expand('%:p'))
end, { noremap = true, silent = true, desc = 'Copy full file path' })
vim.keymap.set('n', '<leader>yy', function()
	vim.fn.setreg('+', string.format('%s:%d', vim.fn.expand('%:t'), vim.fn.line('.')))
end, { noremap = true, silent = true, desc = 'Copy file name and line' })
vim.keymap.set('n', '<leader><leader>', function()
	require('telescope.builtin').find_files()
end, { noremap = true, silent = true, desc = 'Find files' })
map('n', '<leader>g', function()
	require('telescope.builtin').live_grep()
end)
vim.keymap.set('n', '<leader>a', function()
	require('config.switch_source_header').switch()
end, { noremap = true, silent = true, desc = 'Switch source/header file' })

vim.keymap.set('n', '<C-h>', '<Cmd>BufferPrevious<CR>', { silent = true, desc = 'Previous tab' })
vim.keymap.set('n', '<C-l>', '<Cmd>BufferNext<CR>', { silent = true, desc = 'Next tab' })
vim.keymap.set('n', '<leader>bo', '<Cmd>BufferCloseAllButCurrent<CR>', { silent = true, desc = 'Close other tabs' })
vim.keymap.set('n', '<leader>bp', '<Cmd>BufferPin<CR>', { silent = true, desc = 'Pin or unpin tab' })
vim.keymap.set('n', '<leader>bP', '<Cmd>BufferCloseAllButPinned<CR>', { silent = true, desc = 'Close all unpinned tabs' })
vim.keymap.set('n', '<leader>bj', '<Cmd>BufferPick<CR>', { silent = true, desc = 'Jump to tab by key' })
vim.keymap.set('n', '<leader>bH', '<Cmd>BufferMovePrevious<CR>', { silent = true, desc = 'Move tab left' })
vim.keymap.set('n', '<leader>bL', '<Cmd>BufferMoveNext<CR>', { silent = true, desc = 'Move tab right' })

-- LSP actions are buffer-local and are installed only after a server attaches.
local clangd_format_group = vim.api.nvim_create_augroup('clangd_format_on_save', { clear = true })

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(event)
		local opts = { buffer = event.buf, silent = true }
		local client = vim.lsp.get_client_by_id(event.data.client_id)
		if client and client.name == 'clangd' then
			local clangd_ns = vim.lsp.diagnostic.get_namespace(client.id)
			vim.keymap.set('n', '<leader>Z', function()
				local enabled = vim.diagnostic.is_enabled({ bufnr = event.buf, ns_id = clangd_ns })
				vim.diagnostic.enable(not enabled, { bufnr = event.buf, ns_id = clangd_ns })
				vim.notify('clangd diagnostics ' .. (enabled and 'disabled' or 'enabled'))
			end, vim.tbl_extend('force', opts, { desc = 'Toggle clangd diagnostics' }))
		end
		vim.api.nvim_clear_autocmds({ group = clangd_format_group, buffer = event.buf })
		vim.api.nvim_create_autocmd('BufWritePre', {
			group = clangd_format_group,
			buffer = event.buf,
			callback = function()
				if #vim.lsp.get_clients({ bufnr = event.buf, name = 'clangd' }) > 0 then
					vim.lsp.buf.format({
						bufnr = event.buf,
						filter = function(client)
							return client.name == 'clangd'
						end,
					})
				end
			end,
		})
		vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
		vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
		vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
		vim.keymap.set('n', 'gy', vim.lsp.buf.type_definition, opts)
		vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
		vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
		vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, opts)
		vim.keymap.set('n', '<leader>lr', vim.lsp.buf.rename, opts)
		vim.keymap.set({ 'n', 'x' }, '<leader>la', vim.lsp.buf.code_action, opts)
		vim.keymap.set('n', '<leader>lf', function()
			vim.lsp.buf.format({ bufnr = event.buf })
		end, opts)
		vim.keymap.set('n', '<leader>cf', function()
			vim.lsp.buf.format({
				bufnr = event.buf,
				filter = function(client)
					return client.name == 'clangd'
				end,
			})
		end, vim.tbl_extend('force', opts, { desc = 'Format buffer with clang-format' }))
		vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, opts)
		vim.keymap.set('n', ']d', vim.diagnostic.goto_next, opts)
		vim.keymap.set('n', '<leader>le', vim.diagnostic.open_float, opts)
	end,
})
