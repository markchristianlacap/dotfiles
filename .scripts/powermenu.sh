#!/bin/sh
set -eu

notify_error() {
    if command -v notify-send >/dev/null 2>&1; then
        notify-send "Power menu" "$1" || :
    else
        printf 'Power menu: %s\n' "$1" >&2
    fi
}

run_action() {
    action=$1
    shift

    if ! command -v "$action" >/dev/null 2>&1; then
        notify_error "$action is not installed"
        return 1
    fi

    if ! "$action" "$@"; then
        notify_error "Could not run $action"
        return 1
    fi
}

lock_screen() {
    for locker in swaylock hyprlock; do
        if command -v "$locker" >/dev/null 2>&1; then
            run_action "$locker"
            return
        fi
    done

    run_action loginctl lock-session
}

if ! command -v rofi >/dev/null 2>&1; then
    notify_error "rofi is not installed"
    exit 1
fi

if ! choice=$(printf '%s\n' \
    '  Lock screen' \
    '󰤄  Suspend' \
    '󰜉  Log out' \
    '  Reboot' \
    '  Shut down' |
    rofi -dmenu -i -p 'Power' -l 5); then
    exit 0
fi

case "$choice" in
    '  Lock screen') lock_screen ;;
    '󰤄  Suspend') run_action systemctl suspend ;;
    '󰜉  Log out') run_action loginctl terminate-session $XDG_SESSION_ID ;;
    '  Reboot') run_action systemctl reboot ;;
    '  Shut down') run_action systemctl poweroff ;;
esac

