vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

vim.keymap.set("n", "<left>",  "<cmd>echo 'Use h to move!'<CR>")
vim.keymap.set("n", "<right>", "<cmd>echo 'Use l to move!'<CR>")
vim.keymap.set("n", "<up>",    "<cmd>echo 'Use k to move!'<CR>")
vim.keymap.set("n", "<down>",  "<cmd>echo 'Use j to move!'<CR>")

vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center" })

vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result and center" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result and center" })

vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })

vim.keymap.set("n", "<M-n>", "<cmd>cnext<CR>", { desc = "Quickfix Next" })
vim.keymap.set("n", "<M-p>", "<cmd>cprev<CR>", { desc = "Quickfix Previous" })
