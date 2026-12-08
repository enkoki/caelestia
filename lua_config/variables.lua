-- ---- variables.conf ----
-- ### Hyprland ###
-- Apps
terminal = "foot"
browser = "firefox"
editor = "code"
fileExplorer = "dolphin"

-- Touchpad
touchpadDisableTyping = true
touchpadScrollFactor = 0.3
workspaceSwipeFingers = 4
gestureFingers = 3
gestureFingersMore = 4

-- Blur
blurEnabled = true
blurSpecialWs = false
blurPopups = true
blurInputMethods = true
blurSize = 8
blurPasses = 2
blurXray = false

-- Shadow off: top-edge shadow damage often flickers on workspace switch.
shadowEnabled = false
shadowRange = 20
shadowRenderPower = 3

-- Gaps
workspaceGaps = 20
windowGapsIn = 5
windowGapsOut = 5
singleWindowGapsOut = 5

-- Window styling
windowOpacity = 1.0
windowRounding = 15

windowBorderSize = 1

-- Misc
volumeStep = 10 -- In percent
cursorTheme = "sweet-cursors"
cursorSize = 24

-- ### Keybinds ###
-- Workspaces
kbMoveWinToWs = "SUPER + ALT"
kbMoveWinToWsGroup = "CTRL + SUPER + ALT"
kbGoToWs = "SUPER"
kbGoToWsGroup = "CTRL + SUPER"

kbNextWs = "CTRL + SUPER, right"
kbPrevWs = "CTRL + SUPER, left"

kbToggleSpecialWs = "SUPER, S"

-- Window groups
kbWindowGroupCycleNext = "ALT, Tab"
kbWindowGroupCyclePrev = "SHIFT + ALT, Tab"
kbUngroup = "SUPER, U"
kbToggleGroup = "SUPER, Comma"

-- Window actions
kbMoveWindow = "SUPER, Z"
kbResizeWindow = "SUPER, X"
kbWindowPip = "SUPER + ALT, Backslash"
kbPinWindow = "SUPER, P"
kbWindowFullscreen = "SUPER + ALT, F"
kbWindowBorderedFullscreen = "SUPER, F"
kbToggleWindowFloating = "SUPER + ALT, Space"
kbCloseWindow = "SUPER, Q"

-- Special workspace toggles
kbSystemMonitor = "CTRL + SHIFT, Escape"
kbSlack = "SUPER, M"
kbCommunication = "SUPER, D"
kbCursor = "SUPER, R"

-- Apps
kbTerminal = "SUPER, T"
kbBrowser = "SUPER, B"
kbEditor = "SUPER, C"
kbFileExplorer = "SUPER, E"

-- Misc
kbSession = "CTRL + ALT, Delete"
kbShowSidebar = "SUPER, N"
kbClearNotifs = "CTRL + ALT, C"
kbShowDashboard = "SUPER, K"
kbToggleBar = "SUPER + SHIFT, K"
kbLock = "SUPER, L"
kbRestoreLock = "SUPER + ALT, L"
