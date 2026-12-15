local M = {}

-- Major version by typescript package.json path, read once per nvim session
local cache = {}

-- Major version declared in a typescript package.json, 0 if unreadable
function M.package_major(package_json)
  if cache[package_json] == nil then
    local major = 0
    if vim.fn.filereadable(package_json) == 1 then
      local ok, data = pcall(vim.json.decode, table.concat(vim.fn.readfile(package_json), "\n"))
      if ok then
        major = tonumber(tostring(data.version):match("^(%d+)")) or 0
      end
    end
    cache[package_json] = major
  end

  return cache[package_json]
end

-- TypeScript major version installed for the buffer's project, 0 if none
function M.major(bufnr)
  local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
  local package_json = vim.fs.find("node_modules/typescript/package.json", { upward = true, path = dir })[1]
  if not package_json then
    return 0
  end

  return M.package_major(package_json)
end

return M
