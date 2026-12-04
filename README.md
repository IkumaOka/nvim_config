# nvim_config

Neovim の設定。プラグインは lazy.nvim、LSP は mason で入れる。

## 新しい Mac でのセットアップ

```sh
# Neovim と、nvim-treesitter（main ブランチ）がパーサーを作るのに使う CLI
brew install neovim tree-sitter-cli

# フォント（WezTerm で使う。英字:日本語が 3:5 で揃い、Nerd Font のアイコンも入っている）
brew install --cask font-udev-gothic-nf

# 設定を置く
git clone git@github.com:IkumaOka/nvim_config.git ~/.config/nvim

# シェルの theme コマンドを PATH の通った場所にリンクする
mkdir -p ~/.local/bin
ln -s ~/.config/nvim/bin/theme ~/.local/bin/theme
```

初回起動時に lazy.nvim がプラグインを、mason が LSP サーバーを自動で入れる。終わったら `:checkhealth` で確かめる。

WezTerm の設定は別リポジトリ（wezterm_config）にある。

## テーマの切り替え

nvim と WezTerm は `~/.local/state/theme/current` に書いたテーマ ID を共有している。どこで切り替えても、開いている nvim と WezTerm がすべて追従する。

| 場所 | 操作 |
|---|---|
| nvim | `:Theme`（一覧から選ぶ）、`:Theme gruvbox`、`:Theme random` |
| nvim | `<leader>ut` で一覧から選ぶ、`<leader>uT` でランダム |
| シェル | `theme`（一覧を表示）、`theme catppuccin`、`theme random` |

使えるテーマは gruvbox、kanagawa-wave、kanagawa-dragon、catppuccin、tokyonight、rose-pine、everforest、nightfox。状態ファイルがなければ gruvbox になる。

### テーマを足すとき

次の4か所に同じ ID で追加する。

1. `lua/core/theme.lua` の `M.themes`（nvim の colorscheme 名）
2. `lua/plugins/colorschemes.lua`（テーマのプラグイン）
3. `bin/theme` の `themes`
4. wezterm_config の `wezterm.lua` の `themes`（WezTerm 組み込みの配色名）

WezTerm の配色名は組み込みの一覧（`wezterm.color.get_builtin_schemes()`）にある名前と完全に一致させる。
