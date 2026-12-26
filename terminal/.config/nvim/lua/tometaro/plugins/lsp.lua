-- ======================== --
-- Language Server Protocol --
-- ======================== --

-- Download Package

local vim = vim
local pack = vim.pack
local gh = 'https://github.com/'

pack.add({
    { src = gh .. 'mason-org/mason-lspconfig.nvim' },
    { src = gh .. 'mason-org/mason.nvim' },
    { src = gh .. 'neovim/nvim-lspconfig' },
})

-- Package Setup

require("mason").setup()
local mason = require("mason-lspconfig")
local lsp = vim.lsp
local api = vim.api

mason.setup {
    ensure_installed = { "lua_ls", "vimls", "ruff", "pyright", "texlab", "ltex_plus" },
    automatic_enable = { "lua_ls", "vimls", "ruff", "pyright", "texlab", "ltex_plus" },
}

-- Use LspAttach autocommand to only map the following keys
-- after the language server attaches to the current buffer
api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(ev)
        vim.bo[ev.buf].omnifunc = 'v:lua.vim.lsp.omnifunc'

        -- Buffer local mappings.
        -- See `:help vim.lsp.*` for documentation on any of the below functions
        local opts = { buffer = ev.buf }
        vim.keymap.set('n', 'gd', lsp.buf.definition, opts)
        vim.keymap.set('n', 'K', lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>vws", function() lsp.buf.workspace_symbol() end, opts)
        vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
        vim.keymap.set("n", "<leader>n", function() vim.diagnostic.get_next() end, opts) -- check a better keybind
        vim.keymap.set("n", "<leader>p", function() vim.diagnostic.get_prev() end, opts) -- check a better keybind
        vim.keymap.set("n", "<leader>vca", function() lsp.buf.code_action() end, opts)
        vim.keymap.set("n", "<leader>vrr", function() lsp.buf.references() end, opts)
        vim.keymap.set("n", "<leader>vrn", function() lsp.buf.rename() end, opts)
        vim.keymap.set('n', '<C-h>', lsp.buf.signature_help, opts)
        vim.keymap.set('n', '<leader>f', function() lsp.buf.format { async = true } end, opts)

        -- Auto format on save
        vim.api.nvim_create_autocmd('BufWritePre', {
            group = vim.api.nvim_create_augroup('my.lsp', { clear = false }),
            buffer = ev.buf,

            callback = function()
                local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
                vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, timeout_ms = 1000 })
            end,

        })
    end,
})
