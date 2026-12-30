# completion
zstyle :compinstall filename ~/.zshrc
autoload -Uz compinit && compinit

# history
HISTFILE=~/.zsh_history
HISTSIZE=1000
SAVEHIST=1000
setopt incappendhistory

# alias
alias px='pnpm -s dlx'
alias gg='ghq get --look'
alias gd='cd $(ghq list -p | fzf)'

# 1Passwordが使えるように
alias ssh='/mnt/c/Windows/System32/OpenSSH/ssh.exe'
alias ssh-add='/mnt/c/Windows/System32/OpenSSH/ssh-add.exe'

# fzf
function fzf-select-history() {
    BUFFER=$(history -n -r 1 | fzf --query "$LBUFFER")
    CURSOR=$#BUFFER
    zle reset-prompt
}
zle -N fzf-select-history
bindkey '^r' fzf-select-history

# bindkey
bindkey '^[[1;5C' forward-word # Ctrl-→
bindkey '^[[1;5D' backward-word # Ctrl-←
bindkey '^H' backward-kill-word  # Ctrl-Backspace

# envs
BROWSER=/mnt/c/Windows/explorer.exe

# cli
export PATH="/home/linuxbrew/.linuxbrew/bin:/home/linuxbrew/.linuxbrew/sbin:/home/linuxbrew/.linuxbrew/opt/libpq/bin:$PATH"
eval "$(starship init zsh)"
eval "$(~/.local/bin/mise activate zsh)"
(( $+commands[code] )) || code() {
    "$(wslpath "$(/mnt/c/Windows/System32/where.exe '$PATH:code' | head -n 1 | tr -d '\r')")" "$@"
}
source /home/linuxbrew/.linuxbrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /home/linuxbrew/.linuxbrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# zsh-syntax-highlighting
ZSH_HIGHLIGHT_STYLES[precommand]='fg=blue'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=blue'
