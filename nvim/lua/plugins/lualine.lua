local mode_colors = {
  n = '#fe8019',
  i = '#83a598',
  v = '#d3869b',
  V = '#b16286',
  ['\22'] = '#b16286',
  default = '#b16286',
}

local gruvbox = {
  bg = '#282828',
  bg1 = '#3c3836',
  bg2 = '#504945',
  fg = '#ebdbb2',
  gray = '#a89984',
  gray_dim = '#928374',
}

local statusline_theme = {
  normal = {
    a = { fg = gruvbox.fg, bg = gruvbox.bg1, gui = 'bold' },
    b = { fg = gruvbox.gray, bg = gruvbox.bg1, gui = 'bold' },
    c = { fg = gruvbox.gray_dim, bg = gruvbox.bg, gui = 'bold' },
  },
  insert = {
    a = { fg = gruvbox.fg, bg = gruvbox.bg1, gui = 'bold' },
    b = { fg = gruvbox.gray, bg = gruvbox.bg1, gui = 'bold' },
    c = { fg = gruvbox.gray_dim, bg = gruvbox.bg, gui = 'bold' },
  },
  visual = {
    a = { fg = gruvbox.fg, bg = gruvbox.bg1, gui = 'bold' },
    b = { fg = gruvbox.gray, bg = gruvbox.bg1, gui = 'bold' },
    c = { fg = gruvbox.gray_dim, bg = gruvbox.bg, gui = 'bold' },
  },
  replace = {
    a = { fg = gruvbox.fg, bg = gruvbox.bg1, gui = 'bold' },
    b = { fg = gruvbox.gray, bg = gruvbox.bg1, gui = 'bold' },
    c = { fg = gruvbox.gray_dim, bg = gruvbox.bg, gui = 'bold' },
  },
  command = {
    a = { fg = gruvbox.fg, bg = gruvbox.bg1, gui = 'bold' },
    b = { fg = gruvbox.gray, bg = gruvbox.bg1, gui = 'bold' },
    c = { fg = gruvbox.gray_dim, bg = gruvbox.bg, gui = 'bold' },
  },
  inactive = {
    a = { fg = gruvbox.gray_dim, bg = gruvbox.bg, gui = 'bold' },
    b = { fg = gruvbox.gray_dim, bg = gruvbox.bg, gui = 'bold' },
    c = { fg = gruvbox.gray_dim, bg = gruvbox.bg, gui = 'bold' },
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
      refresh_time = 16,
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
            bg = gruvbox.bg1,
            gui = 'bold',
          }
        end,
      }
    },
    lualine_b = {
      {
        getPath,
        color = { fg = gruvbox.fg, bg = gruvbox.bg1, gui = 'bold,italic' },
      },
    },
    lualine_c = {},
    lualine_x = {},
    lualine_y = {},
    lualine_z = { 'location' }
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
