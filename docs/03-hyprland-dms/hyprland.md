# Hyprland

| | |
|---|---|
| **Needs** | A working Arch install with graphics drivers. |

**What it is:** a tiling Wayland compositor (window manager and display server).
**Why here:** keyboard-driven tiling, animations, and support from DMS.

## Current state
🟢 **Verified:** version `0.57.2`, configured in **Lua**, launched with `start-hyprland`. Built-in display at 1920×1080, 144 Hz, scale 1, named `eDP-2` since the [NVIDIA driver change](../02-system-configuration/nvidia.md#the-panel-changed-name) (before: `eDP-1`).

Many online guides use the older `hyprland.conf` syntax. It does not apply to these files.

## Install
🕘 **Recovered:** installed during the OS installation.

```bash
sudo pacman -S --needed hyprland uwsm xdg-desktop-portal-hyprland qt5-wayland qt6-wayland polkit-kde-agent
```

## Configuration layout

| File | Contents | Edit? |
|---|---|---|
| `~/.config/hypr/hyprland.lua` | Main file: input, general, window rules, `require` lines | Yes |
| `dms/binds-user.lua` | Your keybindings | Yes |
| `dms/binds.lua` | DMS default keybindings | Avoid |
| `dms/outputs.lua` | Monitors | Managed by DMS; **hardware-specific** |
| `dms/colors.lua`, `layout.lua`, `animations.lua`, `cursor.lua`, `input.lua`, `windowrules.lua` | Generated settings | Managed by DMS |

Later `require` lines override earlier values. For example, `hyprland.lua` sets 5 px gaps and rounding 12, but `dms/layout.lua` wins with **4 px gaps and rounding 16**.

## Settings worth knowing
| Setting | Value | Effect |
|---|---|---|
| `follow_mouse` | `0` | Moving the pointer does not change focus |
| `numlock_by_default` | `true` | Num Lock on at login |
| `natural_scroll`, `tap_to_click` | `true` | Touchpad behavior |
| `layout` | `dwindle` | Automatic tiling |

## Verify
```bash
hyprctl version
hyprctl monitors
hyprctl configerrors    # empty means no errors
```

## Common errors
| Problem | Fix |
|---|---|
| Red error banner | Run `hyprctl configerrors`. |
| Wrong resolution on other hardware | Adjust or remove the `eDP-1` and `eDP-2` lines in `dms/outputs.lua`. |

## Rollback
Copy before editing, and restore the copy if needed:

```bash
cp -a ~/.config/hypr ~/.config/hypr.backup-$(date +%F)
```

DMS also keeps backups in `~/.config/hypr/.dms-backups/`.
