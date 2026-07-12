local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'nvim-lualine/lualine.nvim',
  gh 'nvim-tree/nvim-web-devicons',
}

local indent_info = function()
  if vim.api.nvim_buf_get_name(0) == '' then
    return ''
  end

  if vim.bo.expandtab then
    return 'S:' .. vim.bo.shiftwidth
  else
    return 'T:' .. vim.bo.tabstop
  end
end

require('lualine').setup {
  options = {
    component_separators = { left = '|', right = '|' },
    section_separators = '',
  },
  sections = {
    lualine_c = {
      {
        'filename',
        path = 1,
      },
    },
    lualine_x = {
      'encoding',
      indent_info,
      {
        'fileformat',
        icons_enabled = true,
        symbols = {
          unix = 'LF',
          dos = 'CRLF',
          mac = 'CR',
        },
      },

      'filetype',
    },
  },
}
