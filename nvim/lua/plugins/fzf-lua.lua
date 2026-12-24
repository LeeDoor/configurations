-- Keep only these two colorschemes visible in the picker
local KEEP = { "^catppuccin$", "^gruvbox$" }

local function build_ignore_patterns()
  local ignore = {}
  for _, cs in ipairs(vim.fn.getcompletion("", "color")) do
    local keep = false
    for _, pat in ipairs(KEEP) do
      if cs:match(pat) then keep = true; break end
    end
    if not keep then
      ignore[#ignore + 1] = "^" .. vim.pesc(cs) .. "$"
    end
  end
  return ignore
end

require("fzf-lua").setup({
  colorschemes = {
    live_preview = true,
    ignore_patterns = build_ignore_patterns(),
  },
})

-- :FzfLua colorschemes  ->  <leader>oo
vim.keymap.set("n", "<leader>oo", "<cmd>FzfLua colorschemes<cr>",
  { desc = "FzfLua: colorschemes" })
