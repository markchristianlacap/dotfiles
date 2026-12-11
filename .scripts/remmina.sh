
#!/bin/sh

DIR="$HOME/.local/share/remmina"

choice=$(
    grep -h '^name=' "$DIR"/*.remmina 2>/dev/null |
        cut -d= -f2- |
        sort |
        rofi -dmenu -i -p "Remmina" -l 10
)

[ -z "$choice" ] && {
    notify-send "remmina_menu" "No connection selected"
    exit 0
}

file=$(grep -lFx "name=$choice" "$DIR"/*.remmina 2>/dev/null | head -n 1)

if [ -z "$file" ]; then
    notify-send "remmina_menu" "Connection not found"
elif ! remmina -c "$file"; then
    notify-send "remmina_menu" "Could not connect: $choice"
fi

