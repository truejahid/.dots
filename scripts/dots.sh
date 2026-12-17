#!/usr/bin/env bash
set -euo pipefail

mkdir -p ~/.config

rm -rf ~/.config/hypr
ln -sfn ~/.dots/hypr ~/.config/hypr

rm -rf ~/.config/nvim
ln -sfn ~/.dots/nvim ~/.config/nvim

rm -rf ~/.config/tmux
ln -sfn ~/.dots/tmux ~/.config/tmux

rm -rf ~/.config/kitty
ln -sfn ~/.dots/kitty ~/.config/kitty

rm -rf ~/.config/swayosd
ln -sfn ~/.dots/swayosd ~/.config/swayosd

rm -rf ~/.zshrc
ln -sfn ~/.dots/zsh/.zshrc ~/.zshrc

rm -rf ~/.zprofile
ln -sfn ~/.dots/zsh/.zprofile ~/.zprofile

rm -rf ~/.config/fontconfig
ln -sfn ~/.dots/fontconfig ~/.config/fontconfig
