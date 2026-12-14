-- gbp's keymaps and commands that belong to no plugin

-- The keys: all of them, to search (as tmux's <prefix>-? lists its own), and the guide to them
vim.keymap.set('n', '<leader>?', function() require('telescope.builtin').keymaps() end, { desc = 'List the keys, to search' })
vim.keymap.set('n', '<leader>H', '<cmd>help gbp<cr>', { desc = "[H]elp: the Editor's guide and keys by task (:help gbp)" })

-- Turn format-on-save off and on (conform reads these flags, SECTION 7 of init.lua)
vim.api.nvim_create_user_command('FormatDisable', function(args)
  if args.bang then
    -- FormatDisable! will disable formatting just for this buffer
    vim.b.disable_autoformat = true
  else
    vim.g.disable_autoformat = true
  end
end, { desc = 'Disable autoformat-on-save', bang = true })
vim.api.nvim_create_user_command('FormatEnable', function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
end, { desc = 'Re-enable autoformat-on-save' })
vim.api.nvim_create_user_command('FormatToggle', function()
  if vim.b.disable_autoformat or vim.g.disable_autoformat then
    vim.cmd 'FormatEnable'
  else
    vim.cmd 'FormatDisable'
  end
end, { desc = 'Toggle autoformat-on-save' })
vim.keymap.set('n', '<leader>tf', '<cmd>FormatToggle<cr>', { desc = '[T]oggle [f]ormat on save' })

-- Neovim's own undotree
vim.keymap.set('n', '<leader>U', function()
  vim.cmd.packadd 'nvim.undotree'
  vim.cmd 'Undotree'
end, { desc = '[U]ndotree' })
