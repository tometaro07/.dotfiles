local vim = vim
local pack = vim.pack
local gh = 'https://github.com/'

pack.add({
    { src = gh .. 'tpope/vim-fugitive' },
})

-- Package setup

vim.keymap.set('n', '<leader>gs', vim.cmd.Git)
