-- Git beyond hunks (gitsigns, SECTION 4 of init.lua, does those): Review the working tree,
--  history, branch diffs and merges. diffview-plus is the maintained fork of diffview.nvim.

vim.pack.add { 'https://github.com/dlyongemallo/diffview-plus.nvim' }
-- A Review opens with the cursor in the diff (its working-tree side), not the file list, so that
--  ]c and [c move between the changes at once.  (Diffview loads the files after it opens, so this
--  waits for the first diff buffer to reach a window.)
local focus_diff = false
local function open_diff(args)
  focus_diff = true
  vim.cmd('DiffviewOpen' .. (args and ' ' .. args or ''))
end
require('diffview').setup {
  hooks = {
    diff_buf_win_enter = function()
      if not focus_diff then return end
      focus_diff = false
      vim.schedule(function()
        local view = require('diffview.lib').get_current_view()
        local main = view and view.cur_layout and view.cur_layout:get_main_win()
        if main then main:focus() end
      end)
    end,
  },
}
-- :Review, which prefix E opens a new Editor on (from the Agent's tmux window)
vim.api.nvim_create_user_command('Review', function()
  if vim.fs.root(vim.fn.getcwd(), '.git') then
    open_diff()
  else
    vim.notify('Not in a git repo: no changes to Review', vim.log.levels.WARN)
  end
end, { desc = 'Review the changes in the working tree' })
vim.keymap.set('n', '<leader>gr', '<cmd>Review<cr>', { desc = '[G]it [r]eview: changes in the working tree' })
vim.keymap.set('n', '<leader>gb', function()
  vim.ui.input({ prompt = 'Review changes since (branch, commit): ', default = 'origin/HEAD' }, function(base)
    if base and base ~= '' then open_diff(base .. '...HEAD') end
  end)
end, { desc = '[G]it review the [b]ranch: changes since a base' })
vim.keymap.set('n', '<leader>gf', '<cmd>DiffviewFileHistory %<cr>', { desc = '[G]it history of this [f]ile' })
vim.keymap.set('n', '<leader>gl', '<cmd>DiffviewFileHistory<cr>', { desc = '[G]it [l]og of the repo' })
vim.keymap.set('n', '<leader>gq', '<cmd>DiffviewClose<cr>', { desc = '[G]it review: [q]uit' })
