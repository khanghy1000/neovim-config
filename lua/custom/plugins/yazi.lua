local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'mikavilpas/yazi.nvim',
  -- check the installation instructions at
  -- https://github.com/folke/snacks.nvim
  gh 'folke/snacks.nvim',
}

-- More details: https://github.com/mikavilpas/yazi.nvim/issues/802
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local picker = 'telescope'
if pcall(require, 'fzf-lua') then
  picker = 'fzf-lua'
end
if pcall(require, 'snacks') then
  picker = 'snacks.picker'
end

---@type YaziConfig | {}
require('yazi').setup {
  -- if you want to open yazi instead of netrw, see below for more info
  open_for_directories = true,
  keymaps = {
    show_help = '<f1>',
  },
  integrations = {
    grep_in_selected_files = picker,
    grep_in_directory = picker,
  },
}

-- 👇 in this section, choose your own keymappings!
vim.keymap.set({ 'n', 'v' }, '<leader>yc', '<cmd>Yazi<cr>', { desc = 'Open [Y]azi at the [C]urrent file' })
-- Open in the current working directory
vim.keymap.set('n', '<leader>yw', '<cmd>Yazi cwd<cr>', { desc = 'Open [Y]azi in [W]orking directory' })
vim.keymap.set('n', '<leader>yr', '<cmd>Yazi toggle<cr>', { desc = '[R]esume the last [Y]azi session' })
