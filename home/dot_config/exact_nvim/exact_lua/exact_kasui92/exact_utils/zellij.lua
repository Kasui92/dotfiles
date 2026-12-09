local M = {}

-- Floating zellij pane with a shell in dir
function M.float(dir)
  vim.system({ "zellij", "action", "new-pane", "--floating", "--cwd", dir })
end

return M
