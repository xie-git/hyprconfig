#!/bin/bash
# filepath: /home/xie/.local/bin/workspace-scroll.sh

# Get the current active workspace number
CURRENT_WORKSPACE=$(hyprctl activeworkspace -j | jq -r ".id")

# Define the min and max workspace numbers
MIN_WORKSPACE=1
MAX_WORKSPACE=4 # Adjust this if you change your number of workspaces

# Handle scrolling down (e.g., workspace +1)
if [ "$1" == "down" ]; then
    if [ "$CURRENT_WORKSPACE" -lt "$MAX_WORKSPACE" ]; then
        hyprctl dispatch workspace e+1
    fi
fi

# Handle scrolling up (e.g., workspace -1)
if [ "$1" == "up" ]; then
    if [ "$CURRENT_WORKSPACE" -gt "$MIN_WORKSPACE" ]; then
        hyprctl dispatch workspace e-1
    fi
fi