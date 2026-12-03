return {
  "PedramNavid/dbtpal",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",
  },
  ft = { "sql", "md", "yaml" },
  config = function()
    require("dbtpal").setup()
    require("telescope").load_extension("dbtpal")
  end,
}
