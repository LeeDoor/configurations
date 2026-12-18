local mode_colors = {
  n = '#ff964f', -- Normal
  i = '#7fc6d7', -- Insert
  v = '#c9a0dc', -- Visual
  V = '#b184c8', -- Visual line
  ['\22'] = '#a276ba', -- Visual block
  default = '#a276ba',
}

local statusline_theme = {
  normal = {
    a = { fg = '#cdd6f4', bg = '#313244', gui = 'bold' },
    b = { fg = '#a6adc8', bg = '#313244', gui = 'bold' },
    c = { fg = '#7f849c', bg = '#1e1e2e', gui = 'bold' },
  },
  insert = {
    a = { fg = '#cdd6f4', bg = '#313244', gui = 'bold' },
    b = { fg = '#a6adc8', bg = '#313244', gui = 'bold' },
    c = { fg = '#7f849c', bg = '#1e1e2e', gui = 'bold' },
  },
  visual = {
    a = { fg = '#cdd6f4', bg = '#313244', gui = 'bold' },
    b = { fg = '#a6adc8', bg = '#313244', gui = 'bold' },
    c = { fg = '#7f849c', bg = '#1e1e2e', gui = 'bold' },
  },
  replace = {
    a = { fg = '#cdd6f4', bg = '#313244', gui = 'bold' },
    b = { fg = '#a6adc8', bg = '#313244', gui = 'bold' },
    c = { fg = '#7f849c', bg = '#1e1e2e', gui = 'bold' },
  },
  command = {
    a = { fg = '#cdd6f4', bg = '#313244', gui = 'bold' },
    b = { fg = '#a6adc8', bg = '#313244', gui = 'bold' },
    c = { fg = '#7f849c', bg = '#1e1e2e', gui = 'bold' },
  },
  inactive = {
    a = { fg = '#6c7086', bg = '#1e1e2e', gui = 'bold' },
    b = { fg = '#6c7086', bg = '#1e1e2e', gui = 'bold' },
    c = { fg = '#6c7086', bg = '#1e1e2e', gui = 'bold' },
  },
}

local function getPath() 
	return vim.api.nvim_buf_get_name(0)
end

require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = statusline_theme,
    component_separators = { left = '│', right = '│' },
    section_separators = { left = '', right = '' },
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
    ignore_focus = {},
    always_divide_middle = true,
    always_show_tabline = true,
    globalstatus = true,
    refresh = {
      statusline = 1000,
      tabline = 1000,
      winbar = 1000,
      refresh_time = 16, -- ~60fps
      events = {
        'WinEnter',
        'BufEnter',
        'BufWritePost',
        'SessionLoadPost',
        'FileChangedShellPost',
        'VimResized',
        'Filetype',
        'CursorMoved',
        'CursorMovedI',
        'ModeChanged',
      },
    }
  },
  sections = {
    lualine_a = { 
	{
		'mode', 
		color = function()
			return {
				fg = mode_colors[vim.fn.mode(1)] or mode_colors.default,
				bg = '#313244',
				gui = 'bold',
			}
		end,
    	}
    },
    lualine_b = {
      {
        getPath,
        color = { fg = '#a6adc8', bg = '#313244', gui = 'bold,italic' },
      },
    },
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {'location'}
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = {}
  },
  tabline = {},
  winbar = {},
  inactive_winbar = {},
  extensions = {}
}
