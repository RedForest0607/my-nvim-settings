local M = {}

local suppressed_messages = {
	["nvim-lspconfig support for Nvim 0.10 or older"] = true,
}

function M.apply()
	if vim.fn.has("nvim-0.11") == 1 then
		return
	end

	local original_deprecate = vim.deprecate

	vim.deprecate = function(name, alternative, version, plugin, backtrace)
		if suppressed_messages[name] then
			return
		end

		return original_deprecate(name, alternative, version, plugin, backtrace)
	end
end

return M
