#!/usr/bin/env zsh
# zshrc configuration
# @tw

# starship
eval "$(starship init zsh)"

# Environment
export TERM=xterm-256color
export npm=bun

# Path
typeset -U path

path=("/opt/homebrew/opt/python@3.11/libexec/bin" $path)
path=("/Users/tw/.opencode/bin" $path)

export BUN_INSTALL="$HOME/.bun"
path=("$BUN_INSTALL/bin" $path)

### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
path=("/Users/tw/.rd/bin" $path)
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)

export PATH

if [[ ":$FPATH:" != *":/Users/tw/.zsh/completions:"* ]]; then
  export FPATH="/Users/tw/.zsh/completions:$FPATH"
fi

# Tools
eval "$(zoxide init zsh)"
eval "$(/Users/tw/.local/bin/mise activate zsh)"

[[ -s "/Users/tw/.bun/_bun" ]] && source "/Users/tw/.bun/_bun"
[[ -f "/Users/tw/.deno/env" ]] && source "/Users/tw/.deno/env"

# Zsh plugins
DOTFILES="$HOME/Personal/dotfiles/zshrc"

source "$DOTFILES/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$DOTFILES/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

fpath=("$DOTFILES/plugins/zsh-completions/src" $fpath)
autoload -Uz compinit && compinit

# Plugin integrations
source "$DOTFILES/git/git.plugin.zsh"
source "$DOTFILES/kubectl/kubectl.plugin.zsh"

# Kubernetes
export CONTROL_PLANE_IP="10.33.0.2"
export WORKER_IP=("10.33.0.3" "10.33.0.4" "10.33.0.5")
export CLUSTER_NAME="mars-kube"
export TALOSCONFIG="$HOME/.talos/config"
export SOPS_AGE_KEY_FILE="$HOME/talos/.sops/age/keys.txt"

# External configurations
[[ -f "$HOME/Personal/dotfiles/zshrc/.zsh_aliases" ]] && \
  source "$HOME/Personal/dotfiles/zshrc/.zsh_aliases"

if command -v sops &> /dev/null && [[ -f "$HOME/Personal/dotfiles/zshrc/.zsh_secrets" ]]; then
  source <(sops -d "$HOME/Personal/dotfiles/zshrc/.zsh_secrets" 2>/dev/null)
fi
