#!/usr/bin/env bash
# Toggle or sync Caelestia bar persistence with matching Hypr chrome.
#   toggle-bar.sh        — flip bar + chrome
#   toggle-bar.sh sync   — apply chrome for current bar.persistent (no flip)
set -euo pipefail

SHELL_JSON="${XDG_CONFIG_HOME:-$HOME/.config}/caelestia/shell.json"
STATE_FILE="${XDG_RUNTIME_DIR:-/tmp}/caelestia-bar-chrome-state.json"
MODE="${1:-toggle}"

python3 - "$SHELL_JSON" "$STATE_FILE" "$MODE" <<'PY'
import json
import subprocess
import sys
import time
from pathlib import Path

shell_json = Path(sys.argv[1])
state_file = Path(sys.argv[2])
mode = sys.argv[3]

cfg = json.loads(shell_json.read_text())
bar = cfg.setdefault("bar", {})
border = cfg.setdefault("border", {})

defaults = {
    "thickness": 10,
    "rounding": 25,
    "hypr_rounding": 15,
    "border_size": 1,
    "gaps_out": 5,
    "gaps_in": 5,
}


def hypr_get(opt: str, fallback):
    try:
        data = json.loads(subprocess.check_output(["hyprctl", "-j", "getoption", opt], text=True))
        if "int" in data:
            return int(data["int"])
        if "css" in data and isinstance(data["css"], str):
            return int(float(data["css"].split()[0]))
    except Exception:
        pass
    return fallback


def apply_hypr(rounding: int, border_size: int, gaps_out: int, gaps_in: int) -> None:
    lua = (
        "hl.config({ "
        f"decoration = {{ rounding = {int(rounding)} }}, "
        "general = { "
        f"border_size = {int(border_size)}, "
        f"gaps_out = {int(gaps_out)}, "
        f"gaps_in = {int(gaps_in)} "
        "} })"
    )
    subprocess.run(
        ["hyprctl", "eval", lua],
        check=False,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    )


def dismiss_toasts() -> None:
    for _ in range(4):
        subprocess.run(
            ["hyprctl", "dismissnotify"],
            check=False,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        time.sleep(0.04)


def load_saved_state() -> dict:
    state = defaults.copy()
    if state_file.exists():
        try:
            state.update(json.loads(state_file.read_text()))
        except Exception:
            pass
    return state


def save_current_chrome() -> dict:
    state = {
        "thickness": int(border.get("thickness", defaults["thickness"]) or defaults["thickness"]),
        "rounding": int(border.get("rounding", defaults["rounding"]) or defaults["rounding"]),
        "hypr_rounding": int(hypr_get("decoration:rounding", defaults["hypr_rounding"])),
        "border_size": int(hypr_get("general:border_size", defaults["border_size"])),
        "gaps_out": int(hypr_get("general:gaps_out", defaults["gaps_out"])),
        "gaps_in": int(hypr_get("general:gaps_in", defaults["gaps_in"])),
    }
    if state["thickness"] <= 0 or state["hypr_rounding"] <= 0:
        prev = load_saved_state()
        for key in ("thickness", "rounding", "hypr_rounding", "border_size", "gaps_out", "gaps_in"):
            if int(state.get(key, 0) or 0) <= 0 and int(prev.get(key, 0) or 0) > 0:
                state[key] = int(prev[key])
    state_file.write_text(json.dumps(state))
    return state


def show_bar_chrome() -> None:
    state = load_saved_state()
    thickness = int(state.get("thickness", defaults["thickness"]) or defaults["thickness"])
    rounding = int(state.get("rounding", defaults["rounding"]) or defaults["rounding"])
    if thickness <= 0:
        thickness = defaults["thickness"]
    if rounding < 0:
        rounding = defaults["rounding"]

    border["thickness"] = thickness
    border["rounding"] = rounding
    apply_hypr(
        rounding=int(state.get("hypr_rounding", defaults["hypr_rounding"])),
        border_size=int(state.get("border_size", defaults["border_size"])),
        gaps_out=int(state.get("gaps_out", defaults["gaps_out"])),
        gaps_in=int(state.get("gaps_in", defaults["gaps_in"])),
    )


def hide_bar_chrome(*, save: bool = True) -> None:
    if save:
        save_current_chrome()
    border["thickness"] = 0
    border["rounding"] = 0
    apply_hypr(rounding=0, border_size=0, gaps_out=0, gaps_in=0)


# persistent True = bar shown; False = hidden
persistent = bool(bar.get("persistent", True))
bar["showOnHover"] = False

if mode == "sync":
    showing = persistent
else:
    showing = not persistent
    bar["persistent"] = showing

if showing:
    show_bar_chrome()
else:
    # On sync at login, chrome may still be the default visible values — save then flatten.
    hide_bar_chrome(save=True)

shell_json.write_text(json.dumps(cfg, indent=4) + "\n")
if mode != "sync":
    dismiss_toasts()
PY
