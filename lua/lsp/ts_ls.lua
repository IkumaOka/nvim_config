-- .vue の <script> を ts_ls で解析させるため、vue-language-server 同梱の TypeScript プラグインを読み込む
local vue_language_server_path = vim.fn.stdpath("data")
    .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

return {
    init_options = {
        plugins = {
            {
                name = "@vue/typescript-plugin",
                location = vue_language_server_path,
                languages = { "vue" },
            },
        },
    },
    filetypes = {
        'javascript',
        'javascriptreact',
        'typescript',
        'typescriptreact',
        'vue',
    },
    settings = {
        typescript = {
            inlayHints = { -- コード上に型ヒントを薄く表示する
                includeInlayParameterNameHints = 'all',
                includeInlayVariableTypeHints = true,
            }
        }
    }
}
