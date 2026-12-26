-- ============== --
-- Autocompletion --
-- ============== --

-- Download Packages

local vim = vim
local pack = vim.pack
local gh = 'https://github.com/'

vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        if ev.data.spec.name == "luasnip" and ev.data.kind ~= "delete" then
            if not ev.data.active then vim.cmd.packadd("luasnip") end
            vim.cmd("make install_jsregexp") -- rebuild parsers to match the plugin's queries
        end
    end,
})

pack.add({
    { src = gh .. 'hrsh7th/nvim-cmp' },
    { src = gh .. 'hrsh7th/cmp-nvim-lsp' },
    { src = gh .. 'hrsh7th/cmp-buffer' },
    { src = gh .. 'hrsh7th/cmp-path' },
    { src = gh .. 'hrsh7th/cmp-cmdline' },
    { src = gh .. 'hrsh7th/cmp-nvim-lsp-signature-help' },
    { src = gh .. 'L3MON4D3/LuaSnip',                   version = vim.version.range('v2.*') },
    { src = gh .. 'saadparwaiz1/cmp_luasnip' },
    { src = gh .. "rafamadriz/friendly-snippets" },
})

-- Package Setup

local luasnip = require('luasnip')

require('luasnip.loaders.from_vscode').lazy_load()
luasnip.config.setup({})

local cmp = require('cmp')

cmp.setup({
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },
    sources = {
        { name = "nvim_lsp" },
        { name = "luasnip" },
        { name = 'nvim_lsp_signature_help' },
        { name = "path" },
        { name = "buffer" },
    },
    mapping = {
        ['<C-p>'] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
        ['<C-n>'] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
        ['<C-e>'] = cmp.mapping.abort(),
        ['<C-y>'] = cmp.mapping(
            cmp.mapping.confirm({ select = true, behavior = cmp.ConfirmBehavior.Insert }),
            { "i", "c" }),
    },
})

require('tometaro.lsp.markdown')
