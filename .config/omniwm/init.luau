-- Firefox
omniwm.keymap.set(
    "Control+Option+Shift+Command+P",
    omniwm.act.launch({
        "/usr/bin/open",
        "-a",
        "Firefox"
    }),
    { label = "Launch Firefox" }
)

-- Kitty
omniwm.keymap.set(
    "Control+Option+Shift+Command+Return",
    omniwm.act.launch({
        "/usr/bin/open",
        "-a",
        "ghostty"
    }),
    { label = "Launch Kitty" }
)
