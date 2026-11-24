#!/bin/sh

DIR="$HOME/.local/share/remmina"

choice=$(grep -h '^name=' "$DIR"/*.remmina 2>/dev/null |
    cut -d= -f2- |
    sort |
    dmenu -i -p "Select Remmina Connection:" -l 10)

[ -z "$choice" ] && notify-send "remmina_menu" "no connection selected" && exit 0

file=$(grep -l "^name=$choice$" "$DIR"/*.remmina | head -n 1)

[ -z "$file" ] && notify-send "remmina_menu" "connection not found" ||
    remmina -c "$file" || notify-send "remmina_menu" "could not connect: $choice"
