-- Reload files an Agent changes on disk.  'autoread' reloads a buffer only when Neovim checks
--  the file (:help timestamp), so check whenever you come back to the Editor, and every 2 s
--  while it's in the background (the Agent's pane has the focus) so a Review stays current.

local group = vim.api.nvim_create_augroup('gbp-reload', { clear = true })

local function check()
  -- :checktime can't run in the command-line window, nor while a command line or prompt is open
  if vim.fn.getcmdwintype() ~= '' or vim.fn.mode():match '^[cr]' then return end
  pcall(vim.cmd.checktime)
end

vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'CursorHold', 'TermLeave' }, {
  desc = 'Reload files changed on disk',
  group = group,
  callback = check,
})

local timer = assert(vim.uv.new_timer())
vim.api.nvim_create_autocmd('FocusLost', {
  desc = 'Check for files changed on disk while in the background',
  group = group,
  callback = function() timer:start(2000, 2000, vim.schedule_wrap(check)) end,
})
vim.api.nvim_create_autocmd({ 'FocusGained', 'VimLeavePre' }, {
  desc = 'Stop checking in the background',
  group = group,
  callback = function() timer:stop() end,
})

vim.api.nvim_create_autocmd('FileChangedShellPost', {
  desc = 'Say which file was reloaded',
  group = group,
  callback = function(args) vim.notify('Reloaded ' .. vim.fn.fnamemodify(args.file, ':~:.') .. ': it changed on disk') end,
})
