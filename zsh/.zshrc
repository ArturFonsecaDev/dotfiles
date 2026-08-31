# ─────────────────────────────────────────────
# Powerlevel10k instant prompt
# ─────────────────────────────────────────────

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# ─────────────────────────────────────────────
# Environment
# ─────────────────────────────────────────────

export EDITOR="nvim"
export SUDO_EDITOR="$EDITOR"

export PATH="$PATH:/opt/nvim-linux-x86_64/bin"


# ─────────────────────────────────────────────
# Aliases
# ─────────────────────────────────────────────

alias c="clear"

alias gdelb="bash ~/scripts/delete.sh"
alias gauall="git stash && git add . && git stash pop"

alias mc="$HOME/micro"

alias dup="docker compose up -d"
alias dcdown="docker compose down"
alias dupb="docker compose up -d --build"

alias kitty-reload='[[ -n "$KITTY_PID" ]] && sudo kill -SIGUSR1 "$KITTY_PID"'


# ─────────────────────────────────────────────
# Functions
# ─────────────────────────────────────────────

# E-Saude only
ptest() {
    local procs="$1"
    shift

    docker exec esaude_php \
        ./vendor/bin/paratest \
        --processes "$procs" \
        "$@"
}


# ─────────────────────────────────────────────
# NVM
# ─────────────────────────────────────────────

export NVM_DIR="${XDG_CONFIG_HOME:-$HOME/.nvm}"

[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"


# ─────────────────────────────────────────────
# Oh My Zsh
# ─────────────────────────────────────────────

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"


# ─────────────────────────────────────────────
# Powerlevel10k
# ─────────────────────────────────────────────

typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

[[ -f "$HOME/.p10k.zsh" ]] && source "$HOME/.p10k.zsh"


# ─────────────────────────────────────────────
# Plugins adicionais
# ─────────────────────────────────────────────

[[ -f "$HOME/.zsh-background-notify/bgnotify.plugin.zsh" ]] &&
    source "$HOME/.zsh-background-notify/bgnotify.plugin.zsh"

[[ -f "$HOME/.terminal-error-sounds/zsh.sh" ]] &&
    source "$HOME/.terminal-error-sounds/zsh.sh"
