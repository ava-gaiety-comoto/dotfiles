export COMOTO_PROJECT_ROOT=/workspaces
export ZSH="$HOME/.oh-my-zsh"
export EDITOR='nvim'

echo ---: Sourcing bash_functions.sh and setup.sh :--
source /workspaces/monorepo/zlaverse/support/bash_functions.sh
source /workspaces/dev-hub/setup.sh # Normally this isn't needed, but it's safer now that gcloud auth is annoying

# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="bira"
# ZSH_THEME="devcontainers"

zstyle ':omz:update' mode disabled  # disable automatic updates

plugins=(
  git
  mise
  fancy-ctrl-z
  zoxide
)

source $ZSH/oh-my-zsh.sh

path+=('~/.local/share/mise/shims')

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
eval "$(zoxide init zsh)"
