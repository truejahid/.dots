export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git vi-mode zsh-autosuggestions)

source $ZSH/oh-my-zsh.sh

PROMPT="%(?:%{$fg_bold[green]%}%1{➜%}:%{$fg_bold[red]%}%1{➜%}) %{$fg[cyan]%}%c%{$reset_color%}"
PROMPT+=' $(git_prompt_info)'

unalias -a
alias ls="ls --color=auto"
alias grep="grep --color=auto"

export EDITOR="nvim"
export VISUAL="nvim"
export KEYTIMEOUT=1

bindkey "^e" edit-command-line
bindkey -M vicmd "^e" edit-command-line

export FZF_DEFAULT_OPTS="--highlight-line --color=bg+:#1c1c1c"
source <(fzf --zsh)

eval "$(zoxide init zsh)"
