vim.g.mapleader = " "
vim.keymap.set("n", "<leader>dd", vim.cmd.Ex)
vim.keymap.set("i", "jj", "<Esc>")
vim.keymap.set("i", "jk", "<Esc>")

-- Buffer navigation
vim.keymap.set('n', '<Tab>', ':bnext<CR>', opts)
vim.keymap.set('n', '<S-Tab>', ':bprevious<CR>', opts)
vim.keymap.set('n', '<leader>c', '<cmd>enew<CR>', opts) -- new empty buffer

-- Close current buffer instantly (switch to next if available)
vim.keymap.set('n', '<leader>w', function()
  local bufnr = vim.api.nvim_get_current_buf()
  vim.cmd('bnext')          -- move to next buffer
  vim.cmd('bdelete ' .. bufnr)  -- delete the previous one
end, opts)

-- Tabs (layouts)
vim.keymap.set('n', '<leader>to', ':tabnew<CR>', opts)
vim.keymap.set('n', '<leader>tw', ':tabclose<CR>', opts)
vim.keymap.set('n', '<leader>tn', ':tabn<CR>', opts)
vim.keymap.set('n', '<leader>tp', ':tabp<CR>', opts)

-- Stay in indent mode
vim.keymap.set('v', '<', '<gv', opts)
vim.keymap.set('v', '>', '>gv', opts)

-- Toggle NeoTree
vim.keymap.set('n', '<leader>nt', ':Neotree toggle<CR>', opts)

-- Move Line
vim.keymap.set("i", "<C-Up>", "<Esc>:m .-2<CR>==i") -- move line down(n)
vim.keymap.set("i", "<C-Down>", "<Esc>:m .+1<CR>==i") -- move line up(n)
vim.keymap.set("v", "<C-Down>", ":m '>+1<CR>gv=gv") -- move lines down(v)
vim.keymap.set("v", "<C-Up>", ":m '<-2<CR>gv=gv") -- move lines up(v)

-- Windows
vim.keymap.set("n", "<leader>-", "<C-W>s", { desc = "Split Window Below", remap = true })
vim.keymap.set("n", "<leader>\\", "<C-W>v", { desc = "Split Window Right", remap = true })
vim.keymap.set("n", "<leader>dw", "<C-W>c", { desc = "Delete Window", remap = true })
-- Resize window using <ctrl> arrow keys
vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })
-- Snacks.toggle.zoom():map("<leader>wm"):map("<leader>uZ")
-- Snacks.toggle.zen():map("<leader>uz")

-- Remove Search Highligh
vim.keymap.set("n", "<leader>nl", ":noh<CR>", opts)

-- Replace Search
vim.keymap.set("n", "<leader>r", ":%s//")

-- Terminal
vim.cmd[[tnoremap <Esc> <C-\><C-n>]]
vim.cmd[[tnoremap jj <C-\><C-n>]]
vim.cmd[[tnoremap jk <C-\><C-n>]]
