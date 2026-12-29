
########################################
# Environment
########################################
typeset -U path PATH
path=(
  "$HOME/.dotnet/tools"
  "$HOME/.cargo/bin"
  "$HOME/.local/bin"
  $path
)

if command -v brew &>/dev/null; then
  HOMEBREW_PREFIX=$(brew --prefix 2>/dev/null)
  path=("$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin" $path)

  [[ -d "$HOMEBREW_PREFIX/opt/mysql-client/bin" ]] &&
    path=("$HOMEBREW_PREFIX/opt/mysql-client/bin" $path)
fi

export EDITOR=nvim

########################################
# History
########################################
HISTSIZE=100000
SAVEHIST=100000
HISTFILE="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/history"

mkdir -p "${HISTFILE:h}"

setopt INC_APPEND_HISTORY SHARE_HISTORY
setopt HIST_IGNORE_DUPS HIST_REDUCE_BLANKS

########################################
# Options
########################################
setopt AUTO_CD PROMPT_SUBST

########################################
# Prompt
########################################
autoload -Uz colors
colors

git_branch() {
  git symbolic-ref --quiet --short HEAD 2>/dev/null
}

PROMPT='%F{green}%n%f %F{blue}%~%f %F{red}$(git_branch)%f
%F{yellow}➜%f  '

########################################
# Functions
########################################
function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}

########################################
# Aliases
########################################
alias vim=nvim vi=nvim
alias cls=clear
alias p=pnpm
alias pa='php artisan'
alias dc='docker compose'
# Use Ghostty's SSH setup for terminfo and environment forwarding.
alias ssh='ghostty +ssh --'

if command -v eza &>/dev/null; then
  alias ls='eza --icons'
  alias la='eza --icons -a'
  alias ll='eza --icons -l'
else
  alias la='ls -A'
  alias ll='ls -l'
fi

[[ "$OSTYPE" == linux* ]] && command -v systemctl &>/dev/null &&
  alias sc='sudo systemctl'

########################################
# Completion
########################################
[[ -d "$HOME/.docker/completions" ]] &&
  fpath=("$HOME/.docker/completions" $fpath)

zmodload zsh/complist
autoload -Uz compinit
compinit

zstyle ':completion:*' menu select

########################################
# Plugins
########################################
plugin_dirs=(
  "${ZSH_PLUGIN_DIR:-}"
  "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins"
  "${HOMEBREW_PREFIX:+$HOMEBREW_PREFIX/share}"
  /usr/share/zsh/plugins
  /usr/local/share/zsh/plugins
  /usr/share
)

load_plugin() {
  local dir
  for dir in "${plugin_dirs[@]}"; do
    [[ -f "$dir/$1/$2" ]] && {
      source "$dir/$1/$2"
      return 0
    }
  done
  return 1
}

load_plugin zsh-autosuggestions zsh-autosuggestions.zsh
load_plugin zsh-vi-mode zsh-vi-mode.plugin.zsh

ZVM_VI_INSERT_ESCAPE_BINDKEY=jk
ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BLINKING_BEAM

zvm_after_init() {
  (( $+widgets[fzf-history-widget] )) &&
    zvm_bindkey viins '^R' fzf-history-widget

  (( $+widgets[autosuggest-accept] )) &&
    bindkey '^g' autosuggest-accept
}

# Syntax highlighting must load last
load_plugin zsh-syntax-highlighting zsh-syntax-highlighting.zsh

########################################
# Tools
########################################
command -v fzf &>/dev/null && source <(fzf --zsh)
command -v zoxide &>/dev/null && eval "$(zoxide init --cmd cd zsh)"

