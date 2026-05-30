vim.g.mapleader = " "

vim.keymap.set("n", "gl", ':lua vim.diagnostic.open_float()<CR>', {})
-- telescope
vim.keymap.set("n", "<leader>f", ":FzfLua files<CR>", {})
vim.keymap.set("n", "<leader>r", ":FzfLua oldfiles<CR>", {})
vim.keymap.set("n", "<leader>g", ":FzfLua live_grep<CR>", {})
vim.keymap.set("n", "<leader>cO", ":FzfLua colorschemes<CR>", {})
vim.keymap.set("n", "<leader>h", ":FzfLua highlights<CR>", {})
-- file explroer
vim.keymap.set("n", "<S-b>", ":SFMToggle()<CR>", {})
