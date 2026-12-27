if [[ "$OSTYPE" == linux* && -z "$DISPLAY" ]] && \
  [[ "$(tty 2>/dev/null)" == "/dev/tty1" ]] && command -v mango >/dev/null 2>&1; then
   exec mango
fi

if [[ "$OSTYPE" == darwin* && -r "$HOME/.orbstack/shell/init.zsh" ]]; then
  # Added by OrbStack: command-line tools and integration.
  source "$HOME/.orbstack/shell/init.zsh" 2>/dev/null || :
fi
