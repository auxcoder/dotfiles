#!/usr/bin/env bash
# Symlink dotfiles from this repo into $HOME. Existing files are moved to
# ~/.dotfiles-backup/<timestamp>/ first, nothing is deleted.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

HOME_FILES=(
	.aliases .bash_profile .bash_prompt .bashrc .curlrc .editorconfig .exports
	.extra .functions .gdbinit .gitattributes .gitconfig .gitignore .gvimrc
	.hushlogin .inputrc .p10k.zsh .path .screenrc .vim .vimrc
	.wgetrc .zprofile .zshrc
)
XDG_DIRS=(ghostty Hammerspoon2)

link() { # link <source> <target>
	local src="$1" dst="$2"
	if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then return; fi
	if [ -e "$dst" ] || [ -L "$dst" ]; then
		mkdir -p "$BACKUP/$(dirname "${dst#$HOME/}")"
		mv "$dst" "$BACKUP/${dst#$HOME/}"
		echo "backed up $dst"
	fi
	mkdir -p "$(dirname "$dst")"
	ln -s "$src" "$dst"
	echo "linked $dst"
}

for f in "${HOME_FILES[@]}"; do link "$REPO/$f" "$HOME/$f"; done
for d in "${XDG_DIRS[@]}"; do link "$REPO/configs/xdg/$d" "$HOME/.config/$d"; done
mkdir -p "$HOME/.config/kiro"
link "$REPO/configs/xdg/kiro/agents" "$HOME/.config/kiro/agents"
VSC="$HOME/Library/Application Support/Code/User"
for f in settings.json keybindings.json snippets; do link "$REPO/configs/vscode/$f" "$VSC/$f"; done
mkdir -p "$HOME/bin"
for f in "$REPO"/bin/*; do link "$f" "$HOME/bin/$(basename "$f")"; done
