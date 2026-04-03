local M = {}

local function get_capabilities()
	local capabilities = require("cmp_nvim_lsp").default_capabilities()

	capabilities.textDocument.foldingRange = {
		dynamicRegistration = false,
		lineFoldingOnly = true,
	}

	return capabilities
end

local function setup_keymaps()
	local keyMapper = require("utils.keyMapper").mapKey

	keyMapper("K", vim.lsp.buf.hover)
	keyMapper("gd", vim.lsp.buf.definition)
	keyMapper("<leader>ca", vim.lsp.buf.code_action)
	keyMapper("gr", vim.lsp.buf.references)
end

function M.apply()
	local lspconfig = require("lspconfig")
	local servers = require("config.lsp.servers")
	local capabilities = get_capabilities()

	for _, server_name in ipairs(servers.names) do
		local server_config = servers.get(server_name)
		local opts = vim.tbl_deep_extend("force", server_config, {
			capabilities = capabilities,
		})

		lspconfig[server_name].setup(opts)
	end

	setup_keymaps()
end

function M.can_use_automatic_enable()
	return vim.fn.has("nvim-0.11") == 1
end

return M
