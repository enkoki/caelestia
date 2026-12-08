hl.config({
    general = {
        layout = "dwindle",
        allow_tearing = false, -- Allows `immediate` window rule to work
        gaps_workspaces = workspaceGaps,
        gaps_in = windowGapsIn,
        gaps_out = 10,
        border_size = windowBorderSize,
        col = {
            active_border = activeWindowBorderColour,
            inactive_border = inactiveWindowBorderColour,
        },
        resize_on_border = false,
    },
    dwindle = {
        preserve_split = true,
        smart_split = false,
        smart_resizing = true,
    },
    -- ---- hyprland/input.conf ----
    input = {
        kb_layout = "us",
        numlock_by_default = false,
        repeat_delay = 250,
        repeat_rate = 35,
        focus_on_close = 1,
        touchpad = {
            natural_scroll = true,
            disable_while_typing = touchpadDisableTyping,
            scroll_factor = touchpadScrollFactor,
        },
    },
    binds = {
        scroll_event_delay = 0,
    },
    cursor = {
        hotspot_padding = 1,
    },
    -- ---- hyprland/misc.conf ----
    misc = {
        -- 2 = fullscreen only; vrr=1 often flickers the top of apps on workspace switch.
        vrr = 2,
        animate_manual_resizes = false,
        animate_mouse_windowdragging = false,
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,
        on_focus_under_fullscreen = 2,
        allow_session_lock_restore = true,
        middle_click_paste = false,
        focus_on_activate = true,
        session_lock_xray = true,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
        background_color = "rgb(" .. surfaceContainer .. ")",
    },
    debug = {
        error_position = 1,
    },
    -- ---- hyprland/animations.conf ----
    animations = {
        enabled = true,
        -- Animation curves
        -- Animation configs
    },
    -- ---- hyprland/decoration.conf ----
    decoration = {
        rounding = 15,
        blur = {
            enabled = true,
            xray = blurXray,
            special = blurSpecialWs,
            ignore_opacity = true, -- Allows opacity blurring
            new_optimizations = true,
            popups = blurPopups,
            input_methods = blurInputMethods,
            size = 10,
            passes = 1,
            brightness = 1.0,
            contrast = 0.89,
            noise = 0.012,
            vibrancy = 0.12,
            vibrancy_darkness = 1.0,
        },
        shadow = {
            enabled = shadowEnabled,
            range = shadowRange,
            render_power = shadowRenderPower,
            color = shadowColour,
        },
        active_opacity = 1.0,
        inactive_opacity = 1.0,
    },
    -- ---- hyprland/group.conf ----
    group = {
        col = {
            border_active = activeWindowBorderColour,
            border_inactive = inactiveWindowBorderColour,
            border_locked_active = activeWindowBorderColour,
            border_locked_inactive = inactiveWindowBorderColour,
        },
        groupbar = {
            font_family = "JetBrains Mono NF",
            font_size = 15,
            gradients = true,
            gradient_round_only_edges = false,
            gradient_rounding = 5,
            height = 25,
            indicator_height = 0,
            gaps_in = 3,
            gaps_out = 3,
            text_color = "rgb(" .. onPrimary .. ")",
            col = {
                active = "rgba(" .. primaryd4 .. ")",
                inactive = "rgba(" .. outlined4 .. ")",
                locked_active = "rgba(" .. primaryd4 .. ")",
                locked_inactive = "rgba(" .. secondaryd4 .. ")",
            },
        },
    },
    -- ---- hyprland/execs.conf ----
    -- Keyring and auth
    -- Clipboard history
    -- Auto delete trash 30 days old
    -- Cursors
    -- Location provider and night light
    -- Forward bluetooth media commands to MPRIS
    -- Resize and move windows based on matches (e.g. pip)
    -- Start shell
    -- ---- hyprland/rules.conf ----
    -- ######## Window rules ########
    -- Float
    -- Float, resize and center
    -- Special workspaces
    -- Dialogs
    -- Picture in picture (resize and move done via script)
    -- Creative software
    -- Ueberzugpp
    -- Steam
    -- Games (Steam, Lutris/Wine, Gamescope)
    -- Minecraft launcher consoles
    -- Autodesk Fusion 360
    -- Ugh xwayland popups
    -- ######## Workspace rules ########
    -- ######## Layer rules ########
    -- Fuzzel
    -- Shell
    -- ---- hyprland/gestures.conf ----
    gestures = {
        workspace_swipe_distance = 700,
        workspace_swipe_cancel_ratio = 0.15,
        workspace_swipe_min_speed_to_force = 5,
        workspace_swipe_direction_lock = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_create_new = true,
    },
    -- ---- hyprland/keybinds.conf ----
    -- ## Shell keybinds
    -- Launcher
    -- bindi = SUPER, Super_L, global, caelestia:launcher
    -- Misc
    -- Restore lock
    -- Brightness
    -- Media
    -- Kill/restart
    -- Go to workspace #
    -- Go to workspace group #
    -- Go to workspace -1/+1
    -- Go to workspace group -1/+1
    -- Toggle special workspace
    -- Move window to workspace #
    -- Move window to workspace group #
    -- Move window to workspace -1/+1
    -- Move window to/from special workspace
    -- Window groups
    -- Window actions
    -- Special workspace toggles
    -- Apps
    --bind = SUPER, G, exec, app2unit -- github-desktop
    -- Utilities
    -- Volume
    -- Sleep
    -- Clipboard and emoji picker
    -- Testing
    -- ---- hyprland/scrolling.conf ----
    scrolling = {
        fullscreen_on_one_column = true,
        focus_fit_method = 1,
        column_width = 0.5,
        follow_focus = true,
        follow_min_visible = 0.0,
        explicit_column_widths = "0.35, 0.5, 0.65, 1.0",
    },
    -- ---- /home/enko/.config/caelestia/hypr-user.conf ----
    -- HyprMod-managed overrides from hyprland-gui.conf are folded above.
})
