このリポジトリは`mise bootstrap`で管理するdotfiles。WSL2とDockerがターゲット。

## スクリプト

- `./scripts/update.sh` — `$HOME` 側で `brew install` した分を `home/dot_Brewfile` にダンプする
- `./scripts/lint.sh` — シェルスクリプトを shellcheck にかける

## 動作確認

変更後は以下の両方が通ることを確認する。

- `./scripts/lint.sh`
- `docker build -t dotfiles .` — セットアップフローが最後まで通ることの確認
