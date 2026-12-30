require("nvim-treesitter").setup({
	ensure_installed = { "c", "lua", "vim", "vimdoc", "cpp", "diff", "bash", "java", "markdown_inline"},
	sync_install = true,

	highlight = {
		enable = true,
		additional_vim_regex_highlighting = true
	}
})
