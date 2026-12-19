# Dank Material Shell (DMS / Dux Modular Shell)

**What it is:** a Quickshell-based shell providing the bar, launcher, notifications, lock screen, clipboard, power menu and settings.
**Why here:** one integrated shell instead of several separate tools.

## Naming
🟢 **Verified:** the installed package is `dux-shell` 2.2.0 from `extra`. It *provides* and *replaces* `dms-shell`. Its service describes itself as "Dux Modular Shell (DMS)". The command is still `dms`. Upstream: <https://github.com/duxlabs-dev/dux-shell>

## Installation history
🕘 **Recovered** from the package log (2026-12-18, evening). An installer using `~/.cache/duxinstall` ran:

```bash
sudo pacman -S --needed --noconfirm base-devel
sudo pacman -S --needed --noconfirm dux-shell ghostty xdg-desktop-portal-gtk accountsservice jq matugen
sudo pacman -S --needed --noconfirm cli11 ninja vulkan-headers
```

It then built and installed `dux-qt-runtime` locally. **The command that started the installer was not recorded.**

📘 The upstream README's install command is below. It matches the installer cache found here, but that does not prove it is what was run. It pipes a remote script into a shell, so download and read it first.

```bash
curl -fsSL https://install.duxlabs.dev -o dms-install.sh
less dms-install.sh
sh dms-install.sh
```

Upstream also has a [manual installation guide](https://duxlabs.dev/docs/dms/installation).

## Prerequisites
A working [Hyprland](hyprland.md) session and an internet connection.

## Start-up
🟢 **Verified:** `dms.service` is linked into `hyprland-session.target.wants`, so it starts with the Hyprland session. `hyprland.lua` starts that target at login (the target ships with the `hyprland` package).

```bash
systemctl --user add-wants hyprland-session.target dms.service   # start with Hyprland
systemctl --user show dms -p WantedBy                            # expect hyprland-session.target
systemctl --user status dms
dms version
dms doctor                                                       # health check
```

## Quickshell runtime
🟢 `dms doctor` reports that DMS runs Quickshell **0.4.86 from `dux-qt-runtime`** (an AUR package built during setup), not from the `quickshell` package (0.3.2) that `dux-shell` depends on. The AUR had 0.4.88 at audit time. The install script does not install `dux-qt-runtime`; running DMS without it has not been tested here.

## Health check findings
🟢 Reported by `dms doctor` on this machine:

| Finding | Effect |
|---|---|
| No `hyprland-applications.menu` | Dolphin's "Open with" list may be empty |
| `cava`, `cups-pk-helper`, `kimageformats` missing | No audio visualizer, printer management, or AVIF/HEIF/JXL support |

`wtype` is also not installed; DMS lists it as optional for pasting from clipboard history.

## Configuration
| Path | Contents |
|---|---|
| `~/.config/dms/settings.json` | Bar, dock and behavior settings |
| `~/.config/dms/plugins.lock.json` | Plugins (none installed) |
| `~/.local/state/dms/` | Session state and generated colors; do not publish |
| `~/.config/environment.d/90-dms.conf` | `ELECTRON_OZONE_PLATFORM_HINT=auto`, `TERMINAL=ghostty` |

## Common errors
| Problem | Fix |
|---|---|
| No bar after login | `systemctl --user restart dms`, then `journalctl --user -u dms -b` |
| Notifications from another daemon | DMS owns the notification service; do not also start `dunst`. |

## Rollback
```bash
systemctl --user disable --now dms
```
Also comment out the `require("dms.*")` lines in `hyprland.lua` and add your own bindings **before** logging out, or you will have no shortcuts.

## Verify
`dms doctor` should show `dms.service` as enabled and active, and the bar should appear after login.
