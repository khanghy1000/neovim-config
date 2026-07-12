local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'jmbuhr/otter.nvim',
  gh 'nvim-treesitter/nvim-treesitter',
}

local otter = require 'otter'
otter.setup {}
vim.api.nvim_create_user_command('OtterActivate', function()
  otter.activate()
end, {})
