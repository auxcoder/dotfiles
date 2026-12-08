# Restore:  brew bundle --file=~/Sites/dotfiles/Brewfile
# Refresh:  brew bundle dump --force --file=/tmp/Brewfile.live, then merge by hand.
# Active entries match what is installed on the current machine. Commented entries are
# apps present in /Applications that were installed manually, uncomment what you want managed.

tap 'anomalyco/tap'
tap 'hammerspoon/tap'
tap 'largemodgames/spotatui', 'https://github.com/LargeModGames/homebrew-spotatui'

# Shell and CLI
brew 'bat'
brew 'fd'
brew 'fzf'
brew 'ripgrep'
brew 'zoxide'
brew 'powerlevel10k'
brew 'superfile'
brew 'poppler'
brew 'unzip'
brew 'wget'

# Dev (node/go/rust/python/php/ruby/composer are also what Neovim's Mason needs to install its LSPs)
brew 'git'
brew 'neovim'
brew 'go'
brew 'rust'
brew 'ruby'
brew 'node'
brew 'python@3.14'
brew 'php@8.5', link: true
brew 'composer'

# Not here on purpose: global npm CLIs. /usr/local/lib/node_modules holds ~60 Intel-era ones (expo-cli, sails,
# typings, forever...), several already broken on node 26. Mason manages the editor LSPs.

# AI tools
brew 'anomalyco/tap/opencode-v2'
brew 'pi-coding-agent'

# Fun
brew 'largemodgames/spotatui/spotatui'

# Window management / automation
cask 'hammerspoon/tap/hammerspoon2'

# Fonts: Ghostty uses Iosevka Nerd Font, iTerm2 uses Meslo LGL Nerd Font, VS Code uses Fira Code
cask 'font-iosevka-nerd-font'
cask 'font-meslo-lg-nerd-font'
cask 'font-fira-code-nerd-font'

# Apps installed by hand today (present in /Applications), taken as wanted
cask 'ghostty'
cask 'iterm2'
cask 'visual-studio-code'
cask 'kiro'
cask 'docker-desktop'
cask 'google-chrome'
cask 'postman'
cask 'sublime-text'
cask 'dropbox'
cask 'spotify'

# Optional, also present in /Applications (installed by hand)
# cask "cmux"
# cask "codeedit"
# cask "warp"
# cask "figma"
# cask "brave-browser"
# cask "phpstorm"
# cask "sourcetree"
# cask "pgadmin4"
# cask "postico"
# cask "mysqlworkbench"
# cask "db-browser-for-sqlite"
# cask "cyberduck"
# cask "transmission"
# cask "zoom"
# cask "keycastr"
# cask "appcleaner"
# cask "flux-app"
# cask "blender"
# cask "the-unarchiver"
# cask "menumeters"
# cask "onyx"
# cask "sip"
# cask "poedit"
# cask "teamviewer"
# cask "whatsapp"
# cask "onedrive"
# cask "microsoft-teams"
# cask "microsoft-word"
# cask "microsoft-excel"
# cask "microsoft-outlook"
# cask "microsoft-onenote"
# cask "affinity-designer"
# cask "affinity-photo"
# cask "freecad"
# cask "shapr3d"
# cask "hyperframes"

# Present but with no usable cask (download by hand or Mac App Store): FileZilla, Sequel Pro (use sequel-ace),
# Ophiuchi, Macrowave, Capture One 20, Skitch, GIPHY Capture, Amphetamine, EOBD-Facile, Falcon, Port Radar,
# ArtCraft Launcher, PhotoCraft, Skype (discontinued).
# Company-managed, installed by IT: GlobalProtect, SentinelOne, NinjaRMM, SysAid, Adobe Creative Cloud.

# Not installed now (were in the old brew.sh or in dotfiles), uncomment if you still want them
# brew "gh"          # ~/.config/gh exists but gh is gone
# brew "lazygit"
# brew "git-lfs"
# brew "postgresql@17"  # .extra has pq* aliases
# brew "mysql"          # .extra has sql* aliases

# Mac App Store (install by hand or via `brew install mas`):
# Xcode, Keynote, Numbers, Pages, GarageBand, iMovie, Amphetamine, Color Picker, Sip, Skitch, MKPlayer, GIPHY Capture, CleanMyDrive 2, Macrowave
