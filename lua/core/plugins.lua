-- plugins.lua
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    -- Core Tools
    { "nvim-tree/nvim-tree.lua",       dependencies = { "nvim-tree/nvim-web-devicons" } },
    { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
    { "nvim-lualine/lualine.nvim" },
    { "akinsho/toggleterm.nvim" },
    
    -- 📑 Bufferline (Tabs at the top like VS Code)
    { "akinsho/bufferline.nvim", version = "*", dependencies = "nvim-tree/nvim-web-devicons" },

    -- LSP & Completion
    "neovim/nvim-lspconfig",
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "hrsh7th/nvim-cmp",
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "L3MON4D3/LuaSnip",
    "saadparwaiz1/cmp_luasnip",

    -- Themes
    { "folke/tokyonight.nvim",          lazy = false,                         priority = 1000 },
    { "catppuccin/nvim",                name = "catppuccin" },
    { "rose-pine/neovim",               name = "rose-pine" },
    { "rebelot/kanagawa.nvim" },
    { "sainnhe/everforest" },
    { "morhetz/gruvbox" },
    { "navarasu/onedark.nvim" },
    { "shaunsingh/nord.nvim" },

    -- 🌈 NEW THEMES ADDED (GPT suggestion, do not delete!)
    { "olimorris/onedarkpro.nvim",      priority = 1000 },                       -- One Dark Pro
    { "Rigellute/shades-of-purple.vim", name = "shades-of-purple" },             -- Shades of Purple
    { "loctvl842/monokai-pro.nvim" },                                            -- Monokai Pro
    { "uloco/bluloco.nvim",             dependencies = { "rktjmp/lush.nvim" } }, -- Bluloco Dark

    -- REST API Tester
    {
        "rest-nvim/rest.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        ft = { "http", "rest" }, -- auto-load when opening .http or .rest files
        config = function()
            require("rest-nvim").setup({
                result_split_in_place = false,
                skip_ssl_verification = false,
            })
        end,
    },

    -- Dashboard
    {
        "goolord/alpha-nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local dashboard = require("alpha.themes.dashboard")
            dashboard.section.header.val = {
                "███╗   ██╗██╗   ██╗██╗██╗     ",
                "████╗  ██║██║   ██║██║██║     ",
                "██╔██╗ ██║██║   ██║██║██║     ",
                "██║╚██╗██║╚██╗ ██╔╝██║██║     ",
                "██║ ╚████║ ╚████╔╝ ██║███████╗",
                "╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚══════╝",
                "",
                "🚀 Welcome back, Eddy Mouity",
            }
            dashboard.section.buttons.val = {
                dashboard.button("e", "📂  Explorer", ":NvimTreeToggle<CR>"),
                dashboard.button("f", "🔍  Find File", ":Telescope find_files<CR>"),
                dashboard.button("r", "🕘  Recent Files", ":Telescope oldfiles<CR>"),
                dashboard.button("q", "💣  Quit", ":qa<CR>")
            }
            require("alpha").setup(dashboard.config)
        end
    },

    -- ✅ Auto-close Pairs & Tags
    { "windwp/nvim-autopairs",           event = "InsertEnter" },
    { "windwp/nvim-ts-autotag",          ft = { "html", "xml", "javascript", "typescript", "javascriptreact", "typescriptreact" } },
    { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

    -- Additions
    { "stevearc/conform.nvim" },
    { "lewis6991/gitsigns.nvim" },
    {
        "nvim-neotest/neotest",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "antoinemadec/FixCursorHold.nvim",
            "nvim-neotest/neotest-python",
            "nvim-neotest/neotest-go",
            "nvim-neotest/neotest-jest",
        }
    },
    { "mfussenegger/nvim-dap" },
    { "rcarriga/nvim-dap-ui", dependencies = { "mfussenegger/nvim-dap" } },
})