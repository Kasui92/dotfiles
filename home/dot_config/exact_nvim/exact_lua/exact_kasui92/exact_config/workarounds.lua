-- Workarounds for upstream bugs; remove each once fixed upstream

-- neovim/neovim#40290, fixed by #42301 after 0.12.7: the treesitter fold refresh on OptionSet
-- (foldminlines, set by codediff) fails with "Invalid buffer id" on wiped buffers
require("vim.treesitter._fold")
for _, au in ipairs(vim.api.nvim_get_autocmds({ event = "OptionSet" })) do
  if au.desc == "Refresh treesitter folds" then
    vim.api.nvim_del_autocmd(au.id)
  end
end
