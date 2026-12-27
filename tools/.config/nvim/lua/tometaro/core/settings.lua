vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"

vim.opt.updatetime = 50

vim.opt.ignorecase = true

vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "*",
    callback = function()
        vim.cmd("startinsert")
        vim.keymap.set(
            't',
            '<ESC>',
            '<C-\\><C-n>:bdelete!<Enter>',
            { buffer = 0, desc = "go from t[E]rminal to previous buffer" }
        )
    end,
})

vim.api.nvim_create_autocmd("FileType", {

    pattern = { "markdown" },

    callback = function()
        vim.keymap.set('n', '<leader><Enter>',
            ':terminal ~/.local/bin/presenterm/presenterm -x -X ' .. vim.api.nvim_buf_get_name(0) .. '<Enter>',
            { buffer = true })
    end

})

--- vim.api.nvim_set_keymap('t', '<ESC>', '<C-\\><C-n>', { noremap = true })
