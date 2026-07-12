local function gh(repo) return 'https://github.com/' .. repo end

local function set_color(color)
  local colors = {
    'catppuccin-macchiato',
    'rose-pine-moon',
    'phobos-anomaly',
    'vague',
  }

  color = color or colors[1]

  vim.cmd.colorscheme(color)

  vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
  vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
end

vim.pack.add {
  gh 'rebelot/kanagawa.nvim',
  gh 'EdenEast/nightfox.nvim',
  { src = gh 'catppuccin/nvim', name = 'catppuccin' },
  { src = gh 'rose-pine/neovim', name = 'rose-pine' },
  gh 'mcauley-penney/phobos-anomaly.nvim',
  gh 'vague-theme/vague.nvim',
}

require('kanagawa').setup { transparent = true }
require('nightfox').setup { options = { transparent = true } }
require('catppuccin').setup {
  transparent_background = true,
  custom_highlights = function(colors)
    return {
      CmpItemAbbrMatch = { style = {} },
      CmpItemAbbrMatchFuzzy = { style = {} },
      -- PmenuSel = { style = {} },
    }
  end,
}
require('rose-pine').setup {
  styles = {
    italic = false,
    transparency = true,
  },
}

set_color()
