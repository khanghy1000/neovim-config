local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'ray-x/go.nvim',
  -- optional packages
  gh 'ray-x/guihua.lua',
  gh 'neovim/nvim-lspconfig',
  gh 'nvim-treesitter/nvim-treesitter',
}
-- Note: build step ':lua require("go.install").update_all_sync()' should be run manually after install
require('go').setup {
  run_in_floaterm = true,
  trouble = true,
  luasnip = true,
}
