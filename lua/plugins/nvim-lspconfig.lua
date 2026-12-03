return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "mason-org/mason.nvim",
        "mason-org/mason-lspconfig.nvim",
        "saghen/blink.cmp",
    },
    config = function()
        require("mason").setup()

        local ensure_installed = { 'gopls', 'lua_ls', 'pyright', 'ruff', 'rust_analyzer', 'ts_ls', 'vue_ls', 'jsonls', 'yamlls', 'ocamllsp' }

        local capabilities = require("blink.cmp").get_lsp_capabilities()

        for _, server_name in ipairs(ensure_installed) do
            local opts = {
                capabilities = capabilities,
            }
            local has_custom_opts, custom_opts = pcall(require, "lsp." .. server_name)
            if has_custom_opts then
                opts = vim.tbl_deep_extend("force", opts, custom_opts)
            end
            vim.lsp.config(server_name, opts)
        end

        -- mason-lspconfig v2 はインストール済みサーバーを自動で vim.lsp.enable する
        require("mason-lspconfig").setup {
            ensure_installed = ensure_installed,
        }
    end
}
