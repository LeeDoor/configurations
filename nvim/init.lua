local data_dir = vim.fn.stdpath('data')
if vim.fn.empty(vim.fn.glob(data_dir .. '/site/autoload/plug.vim')) == 1 then
	vim.cmd('silent !curl -fLo ' .. data_dir .. '/site/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim')
	vim.o.runtimepath = vim.o.runtimepath
	vim.cmd('autocmd VimEnter * PlugInstall --sync | source $MYVIMRC')
end

local vim = vim
local Plug = vim.fn['plug#']

vim.call('plug#begin')

Plug('ellisonleao/gruvbox.nvim', { ['as'] = 'gruvbox' }) 
Plug 'nvim-lualine/lualine.nvim'
Plug 'nvim-tree/nvim-web-devicons'
Plug 'romgrk/barbar.nvim'
Plug 'goolord/alpha-nvim'
Plug 'meanderingprogrammer/render-markdown.nvim'
Plug 'nvim-tree/nvim-tree.lua'
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'
Plug 'neovim/nvim-lspconfig'
Plug 'folke/which-key.nvim'

vim.call('plug#end')

require('config.options')
require('config.mappings')
require('config.colorscheme')

require('plugins.lualine')
require('plugins.barbar')
require('plugins.alpha')
require('plugins.render-markdown')
require('plugins.nvim-tree')
require('plugins.telescope')
require('plugins.lsp')
require('plugins.which-key')


