return {
	'hrsh7th/nvim-cmp',
	dependencies= {
		'saadparwaiz1/cmp_luasnip',
		{
			'L3MON4D3/LuaSnip',
			version = "v2.*",
			build = "make install_jsregexp"
		},
		'rafamadriz/friendly-snippets',
		'hrsh7th/cmp-nvim-lsp',
		'hrsh7th/cmp-buffer',
		'hrsh7th/cmp-path',
		'hrsh7th/cmp-nvim-lua',
		'micangl/cmp-vimtex',
		'hrsh7th/cmp-nvim-lsp-signature-help'
	}
}
