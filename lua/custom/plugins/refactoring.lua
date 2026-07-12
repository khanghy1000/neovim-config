local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'ThePrimeagen/refactoring.nvim',
  gh 'nvim-lua/plenary.nvim',
  gh 'nvim-treesitter/nvim-treesitter',
}
require('refactoring').setup {}
