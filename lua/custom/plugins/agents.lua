-- Agents (Claude Code, opencode) and their Agent connections.  The Agent is the main tool, in a
--  tmux window of its own (prefix C: Claude Code, prefix O: opencode), and the Editor is beside
--  it for Review (prefix E).  Through the connection the Agent sees what's open and selected
--  here, and shows the edits it proposes here for Edit approval.

-- Claude Code: in Claude, /ide connects to this Editor (`claude --ide` does it at start).
--  A proposed edit opens as a diff: :w or <leader>aca accepts it, :q or <leader>acd rejects it.
vim.pack.add { 'https://github.com/coder/claudecode.nvim' }
require('claudecode').setup {
  terminal = { provider = 'none' }, -- Claude runs in tmux, not here
  log_level = 'warn', -- not 'info', which starts and quits the Editor with a message
}
vim.keymap.set('v', '<leader>acs', '<cmd>ClaudeCodeSend<cr>', { desc = '[A]gent [C]laude: [s]end the selection' })
vim.keymap.set('n', '<leader>acb', '<cmd>ClaudeCodeAdd %<cr>', { desc = '[A]gent [C]laude: add this [b]uffer' })
vim.keymap.set('n', '<leader>aca', '<cmd>ClaudeCodeDiffAccept<cr>', { desc = '[A]gent [C]laude: [a]ccept the proposed edit' })
vim.keymap.set('n', '<leader>acd', '<cmd>ClaudeCodeDiffDeny<cr>', { desc = '[A]gent [C]laude: [d]eny the proposed edit' })
vim.keymap.set('n', '<leader>acq', '<cmd>ClaudeCodeCloseAllDiffs<cr>', { desc = '[A]gent [C]laude: [q]uit its diffs' })
vim.keymap.set('n', '<leader>acc', '<cmd>ClaudeCodeStatus<cr>', { desc = '[A]gent [C]laude: [c]onnection status' })
vim.api.nvim_create_autocmd('FileType', {
  desc = 'Send the file under the cursor in oil to Claude',
  group = vim.api.nvim_create_augroup('gbp-claudecode-oil', { clear = true }),
  pattern = 'oil',
  callback = function(args)
    vim.keymap.set('n', '<leader>acs', '<cmd>ClaudeCodeTreeAdd<cr>', { buffer = args.buf, desc = '[A]gent [C]laude: [s]end this file' })
  end,
})

-- opencode: finds the opencode running in this directory.  Its v1 (Homebrew's, for now) must run
--  as `opencode --port`, so opencode.nvim's v1 releases; move both to v2 together.
--  A proposed edit opens as a diff in a new tab: da accepts it, dr rejects it.
vim.pack.add { { src = 'https://github.com/nickjvandyke/opencode.nvim', version = vim.version.range '1' } }
---@type opencode.Opts
vim.g.opencode_opts = {
  server = {
    -- With none running: start one in a tmux window of its own, as prefix O does
    start = function()
      if vim.env.TMUX then
        vim.system { 'tmux', 'new-window', '-d', '-c', vim.fn.getcwd(), '-n', 'opencode', 'opencode --port' }
      else
        vim.cmd 'vsplit term://opencode --port | wincmd p'
      end
    end,
  },
}
vim.keymap.set({ 'n', 'x' }, '<leader>aoa', function() require('opencode').ask '@this: ' end, { desc = '[A]gent [O]pencode: [a]sk about this' })
vim.keymap.set('n', '<leader>aob', function() require('opencode').ask '@buffer: ' end, { desc = '[A]gent [O]pencode: ask about this [b]uffer' })
vim.keymap.set({ 'n', 'x' }, '<leader>aos', function() require('opencode').select() end, { desc = '[A]gent [O]pencode: [s]elect a prompt or command' })
