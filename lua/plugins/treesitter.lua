return {
	"nvim-treesitter/nvim-treesitter",
	build = ":TSUpdate",
	config = function()
		local configs = require("nvim-treesitter.configs")
		local parser_install_dir = vim.fn.stdpath("config") .. "/.treesitter"

		vim.opt.runtimepath:append(parser_install_dir)

		configs.setup({
			parser_install_dir = parser_install_dir,
			ensure_installed = {
				"lua",
				"go",
				"javascript",
				--"terraform",
				"html",
				"vim",
				"vimdoc",
				"query",
				-- "hcl"
			},
			sync_install = false,
			highlight = { enable = true },
			indent = { enable = true },
		})
	end,
}
