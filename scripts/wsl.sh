#!/usr/bin/env bash
set -euo pipefail

if [ ! -e /usr/bin/wslpath ]; then
  exit 0
fi

wsl_dir="$(cd "$(dirname "$0")/../home/dot_config/wsl" && pwd)"

# Windows ユーザのホームディレクトリ (例: C:\Users\foo) を取得する
# (cmd.exe を WSL のパスから起動すると stderr に UNC 警告が出るので捨てる)
windows_home_path="$(/mnt/c/Windows/System32/cmd.exe /c 'echo %USERPROFILE%' 2> /dev/null | tr -d '\r')"

# WSL から見たパス (例: /mnt/c/Users/foo) に変換する
windows_home="$(wslpath "$windows_home_path")"

# .wslconfig は Windows 側から読まれるので Windows ホームに置く
cp --force "$wsl_dir/dot_wslconfig" "$windows_home/.wslconfig"

# wsl.conf は WSL 側から /etc/wsl.conf として読まれるのでシンボリックリンクを張る
sudo ln --symbolic --force --no-dereference "$wsl_dir/wsl.conf" /etc/wsl.conf
