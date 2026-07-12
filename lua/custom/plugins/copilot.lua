local function gh(repo) return 'https://github.com/' .. repo end

-- vim.pack.add { gh 'zbirenbaum/copilot.lua' }
-- require('copilot').setup {
--   suggestion = { enabled = false },
--   panel = { enabled = false },
--   filetypes = {
--     markdown = true,
--     help = true,
--   },
-- }

-- vim.pack.add { gh 'copilotlsp-nvim/copilot-lsp' }
-- vim.g.copilot_nes_debounce = 500
-- vim.lsp.enable 'copilot'
-- vim.keymap.set('n', '<tab>', function()
--   require('copilot-lsp.nes').apply_pending_nes()
-- end)
