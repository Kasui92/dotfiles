-- Rendered headings, code blocks, lists and alerts; the cursor line shows the source.
-- Callout and checkbox completions come from an in-process LSP that blink picks up.
require("render-markdown").setup({
  completions = { lsp = { enabled = true } },
  heading = { sign = false },
  code = { sign = false },
})

-- LSP hover and signature floats are markdown too: they get wrap but no keys
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("kasui92_markdown", { clear = true }),
  pattern = "markdown",
  callback = function(ev)
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.breakindent = true
    if vim.bo[ev.buf].buftype ~= "" then
      return
    end
    vim.keymap.set(
      "n",
      "<leader>um",
      "<cmd>RenderMarkdown buf_toggle<cr>",
      { buffer = ev.buf, desc = "󰍔 Markdown render" }
    )
  end,
})
