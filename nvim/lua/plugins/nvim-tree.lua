  -- disable netrw at the very start of your init.lua
  vim.g.loaded_netrw = 1
  vim.g.loaded_netrwPlugin = 1

  -- optionally enable 24-bit colour
  vim.opt.termguicolors = true

  local config = {
    on_attach = function(bufnr)
      local api = require("nvim-tree.api")
      api.map.on_attach.default(bufnr)

      local disabled = { "[c", "]c", "C", "I", "[e", "]e", "m", "M", "bd", "bt", "bmv", ".", "s" }
      for _, lhs in ipairs(disabled) do
        for _, mode in ipairs({ "n", "x" }) do
          pcall(vim.keymap.del, mode, lhs, { buffer = bufnr })
        end
      end

      vim.keymap.set("n", "E", function()
        vim.cmd.wincmd("p")
      end, { buffer = bufnr, desc = "Focus previous editor window" })

      vim.keymap.set("n", "<CR>", function()
        local node = api.tree.get_node_under_cursor()
        if node and (node.type == "directory" or (node.type == "link" and node.fs_stat_target and node.fs_stat_target.type == "directory")) then
          api.tree.change_root_to_node(node)
        else
          api.node.open.edit()
        end
      end, { buffer = bufnr, desc = "Enter directory or open file" })
    end,
    sort = {
      sorter = "case_sensitive",
    },
    view = {
      width = 30,
    },
    renderer = {
      group_empty = true,
    },
    filters = {
      dotfiles = true,
    },
  }
  require("nvim-tree").setup(config)

  local api = require("nvim-tree.api")
  vim.keymap.set("n", "<leader>e", api.tree.open, { desc = "Open or focus file tree" })
  vim.keymap.set("n", "<leader>E", api.tree.close, { desc = "Close file tree" })
