hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- make dolphin "open with" work with hyprland + arch 
hl.env("XDG_MENU_PREFIX", "arch-")
hl.exec_cmd("kbuildsyscoca6")

require("keybinds")
require("workspaces")
require("themes/theme")
require("monitors")

-- fallback, see monitors.lua + hyprdymanicmonitors
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto"
})

hl.on("hyprland.start", function ()
    hl.exec_cmd("sleep 2 && hyprdynamicmonitors prepare && hyprdynamicmonitors run --enable-lid-events")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("dunst")
    hl.exec_cmd("hypridle")
    -- hl.exec_cmd("~/.config/opensnack/hyprlisten.sh")
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprsunset")
    hl.exec_cmd("poweralertd")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user start hyprpolkitagent")
end)

hl.on("window.active", function (w)
    hl.exec_cmd("pkill --signal SIGRTMIN+25 waybar")
end)

hl.config({
    -- debug = {
    --     disable_logs = false
    -- },

    general = {
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle"
    },

    binds = {
        hide_special_on_workspace_change = true
    },

    animations = {
        enabled = false
    },

    dwindle = {
        preserve_split = true
    },

    master = {
        new_status = "master"
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
        focus_on_activate = true
    },

    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "ctrl:nocaps, compose:ralt",
        kb_rules = "",

        follow_mouse = 2,
        float_switch_override_focus = 0,

        sensitivity = 0,
        special_fallthrough = true,

        touchpad = {
            natural_scroll = true, -- reverse scroll
            tap_and_drag = false, -- disable double-tap to drag
            drag_lock = 2, -- allow lift while dragging
            clickfinger_behavior = true, -- 2-finger right-click
            disable_while_typing = true -- true good for coding, false good for gaming
        }
    },
    
    cursor = {
        no_warps = true
    }
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.window_rule({
    name = "suppress-maximize-events",
    match = {
        class = ".*"
    },
    suppress_event = "maximize"
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false
    },
    no_focus = true
})

hl.window_rule({
    name = "move-hyprland-run",
    match = {
        class = "hyprland-run"
    },
    move = "20 monitor_h-120",
    float = true
})

