#!/bin/sh
set -eu

profile_dir=${XDG_DATA_HOME:-"$HOME/.local/share"}/remmina

notify_error() {
    if command -v notify-send >/dev/null 2>&1; then
        notify-send "Remmina" "$1" || :
    else
        printf 'Remmina: %s\n' "$1" >&2
    fi
}

if ! command -v rofi >/dev/null 2>&1; then
    notify_error "rofi is not installed"
    exit 1
fi

profiles=$(
    for file in "$profile_dir"/*.remmina; do
        [ -f "$file" ] || continue
        name=$(awk -F= '$1 == "name" { sub(/^[^=]*=/, ""); print; exit }' "$file")
        [ -n "$name" ] || continue
        printf '%s\t%s\n' "$name" "$file"
    done | LC_ALL=C sort -f
)

if [ -z "$profiles" ]; then
    notify_error "No saved connections found"
    exit 0
fi

entries=$(printf '%s\n' "$profiles" | awk -F '\t' '
    {
        names[NR] = $1
        paths[NR] = $2
        totals[$1]++
    }
    END {
        for (i = 1; i <= NR; i++) {
            label = names[i]
            if (totals[label] > 1) {
                count = split(paths[i], parts, "/")
                label = label " — " parts[count]
            }
            printf "%s\t%s\n", label, paths[i]
        }
    }
')

menu=$(printf '%s\n' "$entries" | cut -f 1)
if ! choice=$(printf '%s\n' "$menu" | rofi -dmenu -i -p 'Remmina'); then
    exit 0
fi

tab=$(printf '\t')
file=
while IFS="$tab" read -r label candidate; do
    if [ "$label" = "$choice" ]; then
        file=$candidate
        break
    fi
done <<EOF
$entries
EOF

if [ -z "$file" ] || [ ! -f "$file" ]; then
    notify_error "Selected connection could not be found"
    exit 1
fi

if ! command -v remmina >/dev/null 2>&1; then
    notify_error "remmina is not installed"
    exit 1
fi

if ! remmina -c "$file"; then
    notify_error "Could not connect: $choice"
    exit 1
fi

