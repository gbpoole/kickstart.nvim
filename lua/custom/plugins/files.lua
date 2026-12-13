-- Files: edit a directory as a buffer (rename, move or delete by editing lines, then :w)
--  Also edits over ssh: `nvim oil-ssh://host/path/`

vim.pack.add { 'https://github.com/stevearc/oil.nvim' }
require('oil').setup {
  view_options = { show_hidden = true },
}
vim.keymap.set('n', '\\', '<cmd>Oil<cr>', { desc = 'Open the directory of this file (oil)' })
