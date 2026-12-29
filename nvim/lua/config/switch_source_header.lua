local M = {}

local source_to_header = {
	cpp = { 'hpp', 'h', 'hh', 'hxx' },
	cc = { 'hpp', 'h', 'hh', 'hxx' },
	cxx = { 'hpp', 'h', 'hh', 'hxx' },
}

local header_to_source = {
	hpp = { 'cpp', 'cc', 'cxx' },
	h = { 'cpp', 'cc', 'cxx' },
	hh = { 'cpp', 'cc', 'cxx' },
	hxx = { 'cpp', 'cc', 'cxx' },
}

local function existing_file(path)
	return vim.fn.filereadable(path) == 1
end

local function candidates_for(path, extensions)
	local stem = vim.fn.fnamemodify(path, ':r')
	local candidates = {}
	for _, extension in ipairs(extensions) do
		candidates[#candidates + 1] = stem .. '.' .. extension
	end
	return candidates
end

function M.switch()
	local current = vim.api.nvim_buf_get_name(0)
	if current == '' then
		vim.notify('Save the current buffer before switching source/header', vim.log.levels.WARN)
		return
	end

	local extension = vim.fn.fnamemodify(current, ':e'):lower()
	local choices = source_to_header[extension] or header_to_source[extension]
	if not choices then
		vim.notify('No source/header mapping for .' .. extension, vim.log.levels.WARN)
		return
	end

	for _, candidate in ipairs(candidates_for(current, choices)) do
		if existing_file(candidate) then
			vim.cmd.edit(vim.fn.fnameescape(candidate))
			return
		end
	end

	vim.notify('Matching source/header file not found', vim.log.levels.INFO)
end

return M
