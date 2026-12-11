
#!/bin/sh

# Power menu

options="  Lock
󰤄  Suspend
󰜉  Logout
  Reboot
  Shutdown"

choice=$(printf '%s\n' "$options" | rofi -dmenu -i -p "Power Menu" -l 5)

case "$choice" in
    "  Lock")
        if command -v swaylock >/dev/null 2>&1; then
            swaylock
        elif command -v hyprlock >/dev/null 2>&1; then
            hyprlock
        else
            loginctl lock-session
        fi
        ;;
    "󰤄  Suspend")
        systemctl suspend
        ;;
    "󰜉  Logout")
        mangoctl quit
        ;;
    "  Reboot")
        systemctl reboot
        ;;
    "  Shutdown")
        systemctl poweroff
        ;;
esac

