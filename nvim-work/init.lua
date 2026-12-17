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
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0

-- 2 ─ Plugins (auto-installed by Neovim's built-in vim.pack.add) ─────────────
vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim", name = "catppuccin.nvim" },
	{ src = "https://github.com/folke/which-key.nvim", name = "which-key.nvim" },
	{ src = "https://github.com/folke/snacks.nvim", name = "snacks.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim", name = "plenary" },
	{ src = "https://github.com/romus204/tree-sitter-manager.nvim", name = "tree-sitter-manager.nvim" },
	{ src = "https://github.com/williamboman/mason.nvim", name = "mason.nvim" },
	{ src = "https://github.com/williamboman/mason-lspconfig.nvim", name = "mason-lspconfig.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig", name = "nvim-lspconfig" },
	{ src = "https://github.com/saghen/blink.cmp", name = "blink.cmp" },
	{ src = "https://github.com/saghen/blink.lib", name = "blink.lib" },
	{ src = "https://github.com/stevearc/conform.nvim", name = "conform" },
	{ src = "https://github.com/mfussenegger/nvim-lint", name = "nvim-lint" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim", name = "gitsigns.nvim" },
	{ src = "https://github.com/NMAC427/guess-indent.nvim", name = "guess-indent.nvim" },
	{ src = "https://github.com/L3MON4D3/LuaSnip", name = "LuaSnip", version = vim.version.range("2.*") },
	{ src = "https://github.com/copilotlsp-nvim/copilot-lsp", name = "copilot-lsp" },
	{ src = "https://github.com/olimorris/codecompanion.nvim", name = "codecompanion" },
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
		{ "<leader>a", group = "[A]I" },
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

if vim.fn.has("win32") == 1 then
	local result = vim.system({
		"powershell.exe",
		"-NoProfile",
		"-Command",
		"(Get-AppxPackage Microsoft.PowerShell).InstallLocation",
	}, { text = true }):wait()

	if result.code == 0 then
		local install_dir = vim.trim(result.stdout or "")
		local pwsh = install_dir .. "/pwsh.exe"

		if vim.fn.executable(pwsh) == 1 then
			vim.opt.shell = '"' .. pwsh .. '"'
			vim.opt.shellcmdflag = "-NoLogo -NoProfile -Command"
			vim.opt.shellquote = ""
			vim.opt.shellxquote = ""
		end
	end
end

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

-- Format
vim.keymap.set("n", "<leader>f", function()
	vim.lsp.buf.format({ async = true })
end, { desc = "[F]ormat buffer" })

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

-- 12 ─ LuaSnip: snippet engine ───────────────────────────────────────────────
require("luasnip").setup({})

-- 13 ─ blink.cmp: auto-completion ────────────────────────────────────────────
local cmp = require("blink.cmp")

cmp.build():pwait()

cmp.setup({
	keymap = {
		preset = "super-tab",
		-- ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
		-- ["<C-y>"] = { "select_and_accept" },
		-- ["<C-p>"] = { "select_prev", "fallback" },
		-- ["<C-n>"] = { "select_next", "fallback" },
		-- ["<C-b>"] = { "scroll_documentation_up", "fallback" },
		-- ["<C-f>"] = { "scroll_documentation_down", "fallback" },
		-- ["<Tab>"] = { "snippet_forward", "select_next", "fallback" },
		-- ["<S-Tab>"] = { "snippet_backward", "select_prev", "fallback" },
		["<Tab>"] = {
			function(cmp)
				local bufnr = vim.api.nvim_get_current_buf()

				-- priority for copilot
				if vim.b[bufnr].nes_state then
					cmp.hide()

					local nes = require("copilot-lsp.nes")

					return nes.apply_pending_nes() and nes.walk_cursor_end_edit()
				end

				-- handle active snippets
				if cmp.snippet_active() then
					return cmp.accept()
				end

				-- normal completion
				return cmp.select_and_accept()
			end,

			"snippet_forward",
			"fallback",
		},

		["<S-Tab>"] = {
			"snippet_backward",
			"fallback",
		},

		["<C-Space>"] = {
			"show",
			"hide",
		},

		["<C-e>"] = {
			"hide",
		},
	},
	fuzzy = { implementation = "prefer_rust_with_warning" },
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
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
	sources = {
		explorer = {
			include = {
				".github/*",
			},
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

-- CodeCompanion setup
vim.g.copilot_nes_debounce = 500

vim.lsp.enable("copilot_ls")

require("copilot-lsp").setup({
	nes = {
		move_count_threshold = 3,
	},
})

vim.keymap.set("n", "<Tab>", function()
	local bufnr = vim.api.nvim_get_current_buf()

	if vim.b[bufnr].nes_state then
		local nes = require("copilot-lsp.nes")

		local handled = nes.walk_cursor_start_edit() or (nes.apply_pending_nes() and nes.walk_cursor_end_edit())

		if handled then
			return ""
		end
	end
	-- preserve orginial Ctrl-I
	return "<C-i>"
end, { expr = true, desc = "Accept Copilot NES}" })

local lint = require("lint")
lint.linters_by_ft = {
	python = { "ruff" },
}

local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
	group = lint_augroup,
	callback = function()
		lint.try_lint()
	end,
})

vim.keymap.set("n", "<leader>l", function()
	lint.try_lint()
end, { desc = "Trigger linting for current file" })

-- Set up linting in rust via clippy using the lsp
vim.lsp.config("rust-analyzer", {
	settings = {
		["rust-analyzer"] = {
			check = {
				command = "clippy",
			},
		},
	},
})

-- Formatting

local conform = require("conform")
conform.setup({
	formatters_by_ft = {
		javascript = { "prettier" },
		typescript = { "prettier" },
		lua = { "stylua" },
		python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
		rust = { "rustfmt" },
	},
	format_on_save = {
		lsp_fallback = true,
		async = false,
		timeout_ms = 1000,
	},
})

-- Keymap for conform
vim.keymap.set({ "n", "v" }, "<leader>mp", function()
	conform.format({
		lsp_fallback = true,
		async = false,
		timeout_ms = 1000,
	})
end, { desc = "Format file or range" })

vim.lsp.config("copilot", {
	cmd = { "copilot-language-server", "--stdio" },
	root_markers = { ".git" },
	init_options = {
		editorInfo = {
			name = "Neovim",
			version = tostring(vim.version()),
		},
		editorPluginInfo = { name = "Neovim", version = tostring(vim.version()) },
	},
})

vim.keymap.set({ "n", "v" }, "<leader>gc", function()
	vim.lsp.inline_completion.get()
end, { desc = "Invoke copilot" })

require("codecompanion").setup({
	interactions = {
		chat = {
			adapter = "copilot_acp",
		},
	},
})

vim.keymap.set({ "n", "v" }, "<leader>ac", "<cmd>CodeCompanionChat<CR>", { desc = "Toggle AI Chat" })
vim.keymap.set({ "n", "v" }, "<leader>aa", "<cmd>CodeCompanionActions<cr>", { desc = "AI Actions" })
vim.keymap.set("v", "<leader>ae", "<cmd>CodeCompanion<cr>", { desc = "AI Prompt" })
