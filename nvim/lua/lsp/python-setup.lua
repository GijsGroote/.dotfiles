local dap_virt_text = require("nvim-dap-virtual-text")
dap_virt_text.setup()

-- pyright's :LspPyrightOrganizeImports and :LspPyrightSetPythonPath commands
-- come from nvim-lspconfig's default config.
vim.lsp.config("pyright", {
  settings = {
    python = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",
      },
    },
  },
})

vim.lsp.enable { "ruff", "pyright" }

-- DAP for python
local dap = require "dap"
require("dap-python").setup("python")

local wk = require("which-key")

wk.add({
    group = "Debugger",
    name = "debugger",
    mode = { "n", "t" },
    { "<leader>dt", dap.terminate, desc = "Terminate Debugger" },
    {"<leader>dc",  dap.continue, desc = "Start/Continue Debugger" },
    { "<leader>dl", dap.run_last, desc = "Run Last Debug Session" },
    { "<leader>dk", dap.up, desc = "Go up the stacktrace" },
    { "<leader>dj", dap.down, desc = "Go down the stacktrace" },
    { "<leader>di", dap.step_into, desc = "Step into the current code." },
    -- { "<leader>lb", dap.list_breakpoints, desc = 'List Breakpoints'},
})

