vim.keymap.set("n", "<leader>c", ":nohlsearch<CR>", { desc = "Clear highlight search" })

-- Center screen when jumping
vim.keymap.set("n", "n", "nzzzv", { desc = "Center when finding next"} )
vim.keymap.set("n", "N", "Nzzzv", { desc = "Center when finding previous" })

vim.keymap.set("i", "jj", "<Esc>", { desc = "Escape" })

-- copy + paste
vim.keymap.set("n", "<leader>y", "\"+y", { desc = "Copy to clipboard" })
vim.keymap.set("v", "<leader>y", "\"+y", { desc = "Copy to clipboard from Visual" })
vim.keymap.set("n", "<leader>Y", "\"+Y", { desc = "Copy to clipboard special" })

vim.keymap.set("n", "<leader>p", "\"+p", { desc = "Paste from clipboard" })

-- restrict use of arrow keys
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- move buffers
vim.keymap.set("n", '<leader>bn', ':bnext<CR>', { desc = "Next Buffer" })
vim.keymap.set("n", '<leader>bp', ':bprevious<CR>', { desc = "Previous Buffer" })

-- Better window navigation
--vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true, desc = "Move to left window" })
--vim.keymap.set("n", "<C-j>", "<C-w>j", { noremap = true,desc = "Move to bottom window" })
--vim.keymap.set("n", "<C-k>", "<C-w>k", { noremap = true, desc = "Move to top window" })
--vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true, desc = "Move to right window" })

-- Splitting
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })
vim.keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- Resizing
vim.keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
vim.keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
vim.keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
vim.keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Move lines up/down
vim.keymap.set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
vim.keymap.set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

vim.keymap.set("n", "<leader>w", ":set wrap!<CR>", { desc = "Toggle wrap" })

-- Quick file navigation
--vim.keymap.set("n", "<leader>e", ":Explore<CR>", { desc = "Open file explorer" })
vim.keymap.set("n", "<leader>ff", ":find ", { desc = "Find file" })

-- Copy file path
vim.keymap.set('n', '<leader>pa', function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	print("file:", path)
end)


