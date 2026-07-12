local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'stevearc/overseer.nvim' }
require('overseer').setup {}

vim.keymap.set('n', '<leader>or', '<cmd>OverseerRun<cr>', { desc = '[O]verseer [R]un' })
vim.keymap.set('n', '<leader>ot', '<cmd>OverseerToggle<cr>', { desc = '[O]verseer [T]oggle' })
