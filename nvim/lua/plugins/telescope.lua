local actions = require('telescope.actions')

require('telescope').setup({
	defaults = {
		initial_mode = 'insert',
		mappings = {
			n = {
				['<Esc>'] = actions.close,
			},
		},
	},
})
