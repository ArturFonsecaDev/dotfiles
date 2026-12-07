# ─────────────────────────────────────────────
# Environment
# ─────────────────────────────────────────────

export EDITOR="nvim"
export SUDO_EDITOR="$EDITOR"

if [[ "$OSTYPE" == linux* && -d /opt/nvim-linux-x86_64/bin ]]; then
    export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
fi


# ─────────────────────────────────────────────
# Aliases
# ─────────────────────────────────────────────

alias c="clear"
alias dev="./dev"

alias gdelb="bash ~/scripts/delete.sh"
alias gauall="git stash && git add . && git stash pop"

alias mc="$HOME/micro"

alias dup="docker compose up -d"
alias dcdown="docker compose down"
alias dupb="docker compose up -d --build"

alias kitty-reload='[[ -n "$KITTY_PID" ]] && kill -SIGUSR1 "$KITTY_PID"'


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

export NVM_DIR="${XDG_CONFIG_HOME:+$XDG_CONFIG_HOME/nvm}"
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"

[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"


# ─────────────────────────────────────────────
# Oh My Zsh
# ─────────────────────────────────────────────

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME=""

plugins=(
    git
    zsh-autosuggestions
    zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"


# ─────────────────────────────────────────────
# Plugins adicionais
# ─────────────────────────────────────────────

[[ -f "$HOME/.zsh-background-notify/bgnotify.plugin.zsh" ]] &&
    source "$HOME/.zsh-background-notify/bgnotify.plugin.zsh"

#[[ -f "$HOME/.terminal-error-sounds/zsh.sh" ]] &&
#    source "$HOME/.terminal-error-sounds/zsh.sh"


# ─────────────────────────────────────────────
# Starship
# ─────────────────────────────────────────────

if command -v starship >/dev/null 2>&1; then
    export STARSHIP_CONFIG="$HOME/.starship.toml"
    eval "$(starship init zsh)"
fi
