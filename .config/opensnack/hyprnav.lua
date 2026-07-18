require "setup_env"

List = require "pl.List"
Set = require "pl.Set"
JSON = require "JSON"

Hyprnav = {}

function Hyprnav.find_clients_with_class(class)
    local clients = hl.get_windows()
    return List(clients):filter(function(c) return c.class == class end)
end

function Hyprnav.find_first_client_with_class(class)
    local clients = Hyprnav.find_clients_with_class(class)
    return clients[1]
end

function Hyprnav.find_workspaces_with_client(class)
    local clients = Hyprnav.find_clients_with_class(class)
    local unique_clients = Set(List(clients):map(function(c) return c.workspace.name end))
    return Set.values(unique_clients):sorted()
end

function Hyprnav.get_current_client()
    return hl.get_active_window().class
end

function Hyprnav.get_current_workspace()
    return hl.get_active_window().workspace.name
end

local function get_special_workspace_on_monitor_impl(monitors, name)
    -- local monitor_with_name = Lume.match(monitors, function (m) return m.name == name end)
    local monitor_with_name = List(monitors):filter(function (m) return m.name == name end)[1]
    if monitor_with_name == nil then return nil end
    local special_workspace = monitor_with_name.active_special_workspace or monitor_with_name.specialWorkspace
    if special_workspace == nil then return nil end
    -- return special_workspace.name
    local result, count = string.gsub(special_workspace.name, "special:", "")
    return result
end

function Hyprnav.get_special_workspace_on_monitor_with_context(name)
    local monitors = hl.get_monitors()
    return get_special_workspace_on_monitor_impl(monitors, name)
end
function Hyprnav.get_special_workspace_on_monitor_no_context(name)
    local cmd = io.popen("hyprctl monitors -j", "r")
    if cmd then
        local output = cmd:read('*all')
        cmd:close()
        local monitors = JSON:decode(output)
        return get_special_workspace_on_monitor_impl(monitors, name)
    end
    return nil
end

function Hyprnav.find_next_workspace_with_client(class)
    local current_workspace = Hyprnav.get_current_workspace()
    local workspaces = Hyprnav.find_workspaces_with_client(class)
    -- local current_index = Lume.find(workspaces, current_workspace)
    local current_index = List(workspaces):index(current_workspace)
    if current_index == nil then return nil end
    local next_index = workspaces[current_index + 1]
    if next_index == nil then
        if #workspaces > 1 then return workspaces[1] end
    end
    return next_index
end

function Hyprnav.find_previous_workspace_with_client(class)
    local current_workspace = Hyprnav.get_current_workspace()
    local workspaces = Hyprnav.find_workspaces_with_client(class)
    -- local current_index = Lume.find(workspaces, current_workspace)
    local current_index = List(workspaces):index(current_workspace)
    if current_index == nil then return nil end
    local prev_index = workspaces[current_index - 1]
    if prev_index == nil then
        if #workspaces > 1 then return workspaces[#workspaces] end
    end
    return workspaces[prev_index - 1]
end

function Hyprnav.goto_next_workspace_with_client(class)
    local next = Hyprnav.find_next_workspace_with_client(class)
    if (next ~= nil) then
        hl.dispatch(hl.dsp.focus({ workspace = next }))
    end
end

function Hyprnav.goto_previous_workspace_with_client(class)
    local prev = Hyprnav.find_previous_workspace_with_client(class)
    if (prev ~= nil) then
        hl.dispatch(hl.dsp.focus({ workspace = prev }))
    end
end

function Hyprnav.goto_next_workspace_with_current_client()
    local current_client = Hyprnav.get_current_client()
    local next = Hyprnav.find_next_workspace_with_client(current_client)
    if (next ~= nil) then
        hl.dispatch(hl.dsp.focus({ workspace = next }))
    end
end

function Hyprnav.goto_previous_workspace_with_current_client()
    local current_client = Hyprnav.get_current_client()
    local next = Hyprnav.find_previous_workspace_with_client(current_client)
    if (next ~= nil) then
        hl.dispatch(hl.dsp.focus({ workspace = next }))
    end
end

return Hyprnav
