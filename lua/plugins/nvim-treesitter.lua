return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
        local ensure_installed = {
            "python", "lua", "vim", "vimdoc", "bash",
            "json", "yaml", "toml", "markdown", "markdown_inline",
            "javascript", "typescript", "tsx", "rust",
            "vue", "html", "css",
        }
        require("nvim-treesitter").setup({
            ensure_installed = ensure_installed,
        })

        -- main branchではhighlight.enableが廃止されたため、FileType時に明示的に起動する
        -- (vimdoc→help, bash→sh, tsx→typescriptreact, markdown_inlineはmarkdownへのinjectionなので対象外)
        vim.api.nvim_create_autocmd("FileType", {
            pattern = {
                "python", "lua", "vim", "help", "sh",
                "json", "yaml", "toml", "markdown",
                "javascript", "typescript", "typescriptreact", "rust",
                "vue", "html", "css",
            },
            callback = function()
                -- パーサー未インストールのときにエラーにしない
                pcall(vim.treesitter.start)
            end,
        })
    end,
}
