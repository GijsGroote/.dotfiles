-- Fastest way in the galaxy to use Git.
return {
    "kdheepak/lazygit.nvim",
    cmd = {
        "LazyGit",
        "LazyGitConfig",
        "LazyGitCurrentFile",
        "LazyGitFilter",
        "LazyGitFilterCurrentFile",
    },
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    keys = {
        { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" }
    },
    init = function()
        -- Start lazygit with config.yml plus an nvim-only overlay (editInTerminal: false).
        local dir = vim.fn.expand("~/.config/lazygit/")
        vim.g.lazygit_use_custom_config_file_path = 1
        vim.g.lazygit_config_file_path = { dir .. "config.yml", dir .. "nvim.yml" }
    end,
    config = function()
        -- Called by lazygit's `e` (see ~/.config/lazygit/config.yml) via `nvim --server $NVIM`.
        -- Remember the file, quit lazygit, and open the file from lazygit.nvim's exit callback,
        -- which runs after the plugin has closed its float and returned to the previous window
        -- (opening it earlier puts it in the float, which the plugin then closes).
        local pending = nil
        local function open(file, line)
            vim.cmd.edit(vim.fn.fnameescape(file))
            if line and line > 0 then
                pcall(vim.api.nvim_win_set_cursor, 0, { line, 0 })
            end
        end
        vim.g.lazygit_on_exit_callback = function()
            local p = pending
            pending = nil
            if p then vim.schedule(function() open(p.file, p.line) end) end
        end
        _G.LazygitEdit = function(file, line)
            local buf = vim.api.nvim_get_current_buf()
            if vim.bo[buf].buftype ~= "terminal" then
                open(file, line)
                return ""
            end
            pending = { file = file, line = line }
            local chan = vim.bo[buf].channel
            vim.defer_fn(function() pcall(vim.api.nvim_chan_send, chan, "q") end, 150)
            return ""
        end

        vim.api.nvim_create_autocmd("TermOpen", {
            pattern = "*lazygit*",
            callback = function()
                vim.opt_local.timeoutlen = 0
            end,
        })
    end,
}
