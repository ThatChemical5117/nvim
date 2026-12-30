require("obsidian").setup({
	legacy_commands = false,
	frontmatter = {
		enabled = false,
	},
	workspaces = {
		{
			name = "Personal",
			path = "~/Desktop/Vaults/Personal"
		}
	},
	daily_notes = {
		enable = true,
		folder = "Notes/Daily",
		template = "daily_note.md",
		default_tags = { "daily" }
	},
	templates = {
		enable = true,
		folder = "templates"
	},
	picker = {
		name = "telescope.nvim"
	},
	footer = {
		enable = false
	},
	ui =  {
		enable = false
	}
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = "markdown",
	callback = function()
		vim.wo.foldenable = false
	end,
})
