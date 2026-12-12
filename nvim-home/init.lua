-- =================================================================
-- Starter Neovim Config
-- =================================================================


-- Requires Neovim >= 0.12
-- =============================================================================


-- Common first tweaks (lines to edit when you're ready to personalize):
--   Line  72 — colorscheme:        swap 'tokyonight' for 'gruvbox' (or your own)
--   Line  65 — indent size:        change shiftwidth/tabstop from 2 to 4
--   Line  25 — plugins:            add or remove entries in vim.pack.add()
--


-- The fallback indent (2 spaces) is overridden per-file by guess-indent.nvim
-- which auto-detects the project's indentation. Adjust both values together.


-- 0 ─ Loader (faster startup) ────────────────────────────────────────────────
vim.loader.enable()


-- 1 ─ Leader keys ────────────────────────────────────────────────────────────
vim.g.mapleader = " "
vim.g.maplocalleader = " "


-- 2 ─ Plugins (auto-installed by Neovim's built-in vim.pack.add) ─────────────
vim.pack.add({
    { src = "https://github.com/catppuccin/nvim",                   name = "catppuccin.nvim" },
    { src = "https://github.com/folke/which-key.nvim",              name = "which-key.nvim" },
    { src = "https://github.com/folke/snacks.nvim",                 name = "snacks.nvim" },
    { src = "https://github.com/nvim-lua/plenary.nvim",             name = "plenary" },
    { src = "https://github.com/romus204/tree-sitter-manager.nvim", name = "tree-sitter-manager.nvim" },
    { src = "https://github.com/williamboman/mason.nvim",           name = "mason.nvim" },
    { src = "https://github.com/williamboman/mason-lspconfig.nvim", name = "mason-lspconfig.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig",             name = "nvim-lspconfig" },
    { src = "https://github.com/saghen/blink.cmp",                  name = "blink.cmp" },
    { src = "https://github.com/saghen/blink.lib",                  name = "blink.lib" },
    { src = "https://github.com/stevearc/conform.nvim",             name = "conform" },
    { src = "https://github.com/lewis6991/gitsigns.nvim",           name = "gitsigns.nvim" },
    { src = "https://github.com/NMAC427/guess-indent.nvim",         name = "guess-indent.nvim" },
    { src = "https://github.com/L3MON4D3/LuaSnip",                  name = "LuaSnip",                 version = vim.version.range("2.*") },
    { src = "https://github.com/olimorris/codecompanion.nvim",      name = "codecompanion" },
    { src = "https://github.com/milanglacier/minuet-ai.nvim",       name = "minuet-ai" },
}, { confirm = false })


-- Build hook: LuaSnip needs 'make install_jsregexp' for advanced snippet transforms
vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name = ev.data.spec.name
        local kind = ev.data.kind
        if kind ~= "install" and kind ~= "update" then
            return
        end
        if name == "LuaSnip" and vim.fn.has("win32") ~= 1 and vim.fn.executable("make") == 1 then
            vim.system({ "make", "install_jsregexp" }, { cwd = ev.data.path }):wait()
        end
    end,
})


-- 3 ─ Which-key: keymap popup after pressing <Space> ─────────────────────────
require("which-key").setup({
    spec = {
        { "<leader>s", group = "[S]earch" },
        { "<leader>b", group = "[B]uffer" },
        { "<leader>t", group = "[T]oggle" },
        { "<leader>c", group = "[C]ode" },
        { "<leader>f", group = "[F]ormat" },
        { "<leader>r", group = "[R]ename" },
    },
})


-- 4 ─ Colorscheme ────────────────────────────────────────────────────────────
vim.cmd.colorscheme("catppuccin-macchiato")


-- 5 ─ Options ────────────────────────────────────────────────────────────────
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.signcolumn = "yes"
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.cursorline = true
vim.opt.scrolloff = 4
vim.opt.confirm = true
vim.opt.inccommand = "split"
vim.opt.updatetime = 250
vim.opt.timeoutlen = 300
vim.opt.showmode = false
vim.opt.breakindent = true
vim.opt.wrap = false
vim.opt.undofile = true
vim.opt.completeopt = "menu,menuone,noselect"
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }


-- Auto-detect indentation per file — overrides shiftwidth/tabstop above
require("guess-indent").setup({})


