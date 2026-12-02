---@diagnostic disable: undefined-global
local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'folke/snacks.nvim' }
require('snacks').setup {
  picker = {
    hidden = true,
    ignored = true,
    win = {
      input = {
        keys = {
          ['<c-x>'] = { 'edit_split', mode = { 'i', 'n' } },
        },
      },
    },
    sources = {
      files = {
        hidden = true,
        ignored = true,
        exclude = {
          '**/node_modules/**',
          '**/target/**',
          '**/dist/**',
          '**/build/**',
          '**/out/**',
          '**/.git/**',
          '**/.venv/**',
          '**/.pixi/**',
          '**/.svelte-kit/**',
          -- '**/bin/**',
          '**/obj/**',
          '**/.idea/**',
          '**/*__virtual.cs',
        },
      },
    },
  },
  gitbrowse = {},
  lazygit = {},
}

vim.api.nvim_create_user_command('ProfilerToggle', function()
  require('snacks.profiler').toggle()
  vim.notify 'Toggled Snacks profiler'
end, {})

vim.keymap.set('n', '<leader>sh', function() Snacks.picker.help() end, { desc = '[S]earch [H]elp' })
vim.keymap.set('n', '<leader>sk', function() Snacks.picker.keymaps() end, { desc = '[S]earch [K]eymaps' })
vim.keymap.set('n', '<leader>sf', function() Snacks.picker.files() end, { desc = '[S]earch [F]iles' })
vim.keymap.set('n', '<leader>ss', function() Snacks.picker() end, { desc = '[S]earch [S]elect Picker' })
vim.keymap.set('n', '<leader>sw', function() Snacks.picker.grep_word() end, { desc = '[S]earch current [W]ord' })
vim.keymap.set('n', '<leader>sg', function() Snacks.picker.grep() end, { desc = '[S]earch by [G]rep' })
vim.keymap.set('n', '<leader>sd', function() Snacks.picker.diagnostics() end, { desc = '[S]earch [D]iagnostics' })
vim.keymap.set('n', '<leader>sr', function() Snacks.picker.resume() end, { desc = '[S]earch [R]esume' })
vim.keymap.set('n', '<leader>s.', function() Snacks.picker.recent() end, { desc = '[S]earch Recent Files' })
vim.keymap.set('n', '<leader><leader>', function() Snacks.picker.buffers() end, { desc = '[ ] Find existing buffers' })
vim.keymap.set('n', '<leader>sb', function() Snacks.picker.lines() end, { desc = 'Fuzzily [S]earch in current [B]uffer' })
vim.keymap.set('n', '<leader>sB', function() Snacks.picker.grep_buffers() end, { desc = '[S] Grep Open [B]uffers' })
vim.keymap.set('n', '<leader>sn', function() Snacks.picker.files { cwd = vim.fn.stdpath 'config' } end, { desc = '[S]earch [N]eovim files' })
vim.keymap.set('n', '<leader>gb', function() Snacks.gitbrowse() end, { desc = '[G]it [B]rowse' })
vim.keymap.set('n', '<leader>gg', function() Snacks.lazygit() end, { desc = 'LazyGit' })
