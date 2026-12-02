return {
	{
		"lewis6991/gitsigns.nvim",
		keys = {
			{
				"<leader>gb",
				function()
					require("gitsigns").toggle_current_line_blame()
				end,
				desc = "Alternar blame da linha",
			},
		},
	},
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory", "DiffviewToggleFiles", "DiffviewFocusFiles" },
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
		keys = {
			{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Abrir diffs e arquivos modificados" },
			{ "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Fechar diffs ou histórico" },
			{ "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", desc = "Histórico do arquivo" },
			{ "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Histórico do repositório" },
		},
	},
}
