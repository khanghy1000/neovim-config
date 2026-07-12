---@module 'typescript-tools'
local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'pmizio/typescript-tools.nvim',
  gh 'nvim-lua/plenary.nvim',
  gh 'neovim/nvim-lspconfig',
}

local api = require 'typescript-tools.api'
require('typescript-tools').setup {
  settings = {
    tsserver_file_preferences = {
      includeInlayParameterNameHints = 'all', -- 'none' | 'literals' | 'all'
      includeInlayParameterNameHintsWhenArgumentMatchesName = true,
      includeCompletionsForModuleExports = true,
    },
    expose_as_code_action = 'all',
  },
}
