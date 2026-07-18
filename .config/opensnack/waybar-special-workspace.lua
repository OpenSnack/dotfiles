require "setup_env"
Hyprnav = require "hyprnav"
local argparse = require "argparse"

Snack.debug_notify('hi')
local parser = argparse("waybar-special-workspace")
parser:argument("monitor_name", "monitor name")

local args = parser:parse()

local result = Hyprnav.get_special_workspace_on_monitor_no_context(args.monitor_name)
print(result)
