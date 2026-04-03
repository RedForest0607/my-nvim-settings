return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = {
			"williamboman/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		config = function()
			local lsp_setup = require("config.lsp.setup")
			local servers = require("config.lsp.servers")

			require("mason-lspconfig").setup({
				ensure_installed = servers.names,
				automatic_enable = lsp_setup.can_use_automatic_enable(),
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "hrsh7th/cmp-nvim-lsp" },
		config = function()
			require("config.lsp.setup").apply()
		end,
	},
}
