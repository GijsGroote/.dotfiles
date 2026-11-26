-- LSP setup using the native vim.lsp.config / vim.lsp.enable API (nvim 0.11+).
-- nvim-lspconfig only provides the default server configs (its lsp/*.lua files).
require("nvim-dap-virtual-text").setup {}

local def = require "lsp.default-lsp"

-- Defaults for every server.
vim.lsp.config("*", {
  capabilities = def.capabilities,
})

-- Keymaps for every server. Done via LspAttach instead of on_attach so the
-- server's own on_attach from nvim-lspconfig (e.g. pyright/rust_analyzer
-- commands) isn't overwritten.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
  callback = function(args)
    def.on_attach(vim.lsp.get_client_by_id(args.data.client_id), args.buf)
  end,
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
      },
      diagnostics = {
        globals = { "vim" },
      },
      hint = { enable = true },
      signatureHelp = { enable = true },
    },
  },
})

-- Crossplane language server (not shipped by nvim-lspconfig).
vim.lsp.config("up", {
  cmd = { "up", "xpls", "serve", "--verbose" },
  filetypes = { "yaml" },
  root_markers = { "crossplane.yaml" },
})

vim.lsp.config("bashls", {
  filetypes = { "sh", "zsh" },
})

vim.lsp.config("yamlls", {
  filetypes = { "yaml", "yml" },
  flags = { debounce_text_changes = 150 },
  settings = {
    yaml = {
      format = {
        enable = true,
        singleQuote = true,
        printWidth = 120,
      },
      hover = true,
      completion = true,
      validate = true,
      schemas = {
        ["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
        ["http://json.schemastore.org/github-action"] = { ".github/action.{yml,yaml}" },
      },
      schemaStore = {
        enable = true,
        url = "https://www.schemastore.org/api/json/catalog.json",
      },
    },
  },
})

vim.lsp.config("gopls", {
  cmd = { "gopls" },
  settings = {
    gopls = {
      -- for postfix snippets and analyzers
      experimentalPostfixCompletions = true,
      analyses = {
        unusedparams = true,
        shadow = true,
      },
      staticcheck = true,
      hints = {
        enabled = true,
        rangeVariableTypes = true,
        prameterNames = true,
        functionTypeParameters = true,
        constantValues = true,
        compositeLiteralTypes = true,
        compositeLiteralFields = true,
        assignVariableTypes = true,
      },
    },
  },
})

vim.lsp.enable { "lua_ls", "marksman", "up", "bashls", "yamlls", "ionide", "gopls" }

-- PROJECT: lsp_lines
-- When using lsp_lines, this needs to be disabled
vim.diagnostic.config {
  virtual_text = true,
}
