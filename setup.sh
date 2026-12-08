#!/usr/bin/env bash
# Restore the developer setup on a new Mac. Safe to re-run.
set -euo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 1. Xcode command line tools
if ! xcode-select -p >/dev/null 2>&1; then
	xcode-select --install
	echo "Finish the Xcode CLT install, then re-run setup.sh."; exit 1
fi

# 2. Homebrew + Brewfile
if ! command -v brew >/dev/null; then
	/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"
brew bundle --file="$REPO/Brewfile"

# 3. Oh My Zsh, plugins, nvm
[ -d "$HOME/.oh-my-zsh" ] || RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
ZC="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
[ -d "$ZC/plugins/zsh-autosuggestions" ] || git clone https://github.com/zsh-users/zsh-autosuggestions "$ZC/plugins/zsh-autosuggestions"
[ -d "$ZC/plugins/zsh-syntax-highlighting" ] || git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZC/plugins/zsh-syntax-highlighting"
[ -d "$ZC/themes/powerlevel10k" ] || git clone --depth=1 https://github.com/romkatv/powerlevel10k "$ZC/themes/powerlevel10k"
[ -d "$HOME/.nvm" ] || git clone https://github.com/nvm-sh/nvm "$HOME/.nvm"

# 4. Dotfiles (symlinks, with backup)
"$REPO/bootstrap.sh"

# 5. Neovim config (separate repo)
[ -d "$HOME/.config/nvim" ] || git clone https://github.com/auxcoder/nvim-config.git "$HOME/.config/nvim"

# 6. VS Code extensions
if command -v code >/dev/null; then
	xargs -n1 code --install-extension < "$REPO/configs/vscode-extensions.txt"
fi

# 7. Optional macOS defaults (review .osx first): ./.osx
cat <<MSG
Done. Manual steps left:
  - Restore ~/.ssh from your backup, then: gh auth login
  - iTerm2: Settings > General > Settings > load configs/ (com.googlecode.iterm2.plist)
  - Grant Hammerspoon accessibility permissions
  - Optional: review and run ~/.osx (macOS defaults)
MSG
