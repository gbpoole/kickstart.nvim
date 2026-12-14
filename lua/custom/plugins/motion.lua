-- Moving around: within the window (flash), and between Neovim windows and tmux panes

-- Jump anywhere on screen by typing a couple of characters, then a label
vim.pack.add { 'https://github.com/folke/flash.nvim' }
require('flash').setup {}
vim.keymap.set({ 'n', 'x', 'o' }, '<leader>j', function() require('flash').jump() end, { desc = 'Flash [j]ump' })
vim.keymap.set({ 'n', 'x', 'o' }, '<leader>J', function() require('flash').treesitter() end, { desc = 'Flash treesitter [J]ump' })
vim.keymap.set('o', 'r', function() require('flash').remote() end, { desc = '[R]emote flash' })
vim.keymap.set('o', 'R', function() require('flash').treesitter_search() end, { desc = 'Treesitter [R] search' })
-- <C-s> is also tmux's prefix, so inside tmux this is <C-s><C-s>
vim.keymap.set('c', '<C-s>', function() require('flash').toggle() end, { desc = 'Toggle flash search' })

-- <C-h/j/k/l> move between Neovim windows and tmux panes alike (the tmux half is a tmux plugin in gbpEnv)
vim.pack.add { 'https://github.com/christoomey/vim-tmux-navigator' }
