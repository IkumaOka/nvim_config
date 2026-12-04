-- 切り替え候補のテーマ。どれを使うかは core.theme が状態ファイルから決める
return {
  { "ellisonleao/gruvbox.nvim", lazy = true, opts = {} },
  { "rebelot/kanagawa.nvim", lazy = true, opts = {} },
  { "catppuccin/nvim", name = "catppuccin", lazy = true, opts = {} },
  { "folke/tokyonight.nvim", lazy = true, opts = {} },
  { "rose-pine/neovim", name = "rose-pine", lazy = true, opts = {} },
  {
    "sainnhe/everforest",
    lazy = true,
    init = function()
      vim.g.everforest_background = "medium"
      vim.g.everforest_better_performance = 1
    end,
  },
  { "EdenEast/nightfox.nvim", lazy = true, opts = {} },
}
