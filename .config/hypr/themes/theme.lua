local GTK_THEME = "Kanagawa-Purple-Dark"
local ICON_THEME = "Kanagawa-Purple-Dark"
local COLOR_SCHEME = "prefer-dark"

hl.exec_cmd("gsettings set org.gnome.desktop.interface gtk-theme '" .. GTK_THEME .. "'")
hl.exec_cmd("gsettings set org.gnome.desktop.interface icon-theme '" .. ICON_THEME .. "'")
hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme '" .. COLOR_SCHEME .. "'")

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 8,
        border_size = 2,
        col = {
            active_border = {
                colors = {"rgba(957FB899)", "rgba(C8C09399)"},
                angle = 45
            },
            inactive_border = {
                colors = {"rgba(223249CC)", "rgba(363646CC)"},
                angle = 45
            }
        }
    },

    group = {
        col = {
            border_active = {
                colors = {"rgba(957FB8FF)", "rgba(C8C093FF)"},
                angle = 45
            },
            border_inactive = {
                colors = {"rgba(223249CC)", "rgba(363646CC)"},
                angle = 45
            },
            border_locked_active = {
                colors = {"rgba(957FB8FF)", "rgba(C8C093FF)"},
                angle = 45
            },
            border_locked_inactive = {
                colors = {"rgba(223249CC)", "rgba(363646CC)"},
                angle = 45
            }
        }
    },

    decoration = {
        rounding = 6,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        dim_special = 0.2,

        shadow = {
            enabled = false
        },
        blur = {
            enabled = false
        }
    }
})
