local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'jiaoshijie/undotree',
  gh 'nvim-lua/plenary.nvim',
}
require('undotree').setup {
  position = 'right',
}

vim.keymap.set('n', '<leader>u', function() require('undotree').toggle() end, { desc = '[U]ndotree' })
