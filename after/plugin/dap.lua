local dap = require("dap")

-----------------------------------------------------------------------
-- Keybindings
-----------------------------------------------------------------------
vim.keymap.set("n", "<leader>dc", dap.continue,          { desc = "Continue" })
vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Breakpoint" })
vim.keymap.set("n", "<leader>ds", dap.step_over,         { desc = "Step Over" })
vim.keymap.set("n", "<leader>di", dap.step_into,         { desc = "Step Into" })
vim.keymap.set("n", "<leader>do", dap.step_out,          { desc = "Step Out" })
vim.keymap.set("n", "<leader>dr", dap.restart,           { desc = "Restart" })
vim.keymap.set("n", "<leader>dt", dap.terminate,         { desc = "Terminate" })
