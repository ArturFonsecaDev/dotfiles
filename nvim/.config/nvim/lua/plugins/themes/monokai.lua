return {
	{
		"tanvirtin/monokai.nvim",
		name = "monokai",
		lazy = false,
		priority = 1000,
		opts = function()
			return {
				palette = require("monokai").soda,
			}
		end,
	},
}
