-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add{gh 'justinmk/vim-gtfo'}
vim.pack.add{gh 'HiPhish/rainbow-delimiters.nvim'}
vim.pack.add { gh 'kevinhwang91/nvim-bqf'}
vim.pack.add{gh 'tpope/vim-fugitive'}
vim.pack.add{gh 'MagicDuck/grug-far.nvim'}
vim.pack.add { gh 'catgoose/nvim-colorizer.lua' }
require('colorizer').setup()
vim.pack.add { gh 'JoosepAlviste/nvim-ts-context-commentstring' }
require('ts_context_commentstring').setup {
  enable_autocmd = false,
}
vim.pack.add { gh 'jinh0/eyeliner.nvim' }
require('eyeliner').setup {
  highlight_on_key = true,
  dim = true,
}
vim.pack.add({
    'https://github.com/nvim-treesitter/nvim-treesitter',
    'https://github.com/nvim-mini/mini.nvim',            -- if you use the mini.nvim suite
    'https://github.com/MeanderingProgrammer/render-markdown.nvim',
})

-- Iterate over all Lua files in the plugins directory and load them.
-- `vim.fs.dir()` iteration order is unspecified and must not be relied upon.
local plugins_dir = vim.fs.joinpath(vim.fn.stdpath 'config', 'lua', 'custom', 'plugins')
for file_name, type in vim.fs.dir(plugins_dir, { follow = true }) do
  if (type == 'file' or type == 'link') and file_name:match '%.lua$' and file_name ~= 'init.lua' then
    local module = file_name:gsub('%.lua$', '')
    require('custom.plugins.' .. module)
  end
end
