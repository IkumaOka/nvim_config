return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPost", "BufWritePost" },
  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
      go = { "golangci-lint" },
      python = { "ruff" },
      javascript = { "eslint" },
      typescript = { "eslint" },
      javascriptreact = { "eslint" },
      typescriptreact = { "eslint" },
      vue = { "eslint" },
      sql = { "sqlfluff" },
    }

    -- dbt's jinja templater needs a real file path, not stdin
    lint.linters.sqlfluff.args = { "lint", "--format=json" }
    lint.linters.sqlfluff.stdin = false

    vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost" }, {
      callback = function()
        lint.try_lint()
      end,
    })
  end,
}
