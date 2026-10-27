---------------------------------
---- HYPRSPLIT CONFIGURATION ----
---------------------------------

local hs = require("hyprsplit")

hs.config({ num_workspaces = 5, persistent_workspaces = true })

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "kitty"
local fileManager = "nautilus"
local menu = "rofi -show drun"
local browser = "firefox"

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets Windows key as main modifier

hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(
	mainMod .. " + SHIFT + Q",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("claude-desktop"))
hl.bind(mainMod .. " + M", hl.dsp.workspace.toggle_special("minecraft"))
hl.bind(mainMod .. " + CONTROL + S", hl.dsp.exec_cmd("steam"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("anki"))

-- Screenshots
hl.bind("F1", hl.dsp.exec_cmd("grimblast save area"))
hl.bind("SHIFT + F1", hl.dsp.exec_cmd("grimblast copy area"))

-- VPN
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("vpntoggle.sh"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- Moves windows left/right when in scrolling layout
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.layout("swapcol r"))

hl.bind("SUPER + Tab", hl.dsp.focus({ workspace = "previous" }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Move/resize windows
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))

-- Brightness control
hl.bind(mainMod .. " + SHIFT + CONTROL + up", hl.dsp.exec_cmd("brightup.sh"))
hl.bind(mainMod .. " + SHIFT + CONTROL + down", hl.dsp.exec_cmd("brightdown.sh"))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.exec_cmd("brightchange.sh - 25"))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.exec_cmd("brightchange.sh + 25"))

-- Fullscreen
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))

-- Hyprsplit
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind("SUPER + " .. key, hs.dsp.focus({ workspace = i }))
	hl.bind("SUPER + SHIFT + " .. key, hs.dsp.window.move({ workspace = i, follow = false }))
end

hl.bind(mainMod .. " + SHIFT + G", hs.dsp.grab_rogue_windows())

-- Allows volume control even when holding shift or control
for _, mod in ipairs({ "SHIFT", "CONTROL", "SHIFT + CONTROL", "" }) do
	hl.bind(mod .. " + XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%+"))
end
for _, mod in ipairs({ "SHIFT", "CONTROL", "SHIFT + CONTROL", "" }) do
	hl.bind(mod .. " + XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 2%-"))
end
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("SUPER + XF86AudioRaiseVolume", hl.dsp.exec_cmd("playerctl -p spotify volume 0.02+ && pkill -RTMIN+8 waybar"))
hl.bind("SUPER + XF86AudioLowerVolume", hl.dsp.exec_cmd("playerctl -p spotify volume 0.02- && pkill -RTMIN+8 waybar"))
