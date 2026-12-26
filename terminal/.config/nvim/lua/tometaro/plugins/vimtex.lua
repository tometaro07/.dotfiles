-- ===== --
-- LaTex --
-- ===== --

-- Download Packages

local vim = vim
local pack = vim.pack
local gh = 'https://github.com/'

pack.add({ { src = gh .. 'lervag/vimtex' } })

-- Package Setup

vim.g.vimtex_view_method = 'zathura'
vim.g.vimtex_view_general_options = "--unique file:@pdf\\#src:@line@tex"
vim.g.vimtex_compiler_latexmk = {
    aux_dir = "./.output/aux",
    out_dir = "./.output",
}
vim.g.vimtex_quickfix_open_on_warning = 0
