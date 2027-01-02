---@module 'oxwc'
-- oxwc configuration
-- Saving this file reloads it. A Lua error keeps the previous config running
-- and shows a notification. The Lua language server reads lib/oxwc.lua next
-- to this file for autocomplete and type checking.
local handle = io.popen("uname -r")
local release = handle:read("*l")
handle:close()

local is_aurora = release:find("aurora") ~= nil
-- "Mod4" is Super, "Mod1" is Alt. "Shift" and "Control" combine with either.
local modkey = "Mod4"
local terminal = "monstar"

local colors = {
	fg = "#c5c9c5",
	bg = "#181616",
	blue = "#8ba4b0",
	lavender = "#a292a3",
	grey = "#625e5a",
	dark = "#393836",
	cyan = "#8ea4a2",
	green = "#87a987",
	red = "#c4746e",
	purple = "#8992a7",
}

local tags = { "1", "2", "3", "4", "5" }
local temp_command = is_aurora and "cat /sys/class/thermal/thermal_zone0/temp | awk '{printf \"%.1f°C\", $1/1000}'"
	or "sensors | awk '/Tctl:/ {print $2}'"

-- Basics
oxwc.set_terminal(terminal)
oxwc.set_modkey(modkey)
oxwc.set_tags(tags)
oxwc.set_tag_back_and_forth(true)
-- The pointer jumps to the window that gets keyboard focus, and follows a window sent to another monitor
oxwc.set_warp_cursor(true)
oxwc.set_warp_cursor_on_send(true)
-- Moving the pointer into a window focuses it
oxwc.set_focus_follows_mouse(true)
-- X11 apps and games draw in real pixels on a scaled monitor instead of being stretched
-- oxwc.set_xwayland_unscaled(true)
oxwc.set_repeat_rate(35, 200)
-- oxwc.set_cursor_theme("Adwaita", 24)
oxwc.autostart({ "oxwc-bar", "dunst" })
oxwc.set_startup("swaybg -i ~/Pictures/wallpaper.jpg")

-- Layouts: "scrolling" (niri style strip) and "tiling" (dwm master/stack)
oxwc.set_layout("tiling")
oxwc.set_layout_symbol("scrolling", "[S]")
oxwc.set_layout_symbol("tiling", "[T]")
oxwc.layout.set_master_factor(0.55)
oxwc.layout.set_num_master(1)
oxwc.set_floating_position("center")

-- Appearance
oxwc.border.set_width(2)
oxwc.border.set_focused_color(colors.green)
oxwc.border.set_unfocused_color(colors.grey)
oxwc.gaps.set_inner(10)
oxwc.gaps.set_outer(10)
oxwc.gaps.set_smart(false)

-- Input
oxwc.input.keyboard({ layout = "us", variant = "", options = "" })
oxwc.input.touchpad({ tap = true, natural_scroll = false, accel_profile = "flat" })
-- oxwc.input.mouse({ scroll_factor = 1.5 })

-- Window rules: match on app_id (class works too) or title
oxwc.rule.add({ app_id = "org.pulseaudio.pavucontrol", floating = true })
oxwc.rule.add({ app_id = "viber", floating = true })
oxwc.rule.add({ app_id = "thunar", floating = true, width = 0.5 })
oxwc.rule.add({ app_id = "scratchpad", floating = true })
oxwc.rule.add({ app_id = "mpv", floating = true })
oxwc.rule.add({ app_id = "xdg-desktop-portal-gtk", floating = true })
oxwc.rule.add({ title = "Picture-in-Picture", floating = true })

-- Bar
oxwc.bar.set_font("MapleMono NF:style=Bold:size=10")
oxwc.bar.set_position("top")
oxwc.bar.set_height(30)
oxwc.bar.set_scheme_normal(colors.fg, colors.bg, colors.bg)
oxwc.bar.set_scheme_occupied(colors.fg, colors.dark, colors.dark)
oxwc.bar.set_scheme_selected(colors.bg, colors.blue, colors.blue)
oxwc.bar.set_scheme_urgent(colors.bg, colors.red, colors.red)

