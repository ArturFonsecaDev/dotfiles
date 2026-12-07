return {
  {
    "stevearc/conform.nvim",
    opts = function(_, opts)
      opts.formatters_by_ft = opts.formatters_by_ft or {}
      opts.formatters = opts.formatters or {}
      opts.formatters_by_ft.php = { "laravel_pint" }
      opts.formatters_by_ft.blade = { "blade-formatter" }
      opts.formatters.laravel_pint = require("config.pint").resolve
    end,
  },
}
