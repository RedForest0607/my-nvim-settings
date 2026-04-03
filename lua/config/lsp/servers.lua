local M = {}

M.names = { "lua_ls", "ts_ls", "gopls", "terraformls", "tflint" }

local server_options = {
	gopls = {
		settings = {
			gopls = {
				completeUnimported = true,
				usePlaceholders = true,
				analyses = { unusedparams = true },
			},
		},
	},
	terraformls = {
		filetypes = { "hcl", "tf", "tfvars" },
	},
}

function M.get(server_name)
	return vim.deepcopy(server_options[server_name] or {})
end

return M
