hl.curve("specialWorkSwitch", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("emphasizedAccel", { type = "bezier", points = { { 0.3, 0 }, { 0.8, 0.15 } } })
hl.curve("emphasizedDecel", { type = "bezier", points = { { 0.05, 0.7 }, { 0.1, 1 } } })
hl.curve("standard", { type = "bezier", points = { { 0.2, 0 }, { 0, 1 } } })
hl.animation({
    leaf = "layersIn",
    enabled = true,
    speed = 5,
    bezier = "emphasizedDecel",
    style = "slide",
})
hl.animation({
    leaf = "layersOut",
    enabled = true,
    speed = 4,
    bezier = "emphasizedAccel",
    style = "slide",
})
hl.animation({
    leaf = "fadeLayers",
    enabled = true,
    speed = 5,
    bezier = "standard",
})
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 5,
    bezier = "emphasizedDecel",
})
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 3,
    bezier = "emphasizedAccel",
})
hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 6,
    bezier = "standard",
})
hl.animation({
    leaf = "workspaces",
    enabled = false,
})
hl.animation({
    leaf = "workspacesIn",
    enabled = false,
})
hl.animation({
    leaf = "workspacesOut",
    enabled = false,
})
hl.animation({
    leaf = "specialWorkspace",
    enabled = false,
})
-- Instant workspace switches + fade/border anims often flash the top of apps.
-- fadeSwitch (Hyprland 0.55+) is a known source of workspace/window flicker.
hl.animation({
    leaf = "fade",
    enabled = false,
})
hl.animation({
    leaf = "fadeDim",
    enabled = false,
})
hl.animation({
    leaf = "fadeSwitch",
    enabled = false,
})
hl.animation({
    leaf = "border",
    enabled = false,
})
