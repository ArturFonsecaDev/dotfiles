return {
	{
		"neovim/nvim-lspconfig",
		opts = {
			servers = {
				intelephense = {
					settings = {
						intelephense = {
							files = {
								maxSize = 2000000,
							},
						},
					},
				},
				laravel_ls = {},
			},
		},
	},
}
