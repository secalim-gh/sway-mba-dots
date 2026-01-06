vim.wo.number = true
vim.wo.relativenumber = true
-- vim.o.clipboard = 'unnamedplus' -- Sync clipboard between OS and VIM
vim.o.wrap = false
vim.o.linebreak = true -- Don't split words
vim.o.mouse = 'a' -- Enable mouse mode
vim.o.autoindent = true
-- vim.o.ignorecase = true -- Case insensitive searching
vim.o.smartcase = true 

vim.o.shiftwidth = 2
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.expandtab = false
vim.o.smartindent = true -- Make indenting smarter again (default: false)

vim.o.completeopt = 'menuone,noselect' -- Set completeopt to have a better completion experience (default: 'menu,preview')
vim.o.scrolloff = 4 -- Minimal number of screen lines to keep above and below the cursor (default: 0)
vim.o.sidescrolloff = 8 -- Minimal number of screen columns either side of cursor if wrap is `false` (default: 0)
vim.o.cursorline = true -- Highlight the current line (default: false)
vim.o.splitbelow = true -- Force all horizontal splits to go below current window (default: false)
vim.o.splitright = true -- Force all vertical splits to go to the right of current window (default: false)

vim.opt.termguicolors = true -- Set termguicolors to enable highlight groups (default: false)

vim.o.smartindent = true -- Make indenting smarter again (default: false)
vim.o.numberwidth = 5 -- Set number column width to 2 {default 4} (default: 4)

