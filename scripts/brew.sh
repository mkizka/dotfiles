#!/usr/bin/env bash
set -euo pipefail

brew=/home/linuxbrew/.linuxbrew/bin/brew
if [ ! -x "$brew" ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

eval "$("$brew" shellenv)"
brew bundle cleanup --global --force
brew bundle --global
