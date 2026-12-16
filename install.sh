#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
packages=(sway waybar alacritty nvim tmux zsh yazi git)
args=(--dir="$PWD" --target="$HOME" --no-folding)
stow --simulate "${args[@]}" "${packages[@]}"
mkdir -p "$HOME/Pictures"
stow "${args[@]}" "${packages[@]}"
