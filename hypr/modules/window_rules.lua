--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
	match = { class = "^(Spotify)$" },
	workspace = "6 silent",
})

hl.window_rule({
	match = { class = "Minecraft\\* \\d*\\.\\d\\.\\d*" },
	workspace = "special:minecraft silent",
	fullscreen = true,
})

-- Moves PrismLauncher loading screens to a special workspace to hide them
hl.window_rule({
	match = {
		-- Matches all Prism Launcher windows
		class = "org.prismlauncher.PrismLauncher",
		-- Excludes the launcher itself and other useful windows
		title = "negative:^(Prism Launcher|Console).*$",
	},
	workspace = "special:loading silent",
	no_focus = true,
})

-- Fixes cursor being able to move off screen even when in fullscreen games, specifically for when switching to special:minecraft
hl.window_rule({
	match = { content = "game", fullscreen = true },
	confine_pointer = true,
})

-- Hides empty Ubisoft window when that appears when launching Ubisoft games
hl.window_rule({
	name = "hide-ubisoft",
	match = { title = "^$", class = "negative:transmission-gtk" },
	workspace = "special:ubisoft silent",
})

hl.window_rule({
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})

hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

-- Hyprland-run windowrule
hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})
