local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'mistweaverco/kulala.nvim' }

local curl_path = 'curl'
local os_name = require('custom.utils').get_os_name()
if os_name == 'Windows_NT' or os_name == 'msys2' then
  curl_path = 'C:\\WINDOWS\\system32\\curl.exe'
end
require('kulala').setup {
  global_keymaps = true,
  global_keymaps_prefix = '<leader>r',
  kulala_keymaps_prefix = '',
  curl_path = curl_path,
}
