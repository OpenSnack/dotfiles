package.path = package.path .. ";" .. os.getenv('XDG_CONFIG_HOME') .. "/opensnack/?.lua"

require "setup_env"

Hyprnav = require("hyprnav")
Toggles = require("toggles")

local terminal = "ghostty"
local fileManager = "dolphin"
local editor = "code"
local menu = "rofi -show run -terminal " .. terminal
local power = 'rofi -show p -modi p:"rofi-power-menu --choices=shutdown/reboot/suspend/logout/lockscreen"'

hl.bind("SUPER + T", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + Q", hl.dsp.window.close("activewindow"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind("SUPER + A", hl.dsp.exec_cmd(menu))
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd(power))

hl.bind("SUPER + P", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only"))

-- Move focus with SUPER + arrow keys
hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with SUPER + [0-9]
hl.bind("SUPER + 1", hl.dsp.focus({ workspace = "1" }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = "2" }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = "3" }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = "4" }))
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = "5" }))
hl.bind("SUPER + 6", hl.dsp.focus({ workspace = "6" }))
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = "7" }))
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = "8" }))
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = "9" }))
hl.bind("SUPER + 0", hl.dsp.focus({ workspace = "10" }))

-- Move active window to a workspace with SUPER + SHIFT + [0-9]
hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = "1" }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = "2" }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = "3" }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = "4" }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = "5" }))
hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = "6" }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = "7" }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = "8" }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = "9" }))
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = "10" }))

-- Goto workspace with same client as active window
hl.bind("SUPER + grave", Hyprnav.goto_next_workspace_with_current_client)
hl.bind("SUPER + SHIFT + grave", Hyprnav.goto_previous_workspace_with_current_client)

-- special workspaces
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("terminal"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:terminal" }))
hl.bind("SUPER + D", hl.dsp.workspace.toggle_special("explorer"))
hl.bind("SUPER + SHIFT + D", hl.dsp.window.move({ workspace = "special:explorer" }))
hl.bind("SUPER + F", hl.dsp.workspace.toggle_special("scratch"))
hl.bind("SUPER + SHIFT + F", hl.dsp.window.move({ workspace = "special:scratch" }))

-- Scroll through existing workspaces with SUPER + scroll
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move windows with SUPER + LMB and dragging
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + SHIFT + mouse:272", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true, locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { repeating = true, locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true, locked = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- swap floating windows
hl.bind("ALT + Tab", hl.dsp.window.alter_zorder({ mode = "top" }))

-- open rofi
hl.bind("ALT + space", hl.dsp.exec_cmd(menu))
hl.bind("SUPER + C", hl.dsp.exec_cmd("rofi -show calc -modi calc -no-show-match -no-sort"))

-- restart waybar
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("killall waybar; waybar"))

-- lock the screen
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))

-- toggle a window floating or not
hl.bind("SUPER + W", Toggles.toggle_floating)

-- toggle input:touchpad:disable_while_typing (eg. for gaming)
hl.bind("SUPER + SHIFT + code:61", Toggles.toggle_disable_while_typing)

-- toggle between display scaling values: value in monitors.lua, or 1
hl.bind("SUPER + SHIFT + period", Toggles.toggle_laptop_display_scaling)
