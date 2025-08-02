vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)

-- Go normal on Hyper
vim.keymap.set('i', '<F18>', '<Esc>', { noremap = true, silent = true })
vim.keymap.set('v', '<F18>', '<Esc>', { noremap = true, silent = true })

vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end)
