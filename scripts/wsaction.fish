#!/usr/bin/env fish

# Workspace helpers for Hyprland Lua config.
# Legacy:  hyprctl dispatch workspace N
# Lua:     hyprctl dispatch 'hl.dsp.focus({ workspace = N })'

if test "$argv[1]" = '-g'
    set group
    set -e argv[1]
end

if test (count $argv) -ne 2
    echo 'Wrong number of arguments. Usage: ./wsaction.fish [-g] <dispatcher> <workspace>'
    exit 1
end

set -l active_ws (hyprctl activeworkspace -j | jq -r '.id')
set -l action $argv[1]
set -l slot $argv[2]
set -l target

if set -q group
    set target (math "($slot - 1) * 10 + $active_ws % 10")
else
    set target (math "floor(($active_ws - 1) / 10) * 10 + $slot")
end

switch $action
    case workspace
        hyprctl dispatch "hl.dsp.focus({ workspace = $target })"
    case movetoworkspace
        hyprctl dispatch "hl.dsp.window.move({ workspace = $target })"
    case '*'
        echo "Unsupported dispatcher '$action' (use workspace or movetoworkspace)"
        exit 1
end
