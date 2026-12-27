hs.window.animationDuration = 0

-- modifiers
local hyper = { "cmd", "alt", "ctrl", "shift" }
local altShift = { "alt", "shift" }

-- apps
local apps = {
	terminal = "kitty",
	explorer = "Finder",
}

-- app launchers
hs.hotkey.bind(hyper, "t", function()
	hs.application.launchOrFocus(apps.terminal)
end)

hs.hotkey.bind(hyper, "e", function()
	hs.application.launchOrFocus(apps.explorer)
end)

hs.hotkey.bind(hyper, "p", function()
	hs.execute("export MOZ_DISABLE_SAFE_MODE_KEY=1 && open -a Firefox")
end)

-- reload config
hs.hotkey.bind(hyper, "r", function()
	hs.reload()
end)

hs.hotkey.bind(hyper, "c", function()
	local w = hs.window.focusedWindow()
	if w then
		w:close()
	end
end)
hs.alert.show("Config loaded")
