return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = { ".luarc.json", ".git" },
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },             -- `vim` is real in here
      workspace = { library = vim.api.nvim_get_runtime_file("", true) },
    },
  },
}
