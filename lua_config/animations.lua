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
    enabled = false,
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

-- speed is duration in ds (10 = 1s). Keep workspace switches snappy.
hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2,
    bezier = "standard",
    style = "slide",
})
hl.animation({
    leaf = "workspacesIn",
    enabled = true,
    speed = 2,
    bezier = "standard",
    style = "slide",
})
hl.animation({
    leaf = "workspacesOut",
    enabled = true,
    speed = 2,
    bezier = "standard",
    style = "slide",
})
-- No bottom slide for Discord/Slack/etc. scratchpads.
hl.animation({
    leaf = "specialWorkspace",
    enabled = false,
})

hl.animation({
    leaf = "fade",
    enabled = false,
})
hl.animation({
    leaf = "fadeIn",
    enabled = false,
})
hl.animation({
    leaf = "fadeOut",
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
