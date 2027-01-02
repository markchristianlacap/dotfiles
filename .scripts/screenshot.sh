
#!/usr/bin/env bash

SCREENSHOT_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$SCREENSHOT_DIR"

TIMESTAMP=$(date +'%Y-%m-%d_%H-%M-%S')
FILE="$SCREENSHOT_DIR/$TIMESTAMP.png"

capture() {
    local mode="$1"
    local geometry=""

    if [[ "$mode" == "region" ]]; then
        geometry=$(slurp) || return 0
        [[ -n "$geometry" ]] || return 0
    fi

    if [[ -n "$geometry" ]]; then
        grim -g "$geometry" "$FILE" || return 1
    else
        grim "$FILE" || return 1
    fi

    if ! file "$FILE" | grep -q 'PNG image data'; then
        rm -f "$FILE"
        notify-send "Screenshot Error" "Invalid image generated"
        return 1
    fi

    return 0
}

save_image() {
    local mode="$1"

    if capture "$mode"; then
        notify-send "Screenshot Saved" "$FILE"
    fi
}

copy_image() {
    local mode="$1"
    local geometry=""

    if [[ "$mode" == "region" ]]; then
        geometry=$(slurp) || return 0
        [[ -n "$geometry" ]] || return 0
        grim -g "$geometry" - | wl-copy --type image/png
    else
        grim - | wl-copy --type image/png
    fi

    notify-send "Screenshot" "Copied to clipboard"
}

OPTIONS="󰍹  Full Screen - Save
󰩬  Select Region - Save
󰆏  Full Screen - Clipboard
󰩭  Select Region - Clipboard"

CHOICE=$(printf '%s\n' "$OPTIONS" | rofi -dmenu -i -p "Screenshot")

case "$CHOICE" in
    *"Full Screen - Save") save_image full ;;
    *"Select Region - Save") save_image region ;;
    *"Full Screen - Clipboard") copy_image full ;;
    *"Select Region - Clipboard") copy_image region ;;
esac