-- 6 ─ Escape Insert mode with jk ─────────────────────────────────────────────
vim.keymap.set("i", "jk", "<Esc>")


-- 7 ─ Yank highlight — flash yanked text briefly ─────────────────────────────
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Flash yanked text",
    group = vim.api.nvim_create_augroup("starter-yank", { clear = true }),
    callback = function()
        vim.hl.on_yank()
    end,
})


-- 8 ─ Essential keymaps (press <Space> and wait for which-key menu) ──────────


-- Search
vim.keymap.set("n", "<leader>sf", function()
    Snacks.picker.files()
end, { desc = "[S]earch [F]iles" })


vim.keymap.set("n", "<leader>sg", function()
    Snacks.picker.grep()
end, { desc = "[S]earch [G]rep" })


vim.keymap.set("n", "<leader>sh", function()
    Snacks.picker.help()
end, { desc = "[S]earch [H]elp" })


vim.keymap.set("n", "<leader>sk", function()
    Snacks.picker.keymaps()
end, { desc = "[S]earch [K]eymaps" })


vim.keymap.set("n", "<leader>s.", function()
    Snacks.picker.recent()
end, { desc = '[S]earch recent files ("." for repeat)' })


-- Buffers
vim.keymap.set("n", "<leader>bb", function()
    Snacks.picker.buffers()
end, { desc = "[B]uffer [B]rowse" })


-- Toggle
vim.keymap.set("n", "<leader>e", function()
    Snacks.explorer()
end, { desc = "[E]xplorer (file tree)" })


vim.keymap.set("n", "<leader>tt", function()
    Snacks.terminal()
end, { desc = "[T]erminal [T]oggle" })


-- Exit terminal mode (easier for beginners than <C-\><C-n>)
vim.keymap.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })


-- Config / Mason
vim.keymap.set("n", "<leader>cm", "<cmd>Mason<CR>", { desc = "[C]heck [M]ason (install LSPs)" })




-- File
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "[W]rite (save)" })
vim.keymap.set("n", "<leader>q", "<cmd>close<CR>", { desc = "[Q]uit buffer" })


-- Clear search highlights with Escape
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")


-- Split navigation — Ctrl + hjkl to move between windows
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Focus left window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Focus right window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Focus lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Focus upper window" })


-- Better indent — keep selection in visual mode
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")


-- 9 ─ Diagnostics: better error display ──────────────────────────────────────
vim.diagnostic.config({
    update_in_insert = false,
    severity_sort = true,
    on_jump = {
        border = "rounded",
        source = "if_many",
    },
    virtual_text = true,
    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
        end,
    },
})


-- 10 ─ LSP: Language Server Protocol ─────────────────────────────────────────
vim.lsp.config("ruff", {
    on_attach = function(client)
        -- disable hover in favor of ty
        client.server_capabilities.hoverProvider = false
    end,
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("starter-lsp-attach", { clear = true }),
    callback = function(event)
        local map = function(keys, func, desc)
            vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
        end

        map("gd", vim.lsp.buf.definition, "[G]oto [D]efinition")
        map("gr", vim.lsp.buf.references, "[G]oto [R]eferences")
        map("K", vim.lsp.buf.hover, "Hover Documentation")
        map("[d", function()
            vim.diagnostic.jump({ count = -1 })
        end, "Previous Diagnostic")
        map("]d", function()
            vim.diagnostic.jump({ count = 1 })
        end, "Next Diagnostic")
        map("<leader>rn", vim.lsp.buf.rename, "[R]e[n]ame Symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "[C]ode [A]ction")

        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if client and client.server_capabilities.documentHighlightProvider then
            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                buffer = event.buf,
                callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
                buffer = event.buf,
                callback = vim.lsp.buf.clear_references,
            })
        end
    end,
})

-- Merge blink.cmp capabilities into all LSP server configs.
vim.lsp.config("*", {
    capabilities = require("blink.cmp").get_lsp_capabilities(vim.lsp.protocol.make_client_capabilities()),
})


-- 11 ─ Mason: install and auto-configure language servers ────────────────────
require("mason").setup()
require("mason-lspconfig").setup({
    automatic_enable = true,
})


