_path_prepend() {
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$1:$PATH" ;;
  esac
}
_path_append() {
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$PATH:$1" ;;
  esac
}
_path_prepend "$HOME/go/bin"
_path_prepend "$HOME/.local/bin"
_path_prepend "$HOME/.cargo/bin"
# En fin de PATH, comme avant : ~/.local/bin/go (1.26) doit rester
# prioritaire sur /usr/local/go/bin/go (1.25).
_path_append "/opt/idea-IU-251.25410.129/bin"
_path_append "/opt/pycharm-community-2024.1.4/bin"
_path_append "/usr/local/go/bin"
export PATH
unset -f _path_prepend _path_append

export EDITOR="${EDITOR:-nvim}"
export BAT_THEME="gruvbox-dark"

export FZF_DEFAULT_OPTS="--color=bg+:#3c3836,bg:#1d2021,spinner:#fb4934,hl:#83a598 \
--color=fg:#ebdbb2,header:#83a598,info:#fabd2f,pointer:#fe8019 \
--color=marker:#fe8019,fg+:#ebdbb2,prompt:#fabd2f,hl+:#83a598 \
--color=border:#504945 --border=rounded --layout=reverse --height=40%"

if command -v vivid >/dev/null 2>&1; then
  export LS_COLORS="$(vivid generate gruvbox-dark-hard)"
fi

# Node : utiliser le magasin de certificats du système
export NODE_OPTIONS=--use-openssl-ca

# Certificats Zscaler (désactivés, repris tels quels de ~/.bashrc)
#export SSL_CERT_FILE=/usr/local/share/ca-certificates/siradel/pem/zscaler-certificate-chain.pem
#export REQUESTS_CA_BUNDLE=/usr/local/share/ca-certificates/siradel/pem/zscaler-certificate-chain.pem
