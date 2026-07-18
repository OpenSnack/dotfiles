# get list of clients with class == $1
find_clients_with_class () {
    echo `hyprctl clients -j | jq -r --arg CLASS_ID "$1" 'map(select(.class==$CLASS_ID))'`
}

# get first client in clients with class == $1
find_first_client_with_class () {
    local CLIENTS=`find_clients_with_class "$1"`
    echo `echo $CLIENTS | jq -r '.[0]'`
}

# get workspaces where there is a client with class == $1
find_workspaces_with_client () {
    local CLIENTS=`find_clients_with_class "$1"`
    echo `echo $CLIENTS | jq -r 'map(.workspace.name) | unique'`
}

get_current_client () {
    echo `hyprctl activewindow -j | jq -r '.class'`
}

# like hyprctl activeworkspace, except also returns special workspaces
get_current_workspace () {
    echo `hyprctl activewindow -j | jq -r '.workspace.name'`
}

# get current special workspace name for input monitor name
get_special_workspace_on_monitor () {
    local SPECIAL_WORKSPACE=`hyprctl monitors -j | jq -r --arg MONITOR "$1" '.[] | select (.name==$MONITOR) | .specialWorkspace.name'`
    if [[ "$SPECIAL_WORKSPACE" == special:* ]];
    then
        echo `echo "$SPECIAL_WORKSPACE" | sed 's/^special://'`
    else
        echo
    fi
}

# if currently on a workspace with client $1, find the next one
# if not, find the first one
find_next_workspace_with_client () {
    local CURRENT_WORKSPACE=`get_current_workspace`
    local WORKSPACES=`find_workspaces_with_client "$1"`
    echo `echo $WORKSPACES | jq -r --arg CURRENT $CURRENT_WORKSPACE '.[index($CURRENT)+1] // first'`
}

# if currently on a workspace with client $1, find the previous one
# if not, find the last one
find_previous_workspace_with_client () {
    local CURRENT_WORKSPACE=`get_current_workspace`
    local WORKSPACES=`find_workspaces_with_client "$1"`
    echo `echo $WORKSPACES | jq -r --arg CURRENT $CURRENT_WORKSPACE '.[index($CURRENT)-1] // last'`
}

goto_next_workspace_with_client () {
    local NEXT=`find_next_workspace_with_client "$1"`
    hyprctl dispatch "hl.dsp.focus({ workspace = $NEXT })"
}

goto_previous_workspace_with_client () {
    local PREVIOUS=`find_previous_workspace_with_client "$1"`
    hyprctl dispatch "hl.dsp.focus({ workspace = $PREVIOUS })"
}

goto_next_workspace_with_current_client () {
    local CURRENT_CLIENT=`get_current_client`
    local NEXT=`find_next_workspace_with_client "$CURRENT_CLIENT"`
    hyprctl dispatch "hl.dsp.focus({ workspace = $NEXT })"
}

goto_previous_workspace_with_current_client () {
    local CURRENT_CLIENT=`get_current_client`
    local PREVIOUS=`find_previous_workspace_with_client "$CURRENT_CLIENT"`
    hyprctl dispatch "hl.dsp.focus({ workspace = $PREVIOUS })"
}