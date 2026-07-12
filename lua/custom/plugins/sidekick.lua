local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'folke/sidekick.nvim' }
require('sidekick').setup {
  nes = { enabled = false },
}

vim.keymap.set('n', '<tab>', function()
  -- if there is a next edit, jump to it, otherwise apply it if any
  if not require('sidekick').nes_jump_or_apply() then
    return '<Tab>' -- fallback to normal tab
  end
end, { expr = true, desc = 'Sidekick: Goto/Apply Next Edit Suggestion' })

vim.keymap.set({ 'n', 't', 'i', 'x' }, '<M-a>', function() require('sidekick.cli').toggle() end, { desc = 'Sidekick: Toggle' })
vim.keymap.set('n', 'gaa', function() require('sidekick.cli').toggle() end, { desc = 'Sidekick: Toggle CLI' })
vim.keymap.set('n', 'gas', function() require('sidekick.cli').select() end, { desc = 'Sidekick: [S]elect CLI' })
vim.keymap.set('n', 'gad', function() require('sidekick.cli').close() end, { desc = 'Sidekick: [D]etach a CLI Session' })
vim.keymap.set({ 'x', 'n' }, 'gat', function() require('sidekick.cli').send { msg = '{this}' } end, { desc = 'Sidekick: [S]end This' })
vim.keymap.set('n', 'gaf', function() require('sidekick.cli').send { msg = '{file}' } end, { desc = 'Sidekick: Send [F]ile' })
vim.keymap.set('x', 'gav', function() require('sidekick.cli').send { msg = '{selection}' } end, { desc = 'Sidekick: Send [V]isual Selection' })
vim.keymap.set({ 'n', 'x' }, 'gap', function() require('sidekick.cli').prompt() end, { desc = 'Sidekick: Select [P]rompt' })
vim.keymap.set('n', 'gag', function() require('sidekick.cli').toggle { name = 'gemini', focus = true } end, { desc = 'Sidekick: Toggle [G]emini' })
vim.keymap.set('n', 'gao', function() require('sidekick.cli').toggle { name = 'opencode', focus = true } end, { desc = 'Sidekick: Toggle [O]pencode' })
