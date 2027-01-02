if [[ "$OSTYPE" == linux* && -z "$DISPLAY" ]] && \
  [[ "$(tty 2>/dev/null)" == "/dev/tty1" ]] && command -v mango >/dev/null 2>&1; then
   #exec mango
fi
