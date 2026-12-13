-- Treesitter extras. Loaded after SECTION 9 of init.lua, which sets up nvim-treesitter.

-- Only for its queries (`@function.outer`, ...): mini.ai provides the textobjects (SECTION 4)
vim.pack.add { { src = 'https://github.com/nvim-treesitter/nvim-treesitter-textobjects', version = 'main' } }

-- Show the enclosing function, class, ... at the top of the window
vim.pack.add { 'https://github.com/nvim-treesitter/nvim-treesitter-context' }
require('treesitter-context').setup {
  max_lines = 10, -- How many lines the window should span. Values <= 0 mean no limit.
  line_numbers = true,
  multiline_threshold = 20, -- Maximum number of lines to collapse for a single context line
  trim_scope = 'outer', -- Which context lines to discard if `max_lines` is exceeded
  mode = 'cursor', -- Line used to calculate context
  -- With a separator, the context only shows when there are at least 2 lines above the cursorline
  separator = '·',
}
