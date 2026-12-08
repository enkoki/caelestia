-- Super alone → launcher; Super+key → keybind only (no launcher).
local superInterrupted = false
local superPressAt = 0

local function interruptLauncher()
    superInterrupted = true
    hl.dispatch(hl.dsp.global("caelestia:launcherInterrupt"))
end

hl.define_submap("global", function()

    -- Press reset uses bare Super_* (modmask 0). Release uses SUPER + Super_*
    -- because on release the Super mod is still active (same as conf bindr).
    hl.bind("Super_L", function()
        superInterrupted = false
        superPressAt = os.clock()
    end)
    hl.bind("Super_R", function()
        superInterrupted = false
        superPressAt = os.clock()
    end)

    -- Lua catchall key must be exactly "catchall". Skip the Super press itself
    -- (catchall also matches modifier keys).
    hl.bind("catchall", function()
        if not (hl.is_key_down("Super_L") or hl.is_key_down("Super_R")) then
            return
        end
        if (os.clock() - superPressAt) < 0.08 then
            return
        end
        interruptLauncher()
    end, { non_consuming = true, ignore_mods = true })

    hl.bind("SUPER + mouse:272", interruptLauncher, { non_consuming = true, ignore_mods = true })
    hl.bind("SUPER + mouse:273", interruptLauncher, { non_consuming = true, ignore_mods = true })
    hl.bind("SUPER + mouse:274", interruptLauncher, { non_consuming = true, ignore_mods = true })
    hl.bind("SUPER + mouse:275", interruptLauncher, { non_consuming = true, ignore_mods = true })
    hl.bind("SUPER + mouse:276", interruptLauncher, { non_consuming = true, ignore_mods = true })
    hl.bind("SUPER + mouse:277", interruptLauncher, { non_consuming = true, ignore_mods = true })
    hl.bind("SUPER + mouse_up", interruptLauncher, { non_consuming = true, ignore_mods = true })
    hl.bind("SUPER + mouse_down", interruptLauncher, { non_consuming = true, ignore_mods = true })

    hl.bind("CTRL + ALT + Delete", hl.dsp.global("caelestia:session"))
    hl.bind("SUPER + N", hl.dsp.global("caelestia:sidebar"))
    hl.bind("CTRL + ALT + C", hl.dsp.global("caelestia:clearNotifs"), { locked = true })
    hl.bind("SUPER + K", hl.dsp.global("caelestia:dashboard"))
    hl.bind("SUPER + SHIFT + K", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/scripts/toggle-bar.sh"))
    hl.bind("SUPER + L", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/share/quickshell-lockscreen/lock.sh"))

    hl.bind("SUPER + ALT + L", hl.dsp.exec_cmd("caelestia shell -d"), { locked = true })
    hl.bind("SUPER + ALT + L", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/share/quickshell-lockscreen/lock.sh"), { locked = true })

    hl.bind("XF86MonBrightnessUp", hl.dsp.global("caelestia:brightnessUp"), { locked = true })
    hl.bind("XF86MonBrightnessDown", hl.dsp.global("caelestia:brightnessDown"), { locked = true })

    hl.bind("CTRL + SUPER + Space", hl.dsp.global("caelestia:mediaToggle"), { locked = true })
    hl.bind("XF86AudioPlay", hl.dsp.global("caelestia:mediaToggle"), { locked = true })
    hl.bind("XF86AudioPause", hl.dsp.global("caelestia:mediaToggle"), { locked = true })
    hl.bind("CTRL + SUPER + Equal", hl.dsp.global("caelestia:mediaNext"), { locked = true })
    hl.bind("XF86AudioNext", hl.dsp.global("caelestia:mediaNext"), { locked = true })
    hl.bind("CTRL + SUPER + Minus", hl.dsp.global("caelestia:mediaPrev"), { locked = true })
    hl.bind("XF86AudioPrev", hl.dsp.global("caelestia:mediaPrev"), { locked = true })
    hl.bind("XF86AudioStop", hl.dsp.global("caelestia:mediaStop"), { locked = true })

    hl.bind("CTRL + SUPER + SHIFT + R", hl.dsp.exec_cmd("qs -c caelestia kill"), { release = true })
    hl.bind("CTRL + SUPER + ALT + R", hl.dsp.exec_cmd("qs -c caelestia kill; sleep .1; caelestia shell -d"), { release = true })

-- Port of scripts/wsaction.fish: workspaces are grouped in tens.
local function active_ws_id()
    local ws = hl.get_active_workspace()
    return (ws and ws.id) or 1
end

local function ws_in_group(slot)
    local id = active_ws_id()
    return math.floor((id - 1) / 10) * 10 + slot
end

local function ws_group(slot)
    local id = active_ws_id()
    return (slot - 1) * 10 + (id % 10)
end

local function focus_ws_in_group(slot)
    return function()
        hl.dispatch(hl.dsp.focus({ workspace = ws_in_group(slot) }))
    end
end

local function focus_ws_group(slot)
    return function()
        hl.dispatch(hl.dsp.focus({ workspace = ws_group(slot) }))
    end
end

local function move_ws_in_group(slot)
    return function()
        hl.dispatch(hl.dsp.window.move({ workspace = ws_in_group(slot) }))
    end
end

local function move_ws_group(slot)
    return function()
        hl.dispatch(hl.dsp.window.move({ workspace = ws_group(slot) }))
    end
end

for slot = 1, 10 do
    local key = tostring(slot % 10) -- 10 -> "0"
    hl.bind(kbGoToWs .. " + " .. key, focus_ws_in_group(slot))
    hl.bind(kbGoToWsGroup .. " + " .. key, focus_ws_group(slot))
    hl.bind(kbMoveWinToWs .. " + " .. key, move_ws_in_group(slot))
    hl.bind(kbMoveWinToWsGroup .. " + " .. key, move_ws_group(slot))
end

hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = -1 }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "+1" }))
hl.bind("CTRL + SUPER + left", hl.dsp.focus({ workspace = -1 }), { repeating = true })
hl.bind("CTRL + SUPER + right", hl.dsp.focus({ workspace = "+1" }), { repeating = true })
hl.bind("SUPER + Page_Up", hl.dsp.focus({ workspace = -1 }), { repeating = true })
hl.bind("SUPER + Page_Down", hl.dsp.focus({ workspace = "+1" }), { repeating = true })
hl.bind("CTRL + SUPER + mouse_down", hl.dsp.focus({ workspace = -10 }))
hl.bind("CTRL + SUPER + mouse_up", hl.dsp.focus({ workspace = "+10" }))
hl.bind("SUPER + S", hl.dsp.exec_cmd("caelestia toggle specialws"))
hl.bind("SUPER + ALT + Page_Up", hl.dsp.window.move({ workspace = -1 }), { repeating = true })
hl.bind("SUPER + ALT + Page_Down", hl.dsp.window.move({ workspace = "+1" }), { repeating = true })
hl.bind("SUPER + ALT + mouse_down", hl.dsp.window.move({ workspace = -1 }))
hl.bind("SUPER + ALT + mouse_up", hl.dsp.window.move({ workspace = "+1" }))
hl.bind("CTRL + SUPER + SHIFT + right", hl.dsp.window.move({ workspace = "+1" }), { repeating = true })
hl.bind("CTRL + SUPER + SHIFT + left", hl.dsp.window.move({ workspace = -1 }), { repeating = true })
hl.bind("CTRL + SUPER + SHIFT + up", hl.dsp.window.move({ workspace = "special:special" }))
hl.bind("CTRL + SUPER + SHIFT + down", hl.dsp.window.move({ workspace = "e+0" }))
hl.bind("SUPER + ALT + S", hl.dsp.window.move({ workspace = "special:special" }))

