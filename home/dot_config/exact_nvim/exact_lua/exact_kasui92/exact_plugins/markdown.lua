-- Rendered headings, code blocks, lists and alerts; the cursor line shows the source.
-- Callout and checkbox completions come from an in-process LSP that blink picks up.
require("render-markdown").setup({
  completions = { lsp = { enabled = true } },
  latex = { enabled = false },
  heading = { sign = false },
  code = { sign = false },
})

-- Soft wrap, also in LSP hover and signature floats
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("kasui92_markdown", { clear = true }),
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
  end,
})
