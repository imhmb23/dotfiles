#!/usr/bin/env bash
# Run as your normal user (not with sudo). Safe to run again.
set -euo pipefail
D="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "==> Packages"
sudo apt update
sudo apt install -y neovim gdu wl-clipboard git curl unzip fontconfig

echo "==> fzf (latest; some apt versions are too old for this config)"
[ -d "$HOME/.fzf" ] || git clone --depth 1 https://github.com/junegunn/fzf.git "$HOME/.fzf"
"$HOME/.fzf/install" --bin

echo "==> BlexMono Nerd Font"
F="$HOME/.local/share/fonts/BlexMono"
mkdir -p "$F"
tmp="$(mktemp -d)"
curl -fL -o "$tmp/font.zip" https://github.com/ryanoasis/nerd-fonts/releases/latest/download/IBMPlexMono.zip
unzip -oq "$tmp/font.zip" -d "$F"
rm -rf "$tmp"
fc-cache -f

echo "==> Symlinks (existing files are renamed to *.bak.<time>)"
link() {
  mkdir -p "$(dirname "$2")"
  if [ -e "$2" ] && [ ! -L "$2" ]; then mv "$2" "$2.bak.$(date +%s)"; fi
  ln -sfn "$1" "$2"
  echo "   $2 -> $1"
}
link "$D/nvim"            "$HOME/.config/nvim"
link "$D/fzf/.fzfrc"      "$HOME/.fzfrc"
link "$D/gdu/.gdu.yaml"   "$HOME/.gdu.yaml"

line="source \"$D/bash/shell.sh\""
grep -qxF "$line" "$HOME/.bashrc" || echo "$line" >> "$HOME/.bashrc"

# Restore saved COSMIC Terminal settings, if you have backed them up
if [ -d "$D/cosmic-term/com.system76.CosmicTerm" ]; then
  mkdir -p "$HOME/.config/cosmic"
  cp -r "$D/cosmic-term/com.system76.CosmicTerm" "$HOME/.config/cosmic/"
fi

echo "Done. Close the terminal, reopen it, then follow the COSMIC steps."
