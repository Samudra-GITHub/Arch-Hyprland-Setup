# Desktop customization

| | |
|---|---|
| **What** | Appearance of windows, bar and dock. |
| **Why** | DMS exposes it in one settings window. |
| **Needs** | A running DMS session. |

## Current look
🟢 **Verified**

| Element | Setting |
|---|---|
| Gaps / border / rounding | 4 px / 2 px / 16 |
| Blur passes | 2 |
| Animations | DMS Bezier curves (`dms/animations.lua`) |
| Cursor | `default`, size 15 |
| Bar | Top, translucent, pill-style widgets |
| Bar left | Launcher, workspaces, focused window |
| Bar center | Media, clock, weather |
| Bar right | Tray, clipboard, CPU/memory, notifications, battery, control center |

A second bar profile named "Dot" exists but is disabled.

A **dock** is also enabled at the bottom of the screen: compact, icon size 37, smart auto-hide, with a launcher and running apps.

## How to change it
Open settings with `Super+,`. DMS writes `~/.config/dms/settings.json` and the files in `~/.config/hypr/dms/`. Do not hand-edit generated files; put overrides after the `require` lines in `hyprland.lua`.

## Verify
```bash
hyprctl getoption general:gaps_out
hyprctl getoption decoration:rounding
```

## Common errors
| Problem | Fix |
|---|---|
| Your change is overwritten | It was made in a generated file; move it. |

## Rollback
```bash
cp ~/.config/dms/settings.json ~/.config/dms/settings.json.backup   # before changes
cp ~/.config/dms/settings.json.backup ~/.config/dms/settings.json   # to restore
systemctl --user restart dms
```