local bar_blocks = {
	oxwc.bar.block.shell({
		command = "ip -4 route get 1.1.1.1 | awk '{print $7}'",
		format = "IP {}",
		color = colors.green,
		underline = true,
		interval = 9999,
		click = "monstar --app-id scratchpad -e nmtui",
	}),
	oxwc.bar.block.shell({
		command = 'wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk \'{ if ($3 == "[MUTED]") print "Muted"; else printf "%d%%\\n", $2 * 100 }\'',
		format = "VOL {}",
		color = colors.lavender,
		underline = true,
		click = "pavucontrol",
		interval = 1,
	}),
	oxwc.bar.block.shell({
		command = temp_command,
		format = "TEMP {}",
		underline = true,
		color = colors.purple,
	}),
	oxwc.bar.block.ram({
		format = "RAM {used}/{total}",
		interval = 5,
		color = colors.blue,
		underline = true,
		click = "monstar --app-id scratchpad --window-size-chars 100x35 -e btop",
	}),
	oxwc.bar.block.datetime({ date_format = "%a %b %d %H:%M", interval = 60, color = colors.cyan, underline = true }),
	oxwc.bar.block.static({
		text = "",
		color = colors.red,
		click = os.getenv("HOME") .. "/.scripts/powermenu.sh",
	}),
}

-- Add the battery block only on Aurora, before the datetime and power blocks.
if is_aurora then
	table.insert(
		bar_blocks,
		#bar_blocks - 1,
		oxwc.bar.block.battery({
			format = "Bat: {}%",
			charging = "+ Bat: {}%",
			discharging = "- Bat: {}%",
			full = "✓ Bat: {}%",
			interval = 30,
			color = colors.green,
			underline = true,
			battery_name = "macsmc-battery",
			click = "monstar --app-id scratchpad -e batctl",
		})
	)
end

oxwc.bar.set_blocks(bar_blocks)

-- Keybindings: oxwc.key.bind(modifiers, key, action [, description])
-- Actions come from the oxwc.* tables or are plain Lua functions.
local key = oxwc.key

key.bind({ modkey, "Shift" }, "Return", oxwc.spawn_terminal(), "Open terminal")
key.bind({ modkey }, "Space", oxwc.spawn("rofi -show drun"), "Launcher")
key.bind({ modkey }, "Q", oxwc.client.kill(), "Close window")
key.bind({ modkey, "Shift" }, "Q", oxwc.quit(), "Quit oxwc")
key.bind({ modkey }, "R", oxwc.reload(), "Reload config")
key.bind({ modkey, "Shift" }, "Slash", oxwc.show_keybinds(), "Show keybinds")

key.bind({ modkey }, "H", oxwc.client.focus_stack(-1), "Focus previous")
key.bind({ modkey }, "L", oxwc.client.focus_stack(1), "Focus next")
key.bind({ modkey, "Shift" }, "H", oxwc.client.move_stack(-1), "Move window back")
key.bind({ modkey, "Shift" }, "L", oxwc.client.move_stack(1), "Move window forward")

key.bind({ modkey, "Shift" }, "Space", oxwc.client.toggle_floating(), "Toggle floating")
key.bind({ modkey, "Shift" }, "F", oxwc.client.toggle_fullscreen(), "Toggle fullscreen")
key.bind({ modkey }, "F", oxwc.layout.maximize(), "Maximize column")
key.bind({ modkey }, "Minus", oxwc.layout.cycle_width(-1), "Narrower column")
key.bind({ modkey }, "Equal", oxwc.layout.cycle_width(1), "Wider column")

