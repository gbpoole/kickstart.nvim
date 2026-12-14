-- Working with code: diagnostics lists, docstrings, project-wide search and replace

vim.pack.add { 'https://github.com/folke/trouble.nvim' }
require('trouble').setup {}
vim.keymap.set('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', { desc = 'Diagnostics (Trouble)' })
vim.keymap.set('n', '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', { desc = 'Buffer diagnostics (Trouble)' })
vim.keymap.set('n', '<leader>xL', '<cmd>Trouble loclist toggle<cr>', { desc = 'Location list (Trouble)' })
vim.keymap.set('n', '<leader>xQ', '<cmd>Trouble qflist toggle<cr>', { desc = 'Quickfix list (Trouble)' })
vim.keymap.set('n', '<leader>cs', '<cmd>Trouble symbols toggle focus=false<cr>', { desc = '[C]ode [s]ymbols (Trouble)' })
vim.keymap.set(
  'n',
  '<leader>cl',
  '<cmd>Trouble lsp toggle focus=false win.position=right<cr>',
  { desc = '[C]ode [l]SP definitions, references, ... (Trouble)' }
)

vim.pack.add { 'https://github.com/danymat/neogen' }
require('neogen').setup {
  snippet_engine = 'luasnip',
  languages = {
    lua = { template = { annotation_convention = 'emmylua' } },
    python = { template = { annotation_convention = 'numpydoc' } },
  },
}
vim.keymap.set('n', '<leader>cd', function() require('neogen').generate {} end, { desc = '[C]ode [d]ocstring (Neogen)' })

-- Search and replace across the project, in a buffer you can edit (uses ripgrep)
vim.pack.add { 'https://github.com/MagicDuck/grug-far.nvim' }
require('grug-far').setup {}
vim.keymap.set('n', '<leader>sR', function() require('grug-far').open() end, { desc = '[S]earch and [R]eplace in the project' })
vim.keymap.set('v', '<leader>sR', function() require('grug-far').with_visual_selection() end, { desc = '[S]earch and [R]eplace the selection' })
