-- ============ --
-- File Hopping --
-- ============ --

-- Download package

local vim = vim
local pack = vim.pack
local gh = 'https://github.com/'

pack.add({
    { src = gh .. 'nvim-lua/plenary.nvim' }, -- Dependency
    { src = gh .. 'nvim-telescope/telescope.nvim', version = vim.version.range('0.1.x') },
})

-- Package Setup

require('telescope').setup({})
local builtin = require('telescope.builtin')

vim.keymap.set('n', '<leader>pf', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = 'Telescope find files in git' })
vim.keymap.set('n', '<leader>ps', function()
        builtin.grep_string({ search = vim.fn.input("Grep > ") });
    end,
    { desc = 'Telescope find occurences in files' })
