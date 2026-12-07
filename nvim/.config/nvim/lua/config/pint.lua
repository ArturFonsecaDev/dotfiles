local M = {}

function M.resolve(bufnr)
  local file = vim.api.nvim_buf_get_name(bufnr)
  local marker = vim.fs.find({ "composer.json", "pint.json", ".pint.json" }, {
    path = file ~= "" and vim.fs.dirname(file) or vim.fn.getcwd(),
    upward = true,
    type = "file",
  })[1]
  local root = marker and vim.fs.dirname(marker) or vim.fn.getcwd()
  local override = vim.env.NVIM_PINT_BIN
  local command
  local args = { "$RELATIVE_FILEPATH" }

  if override and override ~= "" then
    command = override
    if command:sub(1, 2) == "~/" then
      command = vim.env.HOME .. command:sub(2)
    elseif command:sub(1, 1) ~= "/" then
      command = root .. "/" .. command
    end
    if vim.fn.executable(command) ~= 1 then
      error("NVIM_PINT_BIN must point to an executable: " .. command)
    end
  elseif vim.fn.executable(root .. "/vendor/bin/pint") == 1 then
    command = root .. "/vendor/bin/pint"
  else
    command = "docker"
    args = { "compose", "exec", "-T", "php", "vendor/bin/pint", "$RELATIVE_FILEPATH" }
  end

  return {
    command = command,
    args = args,
    cwd = function() return root end,
    stdin = false,
  }
end

return M
