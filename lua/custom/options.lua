-- gbp's options: only where they differ from Neovim's defaults and SECTION 1 of init.lua

-- Swap, backup and undo files under gbpEnv's cache
local cache = vim.env.GBP_HOME and (vim.env.GBP_HOME .. '/.cache') or vim.fn.stdpath 'cache'
vim.o.directory = cache .. '/vim/swap//'
vim.o.backupdir = cache .. '/vim/bkp//'
vim.o.undodir = cache .. '/vim/undo//'
for _, dir in ipairs { vim.o.directory, vim.o.backupdir, vim.o.undodir } do
  vim.fn.mkdir(dir, 'p')
end
vim.o.swapfile = false

-- No plugin here is written in these languages (Python's provider stays: pynvim is in gbpEnv's default env)
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0

vim.o.relativenumber = true
vim.o.cursorlineopt = 'number' -- Highlight the line number only
vim.o.scrolloff = 20
vim.o.cmdheight = 2
vim.o.title = true -- Show the file name in the terminal's title
vim.o.pumblend = 20 -- Opacity of the completion menu

-- No 'autowrite': writing Claude's proposal buffer (as <C-^> or :make would) accepts its edit
vim.o.autoread = true -- Reload a buffer changed on disk (when nothing in it has changed here)
vim.o.gdefault = true -- :s replaces every match on the line, without /g
vim.o.spelllang = 'en_au'
vim.o.fileformats = 'unix,mac,dos'
vim.o.exrc = vim.env.NVIM_ENABLE_EXRC == '1' -- Read a project's .nvim.lua only when asked to
vim.o.wildmode = 'list:longest,full'

-- Indenting: 4 spaces (guess-indent follows the file where it can tell)
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.smartindent = true

-- Wrapping
vim.o.linebreak = true -- Wrap at word boundaries
vim.o.wrapmargin = 2
vim.opt.formatoptions:remove 'cro' -- No comment leader on a new line
vim.opt.formatoptions:append 'lj' -- Leave long lines alone; drop comment leaders when joining
vim.opt.nrformats:remove 'octal' -- <C-a> on 007 gives 008
vim.opt.listchars = { tab = '▸ ', eol = '↵', trail = '·', nbsp = '␣' }
vim.opt.diffopt:append 'vertical'

if vim.g.have_nerd_font then
  vim.diagnostic.config {
    signs = {
      text = {
        [vim.diagnostic.severity.ERROR] = '\u{f057}',
        [vim.diagnostic.severity.WARN] = '\u{f071}',
        [vim.diagnostic.severity.INFO] = '\u{f05a}',
        [vim.diagnostic.severity.HINT] = '\u{f0eb}',
      },
    },
  }
end

-- Go back to where you were when you last edited a file (:help last-position-jump)
vim.api.nvim_create_autocmd('BufReadPost', {
  desc = 'Go to the last position in a file',
  group = vim.api.nvim_create_augroup('gbp-last-position', { clear = true }),
  callback = function(args)
    local ignore = { gitcommit = true, gitrebase = true }
    if ignore[vim.bo[args.buf].filetype] or vim.bo[args.buf].buftype ~= '' then return end
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    if mark[1] > 1 and mark[1] <= vim.api.nvim_buf_line_count(args.buf) then
      vim.api.nvim_win_set_cursor(0, mark)
      vim.cmd 'normal! zv'
    end
  end,
})
