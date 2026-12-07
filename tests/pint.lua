local repo = vim.fn.getcwd()
package.path = repo .. "/nvim/.config/nvim/lua/?.lua;" .. package.path
local pint = require("config.pint")
local root = vim.fn.tempname() .. " project space"
vim.fn.mkdir(root .. "/vendor/bin", "p")
root = vim.uv.fs_realpath(root)
vim.fn.writefile({ "{}" }, root .. "/composer.json")
local buf = vim.api.nvim_create_buf(false, true)
vim.api.nvim_buf_set_name(buf, root .. "/Example file.php")
local function script(path)
  vim.fn.writefile({ "#!/bin/sh", 'printf "%s" "$@"' }, path)
  vim.fn.setfperm(path, "rwx------")
end
local old = vim.env.NVIM_PINT_BIN
vim.env.NVIM_PINT_BIN = nil
script(root .. "/dpint")
local config = pint.resolve(buf)
assert(config.command == "docker", "dpint must not be selected automatically")
assert(config.args[6] == "$RELATIVE_FILEPATH")
script(root .. "/vendor/bin/pint")
config = pint.resolve(buf)
assert(config.command == root .. "/vendor/bin/pint")
assert(config.cwd() == root)
script(root .. "/my wrapper")
vim.env.NVIM_PINT_BIN = "my wrapper"
config = pint.resolve(buf)
assert(config.command == root .. "/my wrapper")
local result = vim.system({ config.command, "Example file.php" }, { cwd = config.cwd(), text = true }):wait()
assert(result.code == 0 and result.stdout == "Example file.php", "argument must stay intact: " .. vim.inspect(result))
vim.env.NVIM_PINT_BIN = root .. "/my wrapper"
assert(pint.resolve(buf).command == root .. "/my wrapper")
vim.env.NVIM_PINT_BIN = "missing executable"
assert(not pcall(pint.resolve, buf), "invalid override must not fall back")
vim.env.NVIM_PINT_BIN = old
vim.fn.delete(root, "rf")
print("Pint resolver: all checks passed")
