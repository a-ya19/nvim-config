local function my_on_attach(bufnr)
  local api = require "nvim-tree.api"

  local function opts(desc)
    return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
  end

  -- default mappings
  api.config.mappings.default_on_attach(bufnr)

  -- custom mappings
  vim.keymap.set('n', '<tab>', api.tree.tabnext)
  vim.keymap.set('n', '<S-tab>', api.tree.tabprev)
end

require('nvim-treesitter').setup {
  ensure_installed = { "javascript", "typescript", "scala", "python", "c", "cpp", "lua", "vim", "vimdoc", "query" },
  auto_install = true,
}
