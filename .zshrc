
# Added by Kiro CLI
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="${PATH:+$PATH:}$HOME/.local/bin" ;; esac

# updates Powerlevel9k Zsh theme making it less verbose or quiet
typeset -g POWERLEVEL9K_INSTANT_PROMPT=off

# Load the shell dotfiles, and then some:
# * ~/.path can be used to extend `$PATH`.
# * ~/.extra can be used for other settings you don’t want to commit.
for file in ~/.{path,bash_prompt,exports,aliases,functions,extra}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# if [[ $TERM_PROGRAM != "WarpTerminal" ]]; then
	# Path to your oh-my-zsh installation.
	export ZSH="$HOME/.oh-my-zsh"

	# Set name of the theme to load --- if set to "random", it will
	# load a random theme each time oh-my-zsh is loaded, in which case,
	# to know which specific one was loaded, run: echo $RANDOM_THEME
	# See https://github.com/robbyrussell/oh-my-zsh/wiki/Themes
	# ZSH_THEME="robbyrussell"
	# ZSH_THEME="bira"
	# ZSH_THEME="fino"
  # load powerlevel9k in your zsh
  # ZSH_THEME=""
  ZSH_THEME="powerlevel10k/powerlevel10k"
# fi


# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in ~/.oh-my-zsh/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to automatically update without prompting.
# DISABLE_UPDATE_PROMPT="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS=true

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# if [[ $TERM_PROGRAM != "WarpTerminal" ]]; then
	# Which plugins would you like to load?
	# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
	# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
	# Example format: plugins=(rails git textmate ruby lighthouse)
	# Add wisely, as too many plugins slow down shell startup.
	plugins=(
		git
		docker
		vscode
		osx
		ruby
		dotenv
		zsh-autosuggestions
		zsh-syntax-highlighting
		web-search
	)
	source $ZSH/oh-my-zsh.sh
# fi

# starting dir
# cd ~/Sites

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
if [[ -n $SSH_CONNECTION ]]; then
  export EDITOR='nvim'
else
  export EDITOR='nvim'
fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# customize POWERLEVEL9K
# POWERLEVEL9K_CONTEXT_TEMPLATE="%n@" # http://www.nparikh.org/unix/prompt.php#zsh
# export DEFAULT_USER="$(whoami)"

NODE_VIRTUAL_ENV_DISABLE_PROMPT=1

# The value is used as the number of trailing directory to retain when expanding the \w and \W prompt string escapes
PROMPT_DIRTRIM=3;


export PATH="$HOME/.bin:$PATH"

# source /usr/local/share/chruby/chruby.sh
# source /usr/local/share/chruby/auto.sh
# chruby ruby-2.7.2

# eval "$(nodenv init -)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
# [[ ! -f ~/.p10k.zsh ]] || {
# 	source ~/.p10k.zsh
# 	if [[$TERM_PROGRAM == "WarpTerminal"]]; then
# 		POWERLEVEL10K_LEFT_PROMT_ELEMENTS=($(POWERLEVEL10K_LEFT_PROMT_ELEMENTS[1,-3]))
# 		POWERLEVEL10K_RIGHT_PROMT_ELEMENTS=($(POWERLEVEL10K_RIGHT_PROMT_ELEMENTS[1,-2]))
# 	fi
# }

# pnpm
export PNPM_HOME="$HOME/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end

# zoxide
eval "$(zoxide init zsh --cmd cd)"

[[ "$TERM_PROGRAM" == "CodeEditApp_Terminal" ]] && . "/Applications/CodeEdit.app/Contents/Resources/codeedit_shell_integration.zsh"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# Added by Antigravity
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(
  $HOME/.docker/completions
  /opt/homebrew/share/zsh/site-functions
  $fpath
)
autoload -Uz compinit
compinit
# End of Docker CLI completions



# homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# go
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"
export GOROOT="/opt/homebrew/opt/go/libexec"

# ruby
export PATH="/opt/homebrew/opt/ruby/bin:/opt/homebrew/lib/ruby/gems/4.0.0/bin:$PATH"

# unzip
export PATH="/opt/homebrew/opt/unzip/bin:$PATH"

# homembrew pkgs
export PATH="/usr/local/bin:/opt/homebrew/bin:$PATH"



# ghostty new tab same dir path
function update_cwd() { printf "\e]7;file://%s%s\a" "$HOST" "$PWD"; }
add-zsh-hook chpwd update_cwd
update_cwd

# share kiro-cli path
export KIRO_CLI_CHAT="$HOME/.local/bin/kiro-cli"
