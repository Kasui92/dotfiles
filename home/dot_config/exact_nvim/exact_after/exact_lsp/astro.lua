local mason_tsdk = vim.fn.stdpath("data") .. "/mason/packages/astro-language-server/node_modules/typescript/lib"

-- TypeScript 7 dropped tsserverlibrary.js: astro-ls needs a 6.x or older tsdk
local function is_usable_tsdk(tsdk)
  if tsdk == "" then
    return false
  end

  local major = Kasui92.ts.package_major(vim.fs.dirname(tsdk) .. "/package.json")
  return major > 0 and major < 7
end

---@type vim.lsp.Config
return {
  before_init = function(_, config)
    local tsdk = require("lspconfig.util").get_typescript_server_path(config.root_dir)
    if not is_usable_tsdk(tsdk) then
      tsdk = mason_tsdk
    end

    config.init_options = config.init_options or {}
    config.init_options.typescript = config.init_options.typescript or {}
    config.init_options.typescript.tsdk = tsdk
  end,
}
