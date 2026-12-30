local M = {}

function M.setup()
	--local group = vim.api.nvim_create_augroup("SalarIncludeFormatter", { clear = true })

	--[[
	-- C/C++ include formatter
	vim.api.nvim_create_autocmd("BufWritePre", {
		group = group,
		pattern = { "*.h", "*.hpp", "*.hh", "*.hxx", "*.c", "*.cc", "*.cpp", "*.cxx" },
		callback = function(args)
			local ft = vim.bo[args.buf].filetype
			if ft == "typst" then return end
			require("tools.include_formatter").format(args.buf)
		end,
	})
	]]--

	-- :Skel command
	vim.api.nvim_create_user_command("Skel", function()
		require("tools.skeleton").insert()
	end, {})

	require("tools.cpp_extract").setup()
	require("tools.cpp_trivial_constructor").setup()
end

return M
