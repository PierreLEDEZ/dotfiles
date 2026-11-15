alias reload='exec zsh'

# OSC 7 : informe WezTerm du dossier courant
_wezterm_osc7() { printf '\e]7;file://%s%s\e\\' "$HOST" "${PWD// /%20}"; }
autoload -Uz add-zsh-hook
add-zsh-hook chpwd _wezterm_osc7
_wezterm_osc7

# Zellij en prévenant WezTerm (masquage auto de sa barre)
zj() {
  printf '\033]1337;SetUserVar=IN_ZELLIJ=%s\007' "$(printf 1 | base64)"
  zellij "$@"
  printf '\033]1337;SetUserVar=IN_ZELLIJ=%s\007' "$(printf 0 | base64)"
}

# Yazi : reste dans le dossier où on l'a quitté
y() {
  local tmp="$(mktemp -t yazi-cwd.XXXXXX)" cwd
  yazi "$@" --cwd-file="$tmp"
  IFS= read -r -d '' cwd < "$tmp"
  [[ -n $cwd && $cwd != $PWD ]] && builtin cd -- "$cwd"
  rm -f -- "$tmp"
}
