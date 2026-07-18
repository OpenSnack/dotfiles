hl.workspace_rule({
    workspace = "special:terminal",
    on_created_empty = "ghostty"
})
hl.workspace_rule({
    workspace = "special:explorer",
    on_created_empty = "dolphin"
})
hl.workspace_rule({
    workspace = "special:scratch"
})

hl.window_rule({
    name = "open-terminal",
    match = {
        class = "com.mitchellh.ghostty"
    },
    workspace = "special:terminal"
})

hl.window_rule({
    name = "open-anything-on-explorer",
    match = {
        workspace = "special:explorer"
    },
    float = true
})

hl.window_rule({
    name = "open-explorer",
    match = {
        class = "org.kde.dolphin"
    },
    workspace = "special:explorer",
    float = true,
    size = {900, 500}
})

hl.window_rule({
    name = "open-qemu",
    match = {
        class = "qemu"
    },
    workspace = "special:scratch"
})

hl.window_rule({
    name = "float-zoom-overlays",
    match = {
        class = "zoom"
    },
    float = true,
    border_size = 0
})

hl.window_rule({
    name = "zoom-annotate-size",
    match = {
        class = "zoom",
        title = "annotate_toolbar"
    },
    size = {100, 100}
})

-- hl.window_rule({
--     name = "godot-always-float",
--     match = {
--         initial_title = "Godot",
--     },
--     float = true
-- })

hl.window_rule({
    name = "godot-game-window",
    match = {
        initial_title = "Godot",
        class = "negative:org.godotengine.Editor"
    },
    float = true,
    size = {1200, 800}
})

-- https://gitlab.freedesktop.org/wayland/wayland-protocols/-/merge_requests/420
hl.window_rule({
    name = "dialogs-busted-maximize-hack",
    match = {
        class = "xdg-desktop-portal-gtk"
    },
    max_size = {800, 800}
})

-- fix cider not moving to next song when not on the active workspace
hl.window_rule({
    name = "fix-cider-idle",
    match = {
        class = "^(cider)$"
    },

    -- idle_inhibit = "always",
    render_unfocused = true
})
