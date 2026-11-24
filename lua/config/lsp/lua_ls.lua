---@type vim.lsp.Config
local config = {
    ---@type lspconfig.settings.lua_ls
    settings = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },
            workspace = {
                library = {
                    vim.fn.expand "$VIMRUNTIME/lua",
                    vim.fn.stdpath "data" .. "/lazy/lazy.nvim/lua/lazy",
                    "${3rd}/luv/library"
                }
            },
        },
    },
}
vim.lsp.config('lua_ls', config)
