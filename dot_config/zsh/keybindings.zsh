bindkey -e

if (( ${+widgets[history-substring-search-up]} )); then
  _up=history-substring-search-up; _down=history-substring-search-down
else
  autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
  zle -N up-line-or-beginning-search
  zle -N down-line-or-beginning-search
  _up=up-line-or-beginning-search; _down=down-line-or-beginning-search
fi
bindkey '^[[A' $_up;   bindkey '^[OA' $_up
bindkey '^[[B' $_down; bindkey ' $_down
unset _up _down

bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word
bindkey '^H' backward-kill-word
bindkey '^[[3;5~' kill-word
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^[[3~' delete-char

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line
