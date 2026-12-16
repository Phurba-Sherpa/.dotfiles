export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="simple"
plugins=(git)
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

typeset -U path
path=("$HOME/.local/bin" "$HOME/.cargo/bin" "$HOME/.opencode/bin" $path)
alias ls=eza
alias y=yazi
alias oc=opencode
alias cat="batcat --style=plain --paging=never"
set -o vi
if (( $+commands[fzf] )); then
  source <(fzf --zsh)
fi

export NVM_DIR="$HOME/.nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
[[ -s "$NVM_DIR/bash_completion" ]] && source "$NVM_DIR/bash_completion"
if (( $+commands[ng] )); then
  source <(ng completion script)
fi

if [[ -r "$HOME/.zshrc.local" ]]; then
  source "$HOME/.zshrc.local"
fi