vim.lsp.config["rust-analyzer"] = {
    check = {
        command = "clippy", -- runs clippy instead of cargo check
    },
}

-- 12 ─ LuaSnip: snippet engine ───────────────────────────────────────────────
require("luasnip").setup({})


-- 13 ─ blink.cmp: auto-completion ────────────────────────────────────────────
require("blink.cmp").setup({
    keymap = {
        preset = "none",
        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-y>"] = { "select_and_accept" },
        ["<C-p>"] = { "select_prev", "fallback" },
        ["<C-n>"] = { "select_next", "fallback" },
        ["<C-b>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
        ["<Tab>"] = { "snippet_forward", "select_next", "fallback" },
        ["<S-Tab>"] = { "snippet_backward", "select_prev", "fallback" },
    },
    fuzzy = { implementation = "lua" },
    sources = {
        default = { "lsp", "path", "snippets", "buffer", "minuet" },
        providers = {
            minuet = {
                name = "minuet",
                module = "minuet.blink",
                async = true,
                timeout_ms = 3000,
                score_offset = 50,
            },
        },
    },
    snippets = {
        preset = "luasnip",
    },
    completion = {
        menu = { border = "rounded" },
        documentation = { window = { border = "rounded" }, auto_show = true },
    },
    signature = { enabled = true },
})


-- 14 ─ Gitsigns: git change indicators in the gutter ─────────────────────────
require("gitsigns").setup()


-- 15 ─ Snacks: fuzzy finder, terminal, UI polish ─────────────────────────────
require("snacks").setup({
    explorer = { enabled = true },
    terminal = { enabled = true },
    picker = {
        matcher = {
            fuzzy = true,
            smartcase = true,
            filename_bonus = true,
        },
    },
})


-- 16 ─ Treesitter: better syntax highlighting ────────────────────────────────
require("tree-sitter-manager").setup()


-- The autocmd below tries to enable treesitter for every filetype and
-- silently skips languages without a parser installed.
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("starter-treesitter", { clear = true }),
    callback = function(args)
        local lang = vim.treesitter.language.get_lang(args.match)
        if not lang then
            return
        end

        local has_parser = vim.treesitter.language.add(lang)
        if not has_parser then
            return
        end

        pcall(vim.treesitter.start, args.buf, lang)
    end,
})


-- AI related setup
require("minuet").setup({
    provider = "openai_fim_compatible",
    n_completions = 1,
    context_window = 4096,
    throttle = 500,
    debounce = 250,
    provider_options = {
        openai_fim_compatible = {
            api_key = "TERM",
            name = "Ollama",
            end_point = "http://localhost:11434/v1/completions",
            model = "qwen2.5-coder:14b",
            optional = {
                max_tokens = 120,
                top_p = 0.9,
            },
        },
    },
})


-- CodeCompanion setup
require("codecompanion").setup({
    adapters = {
        http = {
            ollama = function()
                return require("codecompanion.adapters").extend("ollama", {
                    schema = {
                        model = { default = "qwen3-coder:30b" },
                        num_ctx = { default = 8192 },
                    },
                })
            end,
        }
    },
    interactions = {
        chat = {
            adapter = "ollama",
            model = "qwen3-coder:30b",
        },
        inline = {
            adapter = "ollama",
            model = "qwen2.5-coder:14b",
        },
        cmd = {
            adapter = "ollama",
            model = "qwen2.5-coder:14b",
        },
    },
})

vim.keymap.set({ "n", "v" }, "<leader>aa", "<cmd>CodeCompanionActions<cr>", { desc = "AI Actions" })
vim.keymap.set({ "n", "v" }, "<leader>ac", "<cmd>CodeCompanionChat<cr>", { desc = "Toggle AI Chat" })
vim.keymap.set({ "n", "v" }, "<leader>ai", "<cmd>CodeCompanion<cr>", { desc = "AI Prompt" })

require("conform").setup({
    formatters_by_ft = {
        python = { "ruff_organize_imports", "ruff_format" },
        rust = { "rustfmt", lsp_format = "fallback" },
    },
    format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
    },
})

-- Format
vim.keymap.set("n", "<leader>f", function()
    -- vim.lsp.buf.format({ async = true })
    require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "[F]ormat buffer" })
