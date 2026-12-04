# nvim_config

## テーマの切り替え

nvim と WezTerm のテーマは `~/.local/state/theme/current` を共有している。nvim では `:Theme`、シェルでは `theme` で切り替える。

シェルの `theme` コマンドは `bin/theme` にある。新しい環境では PATH の通った場所にリンクする。

```sh
ln -s ~/.config/nvim/bin/theme ~/.local/bin/theme
```
