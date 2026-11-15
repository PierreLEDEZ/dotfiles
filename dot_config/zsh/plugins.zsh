# Chargeur minimal : clone le plugin s'il manque, puis le source
ZPLUGDIR="${XDG_DATA_HOME:-$HOME/.local/share}/zsh-plugins"
_plug() {
  local repo=$1 name=${1:t}
  local dir="$ZPLUGDIR/$name"
  local file="$dir/${2:-$name.plugin.zsh}"
  [[ $2 == - ]] && file="$dir/.git"
  if [[ ! -e $file ]]; then
    rm -rf "$dir"
    print -P "%F{yellow}→ installation de $repo…%f"
    git -c core.autocrlf=false clone --quiet --depth 1 \
      "https://github.com/$repo.git" "$dir" || {
      print -P "%F{red}✗ échec du clonage de $repo%f"; return 1; }
  fi
  [[ $2 == - ]] && return 0
  source "$file"
}

zplug-update() {
  local d
  for d in "$ZPLUGDIR"/*(/); do
    print -P "%F{blue}↻ ${d:t}%f"
    git -C "$d" -c core.autocrlf=false pull --quiet --ff-only
  done
  exec zsh
}

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#665c54"
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

_plug zsh-users/zsh-completions - && fpath=("$ZPLUGDIR/zsh-completions/src" $fpath)
autoload -Uz compinit && compinit
command -v fzf >/dev/null && _plug Aloxaf/fzf-tab
_plug zsh-users/zsh-autosuggestions
_plug zsh-users/zsh-syntax-highlighting
_plug zsh-users/zsh-history-substring-search

typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#b8bb26'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#b8bb26'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#b8bb26'
ZSH_HIGHLIGHT_STYLES[function]='fg=#b8bb26'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#fb4934,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=#83a598,underline'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#fabd2f'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#fabd2f'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#928374'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#fe8019'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#fe8019'
