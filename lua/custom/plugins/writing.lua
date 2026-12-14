-- Writing: LaTeX and Markdown

-- vimtex: compiling (`<localleader>ll`), viewing (`<localleader>lv`), LaTeX motions and textobjects.
--  Its settings must be set before it loads.
if vim.fn.has 'mac' == 1 then
  -- Skim does forward and inverse search (SyncTeX); without it vimtex uses `open`
  if vim.fn.isdirectory '/Applications/Skim.app' == 1 then vim.g.vimtex_view_method = 'skim' end
elseif not vim.env.DISPLAY and not vim.env.WAYLAND_DISPLAY then
  vim.g.vimtex_view_enabled = 0 -- e.g. on a cluster over ssh
end
vim.pack.add { 'https://github.com/lervag/vimtex' }

-- Render headings, lists, tables and code blocks in Markdown buffers
vim.pack.add { 'https://github.com/MeanderingProgrammer/render-markdown.nvim' }
require('render-markdown').setup {
  file_types = { 'markdown' },
  latex = { enabled = false }, -- needs a latex parser and a converter (utftex, latex2text)
}
