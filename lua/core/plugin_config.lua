vim.g.tokyonight_transparent = true
vim.g.catppuccin_flavour = "mocha"
vim.g.catppuccin_transparent_background = true
vim.g.everforest_background = "soft"
vim.g.everforest_transparent_background = 1

vim.cmd.colorscheme("tokyonight")

vim.cmd([[
  hi Normal guibg=NONE ctermbg=NONE
  hi NormalNC guibg=NONE ctermbg=NONE
  hi EndOfBuffer guibg=NONE ctermbg=NONE
  hi SignColumn guibg=NONE ctermbg=NONE
  hi VertSplit guibg=NONE ctermbg=NONE
]])

vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })
vim.api.nvim_set_hl(0, "Pmenu", { bg = "none" })
vim.api.nvim_set_hl(0, "PmenuSel", { bg = "#3e4452", fg = "#ffffff" })

-- 📑 Bufferline Setup (Tabs like VS Code)
require("bufferline").setup({
    options = {
        mode = "buffers",
        numbers = "none",
        close_command = "bdelete! %d",
        right_mouse_command = "bdelete! %d",
        left_mouse_command = "buffer %d",
        middle_mouse_command = nil,
        indicator = {
            icon = '▎',
            style = 'icon',
        },
        buffer_close_icon = '󰅖',
        modified_icon = '●',
        close_icon = '',
        left_trunc_marker = '',
        right_trunc_marker = '',
        max_name_length = 18,
        max_prefix_length = 15,
        truncate_names = true,
        tab_size = 18,
        diagnostics = "nvim_lsp",
        diagnostics_update_in_insert = false,
        offsets = {
            {
                filetype = "NvimTree",
                text = "File Explorer",
                text_align = "center",
                separator = true,
            }
        },
        color_icons = true,
        show_buffer_icons = true,
        show_buffer_close_icons = true,
        show_close_icon = true,
        show_tab_indicators = true,
        persist_buffer_sort = true,
        separator_style = "thin",
        enforce_regular_tabs = false,
        always_show_bufferline = true,
        hover = {
            enabled = true,
            delay = 200,
            reveal = {'close'}
        },
    }
})

require("nvim-tree").setup()
require("telescope").setup()

-- Floating terminal
require("toggleterm").setup({
    direction = "float",
    float_opts = {
        border = "curved",
        width = math.floor(vim.o.columns * 0.7),
        height = math.floor(vim.o.lines * 0.7),
        winblend = 10,
        highlights = {
            border = "Normal",
            background = "Normal",
        },
    },
})

require("lualine").setup({ options = { theme = "auto" } })

-- REST API Client
require("rest-nvim").setup({
    result = {
        split = true,
        vertical = false,
        stay_in_current_window_after_split = false,
    },
    skip_ssl_verification = false,
    highlight = { enabled = true, timeout = 150 },
})

require("nvim-autopairs").setup()
require("nvim-treesitter.configs").setup({
    ensure_installed = { "lua", "html", "javascript", "typescript", "tsx", "http" },
    highlight = { enable = true },
})
require("nvim-ts-autotag").setup()

-- Formatter Setup
require("conform").setup({
    format_on_save = {
        timeout_ms = 1000,
        lsp_fallback = true,
    },
    formatters_by_ft = {
        lua = { "stylua" },
        python = { "black" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        go = { "gofmt" },
        json = { "prettier" },
        html = { "prettier" },
        css = { "prettier" },
        sh = { "shfmt" },
    },
})

vim.keymap.set("n", "<leader>F", function()
    require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format file" })

require("gitsigns").setup()

require("neotest").setup({
    adapters = {
        require("neotest-python"),
        require("neotest-go"),
        require("neotest-jest")({ jestCommand = "npm test --" }),
    },
})

require("dapui").setup()
require("dap")
vim.keymap.set("n", "<leader>dt", function() require("dapui").toggle() end)
vim.keymap.set("n", "<leader>dc", function() require("dap").continue() end)
vim.keymap.set("n", "<leader>db", function() require("dap").toggle_breakpoint() end)




















