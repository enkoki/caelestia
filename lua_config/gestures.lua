hl.gesture({
    fingers = workspaceSwipeFingers,
    direction = "horizontal",
    action = "workspace",
})
hl.gesture({
    fingers = gestureFingers,
    direction = "up",
    action = "special",
    workspace_name = "special",
})
hl.gesture({
    fingers = gestureFingers,
    direction = "down",
    action = function()
        hl.dispatch(hl.dsp.exec_cmd("caelestia toggle specialws"))
    end,
})
hl.gesture({
    fingers = gestureFingersMore,
    direction = "down",
    action = function()
        hl.dispatch(hl.dsp.exec_cmd("systemctl suspend-then-hibernate"))
    end,
})
