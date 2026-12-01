return {
	{
		"mfussenegger/nvim-lint",
		opts = function(_, opts)
			opts.linters_by_ft = opts.linters_by_ft or {}
			opts.linters_by_ft.php = vim.tbl_filter(function(linter)
				return linter ~= "phpcs"
			end, opts.linters_by_ft.php or {})
		end,
	},
	{
		"mason-org/mason.nvim",
		opts = function(_, opts)
			opts.ensure_installed = vim.tbl_filter(function(tool)
				return tool ~= "phpcs"
			end, opts.ensure_installed or {})
		end,
	},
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
