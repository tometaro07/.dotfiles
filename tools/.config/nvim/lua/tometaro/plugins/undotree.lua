local vim = vim
local pack = vim.pack
local gh = 'https://github.com/'

pack.add({
    { src = gh .. 'mbbill/undotree' },
})

vim.keymap.set('n', '<leader>u', vim.cmd.UndotreeToggle)