hl.bind("SHIFT + ALT + Tab", hl.dsp.window.cycle_next({ next = false }), { repeating = true })
hl.bind("CTRL + SHIFT + ALT + Tab", hl.dsp.group.prev(), { repeating = true })
hl.bind("SUPER + Comma", hl.dsp.group.toggle())
hl.bind("SUPER + U", hl.dsp.window.move({ out_of_group = true }))
hl.bind("SUPER + SHIFT + Comma", hl.dsp.group.lock({ action = "toggle" }))

hl.bind("SUPER + left", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + right", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + down", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + SHIFT + down", hl.dsp.window.move({ direction = "down" }))
hl.bind("SUPER + Minus", function() local w = hl.get_active_window(); if not w then return end; hl.dispatch(hl.dsp.window.resize({ x = math.floor(w.size.x * -10 / 100), y = 0, relative = true })) end, { repeating = true })
hl.bind("SUPER + Equal", function() local w = hl.get_active_window(); if not w then return end; hl.dispatch(hl.dsp.window.resize({ x = math.floor(w.size.x * 10 / 100), y = 0, relative = true })) end, { repeating = true })
hl.bind("SUPER + SHIFT + Minus", function() local w = hl.get_active_window(); if not w then return end; hl.dispatch(hl.dsp.window.resize({ x = 0, y = math.floor(w.size.y * -10 / 100), relative = true })) end, { repeating = true })
hl.bind("SUPER + SHIFT + Equal", function() local w = hl.get_active_window(); if not w then return end; hl.dispatch(hl.dsp.window.resize({ x = 0, y = math.floor(w.size.y * 10 / 100), relative = true })) end, { repeating = true })
hl.bind("SUPER + ALT + left", function() local w = hl.get_active_window(); if not w then return end; hl.dispatch(hl.dsp.window.resize({ x = math.floor(w.size.x * -10 / 100), y = 0, relative = true })) end, { repeating = true })
hl.bind("SUPER + ALT + right", function() local w = hl.get_active_window(); if not w then return end; hl.dispatch(hl.dsp.window.resize({ x = math.floor(w.size.x * 10 / 100), y = 0, relative = true })) end, { repeating = true })
hl.bind("SUPER + ALT + up", function() local w = hl.get_active_window(); if not w then return end; hl.dispatch(hl.dsp.window.resize({ x = 0, y = math.floor(w.size.y * -10 / 100), relative = true })) end, { repeating = true })
hl.bind("SUPER + ALT + down", function() local w = hl.get_active_window(); if not w then return end; hl.dispatch(hl.dsp.window.resize({ x = 0, y = math.floor(w.size.y * 10 / 100), relative = true })) end, { repeating = true })
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + Z", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("SUPER + X", hl.dsp.window.resize(), { mouse = true })
hl.bind("CTRL + SUPER + Backslash", hl.dsp.window.center() --[[ legacy `1` arg (respect-reserved) has no typed equivalent in 0.55 ]])
hl.bind("CTRL + SUPER + ALT + Backslash", function() local m = hl.get_active_monitor(); if not m then return end; hl.dispatch(hl.dsp.window.resize({ x = math.floor(m.width * 55 / 100), y = math.floor(m.height * 70 / 100) })) end)
hl.bind("CTRL + SUPER + ALT + Backslash", hl.dsp.window.center() --[[ legacy `1` arg (respect-reserved) has no typed equivalent in 0.55 ]])
hl.bind("SUPER + ALT + Backslash", hl.dsp.exec_cmd("caelestia resizer pip"))
hl.bind("SUPER + P", hl.dsp.window.pin())
hl.bind("SUPER + ALT + F", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind("SUPER + ALT + Space", hl.dsp.window.float())
hl.bind("SUPER + Q", hl.dsp.window.close())

hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd("caelestia toggle sysmon"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("caelestia toggle slack"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("caelestia toggle communication"))
hl.bind("SUPER + R", hl.dsp.exec_cmd("caelestia toggle cursor"))

hl.bind("SUPER + T", hl.dsp.exec_cmd("app2unit -- " .. terminal))
hl.bind("SUPER + B", hl.dsp.exec_cmd("app2unit -- firefox"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("app2unit -- code"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("app2unit -- dolphin"))
hl.bind("SUPER + ALT + E", hl.dsp.exec_cmd("app2unit -- thunar"))
hl.bind("CTRL + ALT + Escape", hl.dsp.exec_cmd("app2unit -- qps"))
hl.bind("CTRL + ALT + V", hl.dsp.exec_cmd("app2unit -- pavucontrol"))

hl.bind("Print", hl.dsp.exec_cmd("caelestia screenshot"), { locked = true })
hl.bind("SUPER + SHIFT + S", hl.dsp.global("caelestia:screenshotFreeze"))
hl.bind("SUPER + SHIFT + ALT + S", hl.dsp.global("caelestia:screenshot"))
hl.bind("SUPER + ALT + R", hl.dsp.exec_cmd("caelestia record -s"))
hl.bind("CTRL + ALT + R", hl.dsp.exec_cmd("caelestia record"))
hl.bind("SUPER + SHIFT + ALT + R", hl.dsp.exec_cmd("caelestia record -r"))
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("hyprpicker -a"))

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("SUPER + SHIFT + M", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ " .. volumeStep .. "%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ " .. volumeStep .. "%-"), { locked = true, repeating = true })

hl.bind("SUPER + SHIFT + L", hl.dsp.exec_cmd("systemctl suspend-then-hibernate"), { locked = true })

hl.bind("SUPER + V", hl.dsp.exec_cmd("pkill fuzzel || caelestia clipboard"))
hl.bind("SUPER + ALT + V", hl.dsp.exec_cmd("pkill fuzzel || caelestia clipboard -d"))
hl.bind("SUPER + Period", hl.dsp.exec_cmd("pkill fuzzel || caelestia emoji -p"))
hl.bind("CTRL + SHIFT + ALT + V", hl.dsp.exec_cmd("sleep 0.5s && ydotool type -d 1 \"$(cliphist list | head -1 | cliphist decode)\""), { locked = true })

hl.bind("SUPER + ALT + f12", hl.dsp.exec_cmd("notify-send -u low -i dialog-information-symbolic 'Test notification' \"Here's a really long message to test truncation and wrapping\\nYou can middle click or flick this notification to dismiss it!\" -a 'Shell' -A \"Test1=I got it!\" -A \"Test2=Another action\""), { locked = true })

-- Keep user overrides live instead of freezing their current contents here.
dofile("/home/enko/.config/caelestia/hypr-user.lua")

-- Launcher on Super release — registered last so press-reset wins over catchall.
-- Matches conf: bindr = SUPER, SUPER_L, exec, caelestia shell drawers toggle launcher
hl.bind("SUPER + Super_L", function()
    if not superInterrupted then
        hl.dispatch(hl.dsp.exec_cmd("caelestia shell drawers toggle launcher"))
    end
end, { release = true })
hl.bind("SUPER + Super_R", function()
    if not superInterrupted then
        hl.dispatch(hl.dsp.exec_cmd("caelestia shell drawers toggle launcher"))
    end
end, { release = true })

hl.bind("CTRL + ALT + Tab", hl.dsp.window.cycle_next({ next = true }), { repeating = true })
hl.bind("ALT + Tab", hl.dsp.group.prev(), { repeating = true })
end)
