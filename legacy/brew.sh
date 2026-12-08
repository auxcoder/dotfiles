#!/usr/bin/env bash

# Install command-line tools using Homebrew.

# Ask for the administrator password upfront.
sudo -v

# Keep-alive: update existing `sudo` time stamp until the script has finished.
while true; do
	sudo -n true
	sleep 60
	kill -0 "$$" || exit
done 2>/dev/null &

# Make sure we’re using the latest Homebrew.
brew update

# Upgrade any already-installed formulae.
brew upgrade --all

# Install GNU core utilities (those that come with OS X are outdated).
# Don’t forget to add `$(brew --prefix coreutils)/libexec/gnubin` to `$PATH`.
brew install coreutils
sudo ln -s /usr/local/bin/gsha256sum /usr/local/bin/sha256sum

# Install some other useful utilities like `sponge`.
brew install moreutils
# Install GNU `find`, `locate`, `updatedb`, and `xargs`, `g`-prefixed.
brew install findutils
# Install GNU `sed`, overwriting the built-in `sed`.
brew install gnu-sed --with-default-names
# Install Bash 4.
# Note: don’t forget to add `/usr/local/bin/bash` to `/etc/shells` before
# running `chsh`.
brew install bash
brew tap homebrew/versions
brew install bash-completion2

# Install `wget` with IRI support.
brew install wget --with-iri

# Install RingoJS and Narwhal.
# Note that the order in which these are installed is important;
# see http://git.io/brew-narwhal-ringo.
#brew install ringojs
#brew install narwhal

# Install more recent versions of some OS X tools.
brew install vim --override-system-vi
brew install neovim
brew install grep
brew install openssh
# brew install screen # classic terminal multiplexer

# Install font tools.
brew tap bramstein/webfonttools
brew install sfnt2woff        # ttf to woff converter
brew install sfnt2woff-zopfli # compress woff
brew install woff2            # utilities to create and convert woff

# configure shell
brew install powerlevel10k

# Install some CTF tools; see https://github.com/ctfs/write-ups.
# brew install aircrack-ng
# brew install bfg
# brew install binutils
# brew install binwalk
# brew install cifer
# brew install dex2jar
# brew install dns2tcp
# brew install fcrackzip
# brew install foremost
# brew install hashpump
# brew install hydra
# brew install john
# brew install knock
# brew install netpbm
# brew install nmap
# brew install pngcheck
# brew install socat
# brew install sqlmap
# brew install tcpflow
# brew install tcpreplay
# brew install tcptrace
# brew install ucspi-tcp # `tcpserver` etc.
# brew install xpdf
# brew install xz

# Install other useful binaries.
# Like grep but Ack only searches the stuff that makes sense to search
brew install ack
# Control the macOS dark mode from the command-line
brew install dark-mode
#brew install exiv2
brew install zsh
brew install git
brew install git-flow
brew install git-lfs
# brew install imagemagick --with-webp
brew install lua
brew install ctags
# brew install lynx
# brew install p7zip
# brew install pigz
# brew install pv
# brew install rename
# brew install rhino
# brew install speedtest_cli
# brew install ssh-copy-id
# brew install tree
# brew install webkit2png
# brew install zopfli
brew install zoxide
brew install fzf
brew install gnu-sed
brew install fish
brew install lazygit
brew install docker
# brew install dive # exploring a docker image, layer contents
# brew install ctop # top-like interface for container metrics
# brew install lazydocker # terminal UI for both docker and docker-compose
# databases
brew install node
brew install sqlite
# brew install redis
brew install postgresql
# Install scripts tools
brew install bat # bat is an enhanced version of the cat command
# npm install --global hunkdiff # for old machines
brew install hunk # a review-first terminal diff viewer
# brew install TomAnthony/brews/itermocil # static config for Iterm2
# brew install caskroom/cask/brew-cask

# Install desktop apps
brew cask install google-chrome sublime-text transmit sourcetree sequel-pro dropbox firefox spotify

# Remove outdated versions from the cellar.
brew cleanup
