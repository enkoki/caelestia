# Hyprland config (Caelestia)

This directory is the Hyprland config used with [Caelestia](https://github.com/caelestia-dots).  
On this machine it lives at `~/.config/hypr` (often a symlink into `~/.local/share/caelestia/hypr`).

## What is active?

**Hyprland prefers `hyprland.lua` over `hyprland.conf` when both exist.**

| File | Role |
| --- | --- |
| **`hyprland.lua`** | **Active entrypoint** (Lua). Loads `lua_config/*`. |
| `hyprland.conf` | Legacy hyprlang entrypoint. Fallback if you rename/remove `hyprland.lua`. |
| `lua_config/` | Split Lua modules used by `hyprland.lua`. |
| `hyprland/` | Legacy split `.conf` files used only by `hyprland.conf`. |
| `hyprland-modular.lua` | Thin stub that just loads `hyprland.lua` (kept for compatibility). |
| `hyprland.lua.bak` | Old monolithic Lua dump / backup. Not loaded. |

## Layout

```
hyprland.lua          ← start here (active)
lua_config/
  theme.lua           colour vars from scheme/current.conf
  variables.lua       apps, gaps, keybind prefixes, etc.
  monitor.lua         monitors
  env.lua             environment variables
  animations.lua      curves + animations
  rules.lua           window / workspace / layer rules
  gestures.lua        touchpad gestures
  keybinds.lua        binds + Super launcher logic (submap "global")
  settings.lua        hl.config{ general, decoration, input, ... }
  startup.lua         exec-once style startup + reload submap restore
hyprland.conf         legacy entrypoint
hyprland/*.conf       legacy modular conf pieces
scheme/
  default.conf        default colour scheme
  current.conf        live colours (Caelestia / theme updates)
scripts/
  configs.fish        ensure ~/.config/caelestia hypr-user/vars files exist
  wsaction.fish       workspace helpers (Lua hyprctl dispatch syntax)
hyprland-gui.conf     HyprMod-managed decoration/gap overrides
hyprmod/              HyprMod profiles
```

Related files outside this repo (Caelestia user overrides):

- `~/.config/caelestia/hypr-user.lua` — extra Lua binds (optional)
- `~/.config/caelestia/hypr-vars.lua` — variable overrides (optional)
- `~/.config/caelestia/hypr-user.conf` / `hypr-vars.conf` — legacy conf equivalents

## `lua_config` modules

| Module | Contents |
| --- | --- |
| `theme` | Parses `$colour = hex` from `scheme/current.conf` into globals used by settings/rules |
| `variables` | Terminal/browser/apps, blur/shadow/gaps, keybind prefix strings |
| `monitor` | `hl.monitor{...}` |
| `env` | `hl.env(...)` (Qt/GDK/XDG/etc.) |
| `animations` | Beziers + `hl.animation{...}` |
| `rules` | Window / workspace / layer rules |
| `gestures` | Workspace / special / suspend gestures |
| `keybinds` | All binds inside submap `global`; Super-alone launcher + Super+key chords |
| `settings` | Main `hl.config{...}` (general, decoration, input, group, scrolling, …) |
| `startup` | Autostart on `hyprland.start`; restore submap on `config.reloaded` |

## Super / launcher behaviour

- **Super alone** (release) → toggles Caelestia launcher drawer
- **Super + key** → normal keybind; launcher must not open

This uses a Lua `catchall` bind (key string must be exactly `"catchall"`) plus press/release Super binds.  
Do not write `SUPER + catchall` — Hyprland rejects that as an unknown keysym.

## `hyprctl` under Lua config

Legacy conf-style dispatch no longer works. Use Lua dispatcher forms:

```fish
hyprctl reload
hyprctl submap                                          # should print: global
hyprctl dispatch 'hl.dsp.submap("global")'
hyprctl dispatch 'hl.dsp.focus({ workspace = 3 })'
hyprctl dispatch 'hl.dsp.exit()'
hyprctl eval 'hl.dispatch(hl.dsp.submap("global"))'
hyprctl deprecated-config
```

In **fish**, keep the Lua snippet in quotes so `()` is not treated as command substitution.

After `hyprctl reload`, submap `global` is restored automatically via `lua_config/startup.lua`.

## Rollback to legacy conf

1. Rename or remove `hyprland.lua` (and ideally `hyprland-modular.lua`)
2. Restart Hyprland (or `hyprctl reload full-reset`)
3. Active config becomes `hyprland.conf` + `hyprland/*.conf`

## Notes

- Only one Hyprland instance should be running; extra TTYs/sessions make `hyprctl` hit the wrong socket (`Invalid dispatcher` is a common symptom).
- `scheme/current.conf` is live theme state and may change often.
- `hyprland-gui.conf` is written by HyprMod; gaps/blur/opacity tweaks often land there.
