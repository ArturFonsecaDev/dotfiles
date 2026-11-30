return {
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			ensure_installed = { "blade" },
		},
	},
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				emmet_language_server = {
					filetypes = { "blade" },
					init_options = {
						includeLanguages = {
							blade = "html",
						},
					},
				},
				tailwindcss = {
					settings = {
						tailwindCSS = {
							includeLanguages = {
								blade = "html",
							},
						},
					},
				},
			},
		},
	},
}
