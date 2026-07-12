local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'skardyy/neo-img' }
-- Note: build step (require('neo-img').install()) should be run manually after install
require('neo-img').setup {}
