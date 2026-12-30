require("mason").setup()
require("mason-nvim-dap").setup({
	ensure_installed = {"codelldb"}
})

require("mason-lspconfig").setup({
	ensure_installed = {"lua_ls", "clangd", "jdtls", "markdown_oxide"},
	automatic_enable = { exclude = { "jdtls" } }
})

local dap = require('dap')
local data_home = os.getenv("XDG_DATA_HOME")

dap.adapters.codelldb = {
	type = "executable",
	command = data_home .. "/nvim/mason/bin/codelldb"
}

dap.adapters.gdb = {
	type = "executable",
	command = "gdb",
	args = { "--interpreter=dap", "--eval-command", "set print pretty on" }
}

dap.configurations.cpp = {
	{
		name = "Launch file",
		type = "gdb",
		request = "launch",
		program = function()
			return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
		end,
		args = {},
		cwd = '${workspaceFolder}',
		stopAtBeginningOfMainSubprogram = true,
	}
}

vim.keymap.set("n", "<leader>dc", dap.continue,          { desc = "Continue" })
vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Breakpoint" })
vim.keymap.set("n", "<leader>ds", dap.step_over,         { desc = "Step Over" })
vim.keymap.set("n", "<leader>di", dap.step_into,         { desc = "Step Into" })
vim.keymap.set("n", "<leader>do", dap.step_out,          { desc = "Step Out" })
vim.keymap.set("n", "<leader>dr", dap.restart,           { desc = "Restart" })
vim.keymap.set("n", "<leader>dt", dap.terminate,         { desc = "Terminate" })
