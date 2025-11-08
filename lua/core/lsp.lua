-- lsp.lua

-- Setup Mason
require("mason").setup()
require("mason-lspconfig").setup({
    ensure_installed = {
        "gopls",
        "pyright",
        "clangd",
        "lua_ls",
        "html",
        "jsonls",
    },
})

-- Get capabilities for autocomplete
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Format on save function
local on_attach = function(_, bufnr)
    vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        callback = function()
            vim.lsp.buf.format({ async = false })
        end,
    })
end

-- Helper function to setup LSP servers with new API
local function setup_server(server, opts)
    opts = opts or {}
    opts.capabilities = capabilities
    opts.on_attach = on_attach

    -- Use the new vim.lsp.config API
    local config = vim.lsp.config[server]
    
    if type(config) == "function" then
        config = config(opts)
    else
        config = vim.tbl_deep_extend("force", config or {}, opts)
    end

    -- Enable the LSP
    vim.lsp.enable(server)
end

-- Setup all servers
local servers = {
    "gopls",   -- Go
    "pyright", -- Python
    "clangd",  -- C/C++
    "lua_ls",  -- Lua
    "ts_ls",   -- TypeScript/JavaScript
    "html",    -- HTML
    "jsonls",  -- JSON
}

for _, server in ipairs(servers) do
    setup_server(server)
end

-- Special config for lua_ls to recognize vim global
setup_server("lua_ls", {
    settings = {
        Lua = {
            diagnostics = {
                globals = { "vim" }
            }
        }
    }
})

-- Special config for gopls
setup_server("gopls", {
    settings = {
        gopls = {
            analyses = {
                unusedparams = true,
            },
            staticcheck = true,
        }
    }
})

-- Diagnostic visuals (squiggles, signs, etc.)
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
})