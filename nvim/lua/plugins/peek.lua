-- Live Markdown preview in the browser (synced while editing).
-- Requires deno.

return {
    "toppair/peek.nvim",
    build = "deno task --quiet build:fast",
    ft = "markdown",
    keys = {
        {
            "<leader>md",
            function()
                local peek = require("peek")
                if peek.is_open() then peek.close() else peek.open() end
            end,
            desc = "Toggle Markdown preview",
        },
    },
    opts = {
        app = "browser", -- browser so hyperlinks open normally
        filetype = { "markdown" },
    },
}
