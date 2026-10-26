return {
	"theHamsta/nvim-dap-virtual-text",
	dependencies = { "mfussenegger/nvim-dap" },

	event = "LspAttach",
	opts = {
		enable = true,
		highlight_changed_variables = true,
		show_stop_reason = true
	}
}
