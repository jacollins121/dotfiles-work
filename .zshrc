# Initial zsh configuration provided by Dreams of Autonomy: https://www.youtube.com/watch?v=ud7YxC33Z3w
# Plugin manager - zinit
# This is partially commented out because I do not want a clone with every new shell
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
# [ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
# [ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

# Syntax highlighting/completion
zinit light zsh-users/zsh-syntax-highlighting
#zinit light zsh-users/zsh-completions
#zinit light zsh-users/zsh-autosuggestions
zinit light MichaelAquilina/zsh-you-should-use

# Load completions
autoload -U compinit && compinit

zinit cdreplay -q

# Oh My Posh
eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/atomicBit.omp.json)"

# Keybinds
bindkey '^b' history-search-backward
bindkey '^n' history-search-forward

# Command history
HISTSIZE=100000
HISTFILE=~/.zsh_history
SAVEHIST=$HISTSIZE
#HISTDUP=erase
setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# Completiion styling
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Aliases
alias history='history -f'
alias ls='ls --color'
alias ll='ls -alh'
alias vim='nvim'
alias oc='opencode'
alias timecard="python3 ~/repos/doi/scripts/timekeeper/timecard.py"
alias tc="python3 ~/repos/doi/scripts/timekeeper/timecard.py"

# TFD API key (used by the opencode tennex-model-discovery plugin).
# Stored in macOS Keychain, never in this file. Keys expire every 30 days.
# To set or rotate the key, run:
#   tfd-rotate
# or manually:
#   security add-generic-password -a "$USER" -s TFD_API_KEY -U -w   # prompts for the key (hidden)
#   source ~/.zshrc
#   opencode service restart
export TFD_API_KEY="$(security find-generic-password -s TFD_API_KEY -w 2>/dev/null)"
tfd-rotate() {
  security add-generic-password -a "$USER" -s TFD_API_KEY -U -w || return 1
  export TFD_API_KEY="$(security find-generic-password -s TFD_API_KEY -w)"
  opencode service restart
  echo "TFD_API_KEY rotated"
  source ~/.zshrc
}

# Env vars
export YSU_MESSAGE_POSITION="after"
export GOROOT=/opt/homebrew/Cellar/go
export GOPATH=/opt/homebrew/bin/go
export PATH=$GOPATH/bin:$GOROOT/bin:~/.local/bin:$PATH
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=yes
export OS_ACTIVITY_MODE=disable
export ANSIBLE_FORCE_COLOR=true
export no_proxy='*'
export OBJC_DISABLE_INITIALIZE_FORK_SAFETY=YES

# Generated for envman. Do not edit.
[ -s "$HOME/.config/envman/load.sh" ] && source "$HOME/.config/envman/load.sh"

# Shell integration
source <(fzf --zsh)
export PATH="/opt/homebrew/opt/openjdk/bin:/opt/homebrew/bin:$PATH"
eval "$(zoxide init zsh)"
#terragrunt --install-autocomplete

autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /opt/homebrew/bin/terragrunt terragrunt

# Corporate (Zscaler) CA bundle for AWS CLI - added by setup_zscaler_ca.sh
export AWS_CA_BUNDLE="/Users/collinsjere/.aws/corp-ca-bundle.pem"
