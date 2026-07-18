Snack = require "utils"

Toggles = {}

function Toggles.toggle_floating()
    local is_floating = hl.get_active_window().floating
    hl.dispatch(hl.dsp.window.float())
    if not is_floating then
        hl.dispatch(hl.dsp.window.resize({ x = 1000, y = 800 }))
        hl.dispatch(hl.dsp.window.center())
    end
end

function Toggles.toggle_disable_while_typing()
    local is_disabled = hl.get_config("input.touchpad.disable_while_typing")
    hl.config({
        input = {
            touchpad = {
                disable_while_typing = not (is_disabled or false)
            }
        }
    })
end

function Toggles.toggle_laptop_display_scaling()
    local monitor_desc = "desc:BOE NE135A1M-NY1"
    local monitor = hl.get_monitor(monitor_desc)
    if monitor then
        local next_scaling_value = 1
        if monitor.scale == 1 then
            next_scaling_value = 1.875
        end
        hl.monitor({
            output = monitor_desc,
            scale = next_scaling_value
        })
        hl.dispatch(hl.dsp.force_renderer_reload())
    end
end

return Toggles
