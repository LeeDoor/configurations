local options = {
	clipboard = "unnamedplus", 
	undofile = true,
	ttyfast = true, --faster scrolling
	smoothscroll = true,
	title = true, --automatic window titlebar

	number = true, --numbering lines
	relativenumber = true, --toggle bound to leader nn
	numberwidth = 4,

	tabstop = 4,
	shiftwidth = 4,
	softtabstop = 4,
	smarttab = true, --indentation stuff
	cindent = true,
	autoindent = false,

	termguicolors = true,

	ignorecase = true, --ignore case while searching
	smartcase = true, --but do not ignore if caps are used

}

for k, v in pairs(options) do
	vim.opt[k] = v
end

vim.diagnostic.config({
	signs = true,
	virtual_text = true,
})

vim.o.autowriteall = true
