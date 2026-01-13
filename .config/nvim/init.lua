-- Lazy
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

-- Плагины
require("lazy").setup({
	{
		"navarasu/onedark.nvim",
		config = function()
			require("onedark").setup({ style = "dark" })
			require("onedark").load()
		end,
	},
	{
		"nvim-tree/nvim-web-devicons",
	},
	{
		"nvim-tree/nvim-tree.lua",
		config = function()
			require("nvim-tree").setup({
				git = { ignore = false },
				filters = { dotfiles = false },
			})
			vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { noremap = true })
		end,
	},
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-cmdline",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
		},
		config = function()
			require("cmp").setup({
				sources = require("cmp").config.sources({
					{ name = "nvim_lsp" },
					{ name = "cmdline" },
					{ name = "buffer" },
					{ name = "path" },
				}),
			})
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			vim.keymap.set("n", "<leader>g", ":Telescope live_grep hidden=true<CR>", { noremap = true })
			vim.keymap.set("n", "<leader>f", ":Telescope find_files hidden=true<CR>", { noremap = true })
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = ":TSUpdate",
		config = function()
			vim.api.nvim_create_autocmd("FileType", {
				callback = function()
					pcall(vim.treesitter.start)
				end,
			})
		end,
	},
	{
		"akinsho/bufferline.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("bufferline").setup({ options = { numbers = "buffer_id" } })
		end,
	},
	{
		"smoka7/hop.nvim",
		config = true,
		vim.keymap.set({ "n", "v" }, "<leader>h", function()
			require("hop").hint_words()
		end, { noremap = true }),
	},
	{
		"sindrets/diffview.nvim",
		dependencies = "nvim-lua/plenary.nvim",
		config = function()
			vim.keymap.set("n", "<leader>do", ":DiffviewOpen HEAD~1<CR>", { noremap = true })
			vim.keymap.set("n", "<leader>dc", ":DiffviewClose<CR>", { noremap = true })
		end,
	},
	{
		"lewis6991/gitsigns.nvim",
	},
	{
		"powerman/vim-plugin-ruscmd",
		config = function() end,
	},
})

-- LSP
do
	local bin = vim.fn.expand("~/.local/bin/lsp/")
	local servers = {
		clangd = {
			cmd = { bin .. "clangd", "--background-index" },
			filetypes = { "c", "cpp" },
			root_markers = { ".clangd", "compile_commands.json", "compile_flags.txt", ".git" },
		},
		bashls = {
			cmd = { bin .. "bash-language-server", "start" },
			filetypes = { "sh", "bash" },
			root_markers = { ".git" },
		},
		pylsp = {
			cmd = { bin .. "pylsp" },
			filetypes = { "python" },
			root_markers = { "pyproject.toml", "setup.py", "setup.cfg", ".git" },
		},
		make = {
			cmd = { bin .. "make-language-server" },
			filetypes = { "make" },
			root_markers = { "Makefile", "GNUmakefile", ".git" },
		},
		neocmakelsp = {
			cmd = { bin .. "neocmakelsp", "stdio" },
			filetypes = { "cmake" },
			root_markers = { "CMakePresets.json", "CMakeLists.txt", ".git" },
		},
	}

	for name, server in pairs(servers) do
		server.capabilities = require("cmp_nvim_lsp").default_capabilities()
		vim.lsp.config(name, server)
		vim.lsp.enable(name)
	end
end

-- Utils
vim.keymap.set({ "n", "t" }, "<C-]>", "<C-\\><C-n>", { noremap = true })
vim.keymap.set(
	{ "n", "t" },
	"<leader>l",
	"<C-\\><C-n>:set scrollback=1 <bar> set scrollback=10000<CR>",
	{ noremap = true }
)
vim.keymap.set("n", "<leader>c", ":%bd!<CR>", { noremap = true })
-- Git
vim.keymap.set("n", "<leader>ga", ":!git commit -a --amend --no-edit<CR>", { noremap = true })
vim.keymap.set("t", "<leader>ga", "git commit -a --amend --no-edit<CR>", { noremap = true })

-- Настройки VIM
vim.opt.autoread = true
vim.opt.number = true
vim.opt.clipboard = "unnamedplus"
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.swapfile = false
