#!/bin/bash

# hyprland IPC to send signals to waybar modules (or anything else)

handle() {
  case $1 in
    # custom/special-workspace: 25
    activespecialv2*) pkill --signal SIGRTMIN+25 waybar ;;
  esac
}

socat -U - UNIX-CONNECT:$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock | while read -r line; do handle "$line"; done