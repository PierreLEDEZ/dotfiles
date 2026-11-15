# Alias communs à bash et zsh
if command -v eza >/dev/null 2>&1; then
  alias ls='eza --icons=auto --group-directories-first'
  alias ll='eza --icons=auto --group-directories-first --git -la'
  alias lt='eza --tree --level=2 --icons=auto'
  alias tree='eza --tree --icons'
fi

if command -v nvim >/dev/null 2>&1; then
  alias vim='nvim'
fi

if command -v batcat >/dev/null 2>&1; then
  alias cat='batcat --paging=never'
  alias bat='batcat'
elif command -v bat >/dev/null 2>&1; then
  alias cat='bat --paging=never'
fi

alias ..='cd ..'
alias ...='cd ../..'
alias g='git'
alias gs='git status -sb'
alias gl='git log --oneline --graph --decorate -20'
alias lg='lazygit'

# Spécifique WSL
alias open='explorer.exe'
alias clip='clip.exe'

# Connexions SSH
if command -v ssh >/dev/null 2>&1; then
  alias wave-bastion-staging='eval "$(ssh-agent -s)";ssh-add  ~/.ssh/id_ed25519_wave;ssh -A  pledez@148.253.120.29'
  alias wave-bastion-rc='eval "$(ssh-agent -s)";ssh-add  ~/.ssh/id_ed25519_wave;ssh -A pledez@171.33.99.58'
  alias wave-bastion-preprod='eval "$(ssh-agent -s)";ssh-add  ~/.ssh/id_ed25519_wave;ssh -A pledez@148.253.103.117'
  alias wave-bastion-prod='eval "$(ssh-agent -s)";ssh-add  ~/.ssh/id_ed25519_wave;ssh -A pledez@109.232.236.12'
  alias lfrn1ubidf05='ssh connect@lfrn1ubidf05'
  alias bastion-prod='eval "$(ssh-agent -s)";ssh-add  ~/.ssh/id_ed25519_wave;ssh -A  outscale@142.44.43.64'
fi
