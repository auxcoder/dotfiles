# dotfiles

Personal macOS (Apple Silicon) developer setup. Originally forked from [mathiasbynens/dotfiles](https://github.com/mathiasbynens/dotfiles).

## Restore on a new Mac

```bash
xcode-select --install   # if git is missing
git clone https://github.com/auxcoder/dotfiles.git ~/Sites/dotfiles
cd ~/Sites/dotfiles && ./setup.sh
```

`setup.sh` is idempotent and does, in order:

1. Installs Xcode CLT and Homebrew.
2. Runs `brew bundle` on `Brewfile` (formulae, taps, casks, Nerd Fonts).
3. Installs Oh My Zsh, zsh-autosuggestions, zsh-syntax-highlighting, powerlevel10k, nvm.
4. Runs `bootstrap.sh`, which symlinks files into `$HOME` and moves any existing file to `~/.dotfiles-backup/<timestamp>/`.
5. Clones the Neovim config ([auxcoder/nvim-config](https://github.com/auxcoder/nvim-config)) into `~/.config/nvim`.
6. Installs the VS Code extensions in `configs/vscode-extensions.txt`.

## Layout

| Path | Purpose |
| --- | --- |
| `.zshrc`, `.zprofile`, `.p10k.zsh` | zsh + Oh My Zsh + powerlevel10k (main shell) |
| `.aliases`, `.exports`, `.functions`, `.path`, `.bash_prompt` | shared shell config, sourced by `.zshrc` |
| `.extra` | personal aliases (project paths, pnpm, git) |
| `.gitconfig`, `.vimrc`, ... | tool configs, symlinked to `$HOME` |
| `configs/xdg/` | `~/.config` apps: ghostty, Hammerspoon2, kiro agents |
| `configs/` | iTerm2 plist, VS Code extension list |
| `Brewfile` | all packages and apps |
| `.osx` | optional macOS defaults (2016 vintage, review before running) |
| `legacy/brew.sh` | old install script, kept for reference |

## Keeping it current

```bash
brew bundle dump --force --file=Brewfile   # then review `git diff Brewfile`
code --list-extensions > configs/vscode-extensions.txt
```

Edit files in this repo (they are symlinked), then commit. Adding a new dotfile means adding it to `HOME_FILES` or `XDG_DIRS` in `bootstrap.sh`.

## Not in this repo (restore by hand)

- `~/.ssh` keys and `gh auth login`. Never commit them.
- Secrets in `~/.kiro/secrets.json`, `~/.config/cmux`, `~/.config/gh/hosts.yml`.
- App licenses, Mac App Store apps (see the commented `mas` lines in `Brewfile`), Dropbox content.
- Hammerspoon needs Accessibility permission in System Settings.
- iTerm2: load `configs/com.googlecode.iterm2.plist` (Settings > General > Settings).