key.bind({ modkey }, "S", oxwc.layout.set("scrolling"), "Scrolling layout")
key.bind({ modkey }, "T", oxwc.layout.set("tiling"), "Tiling layout")
key.bind({ modkey }, "N", oxwc.layout.cycle(), "Next layout")
key.bind({ modkey }, "BracketLeft", oxwc.set_master_factor(-5), "Shrink master")
key.bind({ modkey }, "BracketRight", oxwc.set_master_factor(5), "Grow master")
key.bind({ modkey }, "I", oxwc.inc_num_master(1), "More masters")
key.bind({ modkey }, "O", oxwc.inc_num_master(-1), "Fewer masters")
key.bind({ modkey }, "A", oxwc.toggle_gaps(), "Toggle gaps")
key.bind({ modkey }, "B", oxwc.toggle_bar(), "Toggle bar")

key.bind({ modkey }, "Comma", oxwc.monitor.focus(-1), "Focus previous monitor")
key.bind({ modkey }, "Period", oxwc.monitor.focus(1), "Focus next monitor")
key.bind({ modkey, "Shift" }, "Comma", oxwc.monitor.tag(-1), "Send to previous monitor")
key.bind({ modkey, "Shift" }, "Period", oxwc.monitor.tag(1), "Send to next monitor")

key.bind({ modkey }, "Tab", oxwc.tag.view_next_nonempty(), "Next occupied tag")
key.bind({ modkey, "Shift" }, "Tab", oxwc.tag.view_prev_nonempty(), "Previous occupied tag")

-- Tags are 0-indexed in the API, so tag "1" is index 0
for i = 1, #tags do
	local k = tostring(i % 10)
	key.bind({ modkey }, k, oxwc.tag.view(i - 1))
	key.bind({ modkey, "Shift" }, k, oxwc.tag.move_to(i - 1))
	key.bind({ modkey, "Control" }, k, oxwc.tag.toggle_view(i - 1))
	key.bind({ modkey, "Control", "Shift" }, k, oxwc.tag.toggle(i - 1))
end

key.bind({ modkey, "Shift" }, "P", oxwc.spawn("firefox"), "Launch firefox")

-- Chords: press the first key with its modifiers, then the rest within two seconds
key.chord({ modkey }, "X", "T", oxwc.spawn_terminal(), "Launch terminal")

-- Any Lua function works as an action
key.bind({ modkey, "Shift" }, "S", oxwc.spawn("~/.scripts/screenshot.sh"), "Screenshot")
key.bind({ modkey, "Shift" }, "R", oxwc.spawn("~/.scripts/remmina.sh"), "Remmina")
key.bind({ modkey, "Shift" }, "X", oxwc.spawn("~/.scripts/powermenu.sh"), "Powermenu")
key.bind({ modkey, "Shift" }, "N", oxwc.spawn("pavucontrol"), "Volume Control")
key.bind({ modkey, "Shift" }, "V", oxwc.spawn("viber"), "Viber")
key.bind({ modkey }, "E", oxwc.spawn("thunar"), "File Manager")
key.bind({ modkey }, "Grave", oxwc.spawn("monstar --app-id scratchpad"), "Scratchpad")

-- Audio controls (PipeWire)
key.bind({}, "XF86AudioRaiseVolume", oxwc.spawn("wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+"), "Volume up")
key.bind({}, "XF86AudioLowerVolume", oxwc.spawn("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), "Volume down")
key.bind({}, "XF86AudioMute", oxwc.spawn("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), "Toggle mute")

-- Brightness controls
key.bind({}, "XF86MonBrightnessUp", oxwc.spawn("brightnessctl set 5%+"), "Brightness up")
key.bind({}, "XF86MonBrightnessDown", oxwc.spawn("brightnessctl --min-value=5% set 5%-"), "Brightness down")

-- Outputs (optional)
-- oxwc.output.set("DP-1", { mode = "2560x1440@144", position = { x = 0, y = 0 }, scale = 1 })
-- oxwc.output.set("eDP-1", { position = { x = 2560, y = 0 }, transform = "90", off = false })
if is_aurora then
	oxwc.output.set("eDP-1", { scale = 1.8 })
end
