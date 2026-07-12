local function gh(repo) return 'https://github.com/' .. repo end

-- Useful plugin to show you pending keybinds.
vim.pack.add { gh 'folke/which-key.nvim' }
require('which-key').setup {
  -- Delay between pressing a key and opening which-key (milliseconds)
  delay = 0,
  icons = { mappings = vim.g.have_nerd_font },
  -- Document existing key chains
  spec = {
    { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
    { '<leader>t', group = '[T]oggle' },
    { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
    { 'gr', group = 'LSP Actions', mode = { 'n' } },
    { 'ga', group = '[A]I', mode = { 'n' } },
    { '<leader>l', group = '[L]SP' },
    -- { '<leader>q', group = '[Q]uickfix' },
    { '<leader>f', group = '[F]ormat', mode = { 'n', 'v' } },
    { '<leader>m', group = '[M]ulticursor', mode = { 'n', 'v' } },
    { '<leader>d', group = '[D]iagnostics' },
    { '<leader>g', group = '[G]it' },
    { '<leader>y', group = '[Y]azi', mode = { 'n' } },
    { '<leader>o', group = '[O]verseer', mode = { 'n' } },
    { '<leader>r', group = '[R]EST Client (Kulala)', mode = { 'n', 'v' } },
    { '<leader>/', group = '[/] Comment line', mode = { 'n' } },
    { '<leader>/', group = '[/] Comment selection', mode = { 'v' } },
  },
}

-- vim: ts=2 sts=2 sw=2 et
