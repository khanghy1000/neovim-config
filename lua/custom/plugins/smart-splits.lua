local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'mrjones2014/smart-splits.nvim' }

-- these keymaps will also accept a range,
-- for example `10<A-h>` will `resize_left` by `(10 * config.default_amount)`
vim.keymap.set('n', '<M-Left>', require('smart-splits').resize_left)
vim.keymap.set('n', '<M-Down>', require('smart-splits').resize_down)
vim.keymap.set('n', '<M-Up>', require('smart-splits').resize_up)
vim.keymap.set('n', '<M-Right>', require('smart-splits').resize_right)

vim.keymap.set('n', '<C-h>', require('smart-splits').move_cursor_left)
vim.keymap.set('n', '<C-j>', require('smart-splits').move_cursor_down)
vim.keymap.set('n', '<C-k>', require('smart-splits').move_cursor_up)
vim.keymap.set('n', '<C-l>', require('smart-splits').move_cursor_right)
vim.keymap.set('n', '<C-\\>', '<C-w>p', { desc = 'Focus previous window' })
