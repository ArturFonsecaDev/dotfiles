local function root_file(bufnr, names)
	local path = vim.api.nvim_buf_get_name(bufnr)
	local found = vim.fs.find(names, {
		path = vim.fs.dirname(path),
		upward = true,
		type = "file",
	})[1]

	return found and vim.fs.dirname(found) or nil
end

local function executable(path)
	return vim.fn.executable(path) == 1
end

return {
	{
		"stevearc/conform.nvim",
		opts = function(_, opts)
			opts.formatters_by_ft = opts.formatters_by_ft or {}
			opts.formatters = opts.formatters or {}

			opts.formatters_by_ft.php = { "laravel_pint" }
			opts.formatters_by_ft.blade = { "blade-formatter" }

			opts.formatters.laravel_pint = function(bufnr)
				local root = root_file(bufnr, { "composer.json", "pint.json", ".pint.json" }) or vim.fn.getcwd()
				local dpint = root .. "/dpint"
				local pint = root .. "/vendor/bin/pint"

				if executable(dpint) then
					return {
						command = dpint,
						args = { "$RELATIVE_FILEPATH" },
						cwd = function()
							return root
						end,
						stdin = false,
					}
				end

				if executable(pint) then
					return {
						command = pint,
						args = { "$FILENAME" },
						cwd = function()
							return root
						end,
						stdin = false,
					}
				end

				return {
					command = "docker",
					args = { "compose", "exec", "-T", "php", "vendor/bin/pint", "$RELATIVE_FILEPATH" },
					cwd = function()
						return root
					end,
					stdin = false,
				}
			end
		end,
	},
}
