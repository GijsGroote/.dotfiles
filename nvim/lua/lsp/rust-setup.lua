vim.lsp.config("rust_analyzer", {
  settings = {
    ["rust-analyzer"] = {
      checkOnSave = true,
    },
  },
})

vim.lsp.enable "rust_analyzer"
