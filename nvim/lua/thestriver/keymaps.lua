--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
-- See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- TIP: Disable arrow keys in normal mode
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!"<CR>')

-- Keep cursor centered when jumping half-pages
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down and center' })
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up and center' })

-- Keep cursor centered when jumping between search matches
vim.keymap.set('n', 'n', 'nzzzv', { desc = 'Next search result and center' })
vim.keymap.set('n', 'N', 'Nzzzv', { desc = 'Previous search result and center' })

-- Paste over selected text without overwriting your yanked register
-- Uses the black-hole register ("_d) so you can keep pasting the same text
vim.keymap.set('x', '<leader>p', [["_dP]], { desc = 'Paste without yanking' })

-- Open netrw file explorer (press Ctrl+^ / Ctrl+6 or :Rex to return to previous file)
vim.keymap.set('n', '-', '<cmd>Ex<CR>', { desc = 'Open parent directory (netrw)' })

-- Format current buffer using attached LSP
vim.keymap.set('n', '<leader>f', function()
  vim.lsp.buf.format({ async = true })
end, { desc = 'Format buffer' })
