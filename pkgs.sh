#!/usr/bin/env bash
set -euo pipefail

SYSTEM_PKGS=(
  base-devel
  linux-lts
  upower
  power-profiles-daemon
  python-gobject
)

GPU_PKGS=(
  mesa
  vulkan-radeon
)

HYPRLAND_PKGS=(
  hyprland
  xdg-desktop-portal-hyprland
  brightnessctl
  playerctl
  hypridle
  hyprlock
  hyprsunset
)

AUDIO_PKGS=(
  pipewire
  pipewire-pulse
  pipewire-alsa
  pipewire-jack
  wireplumber
  pavucontrol
)

APP_PKGS=(
  firefox
  kitty
  thunar
  mpv
  imv
  obs-studio
)

SHELL_PKGS=(
  tmux
  zsh
  git
  github-cli
  curl
  fzf
  zoxide
  neovim
  tree-sitter-cli
  ripgrep
  fd
  tree
)

FONT_PKGS=(
  ttf-jetbrains-mono-nerd
  noto-fonts
  noto-fonts-cjk
  noto-fonts-emoji
  noto-fonts-extra
)

THEME_PKGS=(
  papirus-icon-theme
  nwg-look
  qt6ct
  adw-gtk-theme
)

LSP_PKGS=(
  bash-language-server
  shellcheck
  shfmt
  clang
  vscode-css-languageserver
  vscode-html-languageserver
  vscode-json-languageserver
  lua-language-server
  marksman
  pyright
  ruff
  tombi
)

MISC_PKGS=(
  xdg-user-dirs
  wl-clipboard
  grim
  slurp
  tesseract
  tesseract-data-eng
  swayosd
)

ALL_PKGS=(
  "${SYSTEM_PKGS[@]}"
  "${GPU_PKGS[@]}"
  "${HYPRLAND_PKGS[@]}"
  "${AUDIO_PKGS[@]}"
  "${APP_PKGS[@]}"
  "${SHELL_PKGS[@]}"
  "${FONT_PKGS[@]}"
  "${THEME_PKGS[@]}"
  "${LSP_PKGS[@]}"
  "${MISC_PKGS[@]}"
)

sudo pacman -Syu --noconfirm --needed "${ALL_PKGS[@]}"
