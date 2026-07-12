-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

vim.pack.add {
  { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup {
  close_if_last_window = true,
  filesystem = {
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },

      filtered_items = {
        visible = true,
        hide_gitignored = true,
        hide_dotfiles = false,
      },

      follow_current_file = {
        enabled = true,
      },
    },
  },

}

vim.api.nvim_create_autocmd('VimEnter', {
  group = vim.api.nvim_create_augroup('vim-enter-open-neo-tree', { clear = true }),
  callback = function()
    ---@diagnostic disable-next-line: param-type-mismatch
    if vim.fn.argv(0) == '.' or vim.fn.argv(0) == '' or vim.fn.isdirectory(vim.fn.argv(0)) == 1 then
      vim.cmd 'Neotree toggle action=show'
    end
  end,
})