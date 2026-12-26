-- =================== --
-- Syntax Highlighting --
-- =================== --

-- Download Package

local vim = vim
local pack = vim.pack
local gh = 'https://github.com/'

vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind ~= "delete" then
            if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
            vim.cmd("TSUpdate") -- rebuild parsers to match the plugin's queries
        end
    end,
})

pack.add({
    { src = gh .. "nvim-treesitter/nvim-treesitter", version = "main" },
})

-- Package Setup

local langs = { "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline", "python" }

require('nvim-treesitter').install(langs)

vim.api.nvim_create_autocmd("FileType", {
    pattern = langs,
    callback = function()
        pcall(vim.treesitter.start)                                       -- highlighting (native engine)
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" -- indent (plugin)
    end,
})
