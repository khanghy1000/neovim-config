local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'MonsieurTib/neonuget',
  gh 'nvim-lua/plenary.nvim',
}
require('neonuget').setup {}
