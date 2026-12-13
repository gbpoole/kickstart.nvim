-- `:checkhealth custom`: what gbp's additions need from the system

local M = {}

M.check = function()
  vim.health.start 'Tools mason skipped'
  local skipped = vim.g.gbp_mason_skipped or {}
  if #skipped == 0 then
    vim.health.ok 'None'
  else
    for _, tool in ipairs(skipped) do
      vim.health.warn(tool)
    end
  end

  vim.health.start 'Programs used by plugins'
  for exe, use in pairs {
    ['tree-sitter'] = 'building treesitter parsers',
    rg = 'grep and search and replace (Telescope, grug-far)',
    fd = 'finding files (Telescope; find is used without it)',
    latexmk = 'compiling LaTeX (vimtex)',
  } do
    if vim.fn.executable(exe) == 1 then
      vim.health.ok(exe)
    else
      vim.health.warn(exe .. ' not found: needed for ' .. use)
    end
  end
end

return M
