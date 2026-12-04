vim.diagnostic.config({
  virtual_text = {
    prefix = "●",  -- 自定义前缀
    spacing = 4,
  },
  signs = true,
  underline = true,
  update_in_insert = false,
})

vim.lsp.inlay_hint.enable(true)

vim.lsp.enable 'lua_ls'
vim.lsp.enable 'clangd'
vim.lsp.enable 'marksman'
vim.lsp.enable 'rust_analyzer'
