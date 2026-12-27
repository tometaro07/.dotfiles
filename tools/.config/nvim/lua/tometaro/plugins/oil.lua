-- ============ --
-- File Manager --
-- ============ --

-- Download Packages

local vim = vim
local pack = vim.pack
local gh = 'https://github.com/'

pack.add({ { src = gh .. 'stevearc/oil.nvim' },
    { src = gh .. 'nvim-mini/mini.nvim' } })

-- Setup
require('mini.icons').setup()
local oil = require("oil")

-- Declare a global function to retrieve the current directory
function _G.get_oil_winbar()
    local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
    local dir = oil.get_current_dir(bufnr)
    if dir then
        return vim.fn.fnamemodify(dir, ":~")
    else
        -- If there is no current directory (e.g. over ssh), just show the buffer name
        return vim.api.nvim_buf_get_name(0)
    end
end

oil.setup({
    view_options = {
        columns = {
            "icon",
            -- "permissions",
            -- "size",
            -- "mtime",
        },
        -- Show files and directories that start with "."
        show_hidden = true,
    },
    win_options = {
        winbar = "%!v:lua.get_oil_winbar()",
    },
})
