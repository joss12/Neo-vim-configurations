vim.g.mapleader = " "
local keymap = vim.keymap

-- General
keymap.set("n", "<leader>w", ":w<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>q", ":q<CR>", { noremap = true, silent = true })

-- Plugins
keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>f", ":Telescope find_files<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>t", ":ToggleTerm<CR>", { noremap = true, silent = true })

-- 📑 Buffer/Tab Navigation (like VS Code tabs)
keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { noremap = true, silent = true, desc = "Next buffer/tab" })
keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { noremap = true, silent = true, desc = "Previous buffer/tab" })
keymap.set("n", "<leader>x", ":bdelete<CR>", { noremap = true, silent = true, desc = "Close current buffer/tab" })
keymap.set("n", "<leader>X", ":BufferLineCloseOthers<CR>", { noremap = true, silent = true, desc = "Close other buffers" })

-- Pick a buffer by index (like Cmd+1, Cmd+2, etc. in VS Code)
keymap.set("n", "<leader>1", ":BufferLineGoToBuffer 1<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>2", ":BufferLineGoToBuffer 2<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>3", ":BufferLineGoToBuffer 3<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>4", ":BufferLineGoToBuffer 4<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>5", ":BufferLineGoToBuffer 5<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>6", ":BufferLineGoToBuffer 6<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>7", ":BufferLineGoToBuffer 7<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>8", ":BufferLineGoToBuffer 8<CR>", { noremap = true, silent = true })
keymap.set("n", "<leader>9", ":BufferLineGoToBuffer 9<CR>", { noremap = true, silent = true })

-- Theme toggle
local themes = { "tokyonight", "catppuccin", "rose-pine", "kanagawa", "everforest", "gruvbox", "onedark", "nord" }
local current_theme_index = 1
keymap.set("n", "<leader>cs", function()
    current_theme_index = current_theme_index % #themes + 1
    vim.cmd("colorscheme " .. themes[current_theme_index])
end, { noremap = true, silent = true })

-- ✅ REST API TESTING
keymap.set("n", "<leader>rr", "<Plug>RestNvim", { desc = "Run request under cursor" })
keymap.set("n", "<leader>rl", "<Plug>RestNvimLast", { desc = "Re-run last request" })
keymap.set("n", "<leader>rp", "<Plug>RestNvimPreview", { desc = "Run + preview" })

-- LSP Code Action
keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })




















