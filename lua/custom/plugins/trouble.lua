local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'folke/trouble.nvim' }

require('trouble').setup {
  focus = true,
  modes = {
    symbols = { -- Configure symbols mode
      focus = true,
      win = {
        type = 'split', -- split window
        relative = 'win', -- relative to current window
        position = 'right', -- right side
        size = 0.3, -- 30% of the window
      },
    },
    lsp_document_symbols = {
      focus = true,
      win = {
        type = 'split', -- split window
        relative = 'win', -- relative to current window
        position = 'right', -- right side
        size = 0.3, -- 30% of the window
      },
    },
    lsp = {
      focus = true,
      win = {
        type = 'split', -- split window
        relative = 'win', -- relative to current window
        position = 'right', -- right side
        size = 0.3, -- 30% of the window
      },
    },
  },
}

vim.keymap.set('n', '<leader>dw', '<cmd>Trouble diagnostics toggle<cr>', { desc = '[W]orkspace Diagnostics' })
vim.keymap.set('n', '<leader>db', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>', { desc = '[B]uffer Diagnostics' })
vim.keymap.set('n', '<leader>dl', '<cmd>Trouble lsp toggle<cr>', { desc = '[L]SP Definitions / references / ...' })
vim.keymap.set('n', '<leader>dq', '<cmd>Trouble qflist toggle<cr>', { desc = '[Q]uickfix List' })
vim.keymap.set('n', '<leader>do', '<cmd>Trouble loclist toggle<cr>', { desc = '[L]ocation List' })

-- Snacks.picker integration: add trouble actions and <c-t> keybind
-- This extends snacks.nvim opts after both plugins are loaded
vim.api.nvim_create_autocmd('User', {
  pattern = 'VeryLazy',
  once = true,
  callback = function()
    local ok_snacks, snacks = pcall(require, 'snacks')
    local ok_trouble, trouble_snacks = pcall(require, 'trouble.sources.snacks')
    if ok_snacks and ok_trouble then
      snacks.config = vim.tbl_deep_extend('force', snacks.config or {}, {
        picker = {
          actions = trouble_snacks.actions,
          win = {
            input = {
              keys = {
                ['<c-t>'] = {
                  'trouble_open',
                  mode = { 'n', 'i' },
                },
              },
            },
          },
        },
      })
    end
  end,
})
