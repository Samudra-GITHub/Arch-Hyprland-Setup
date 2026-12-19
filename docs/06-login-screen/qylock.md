# Qylock themes

| | |
|---|---|
| **Why** | Animated login and lock screens. |
| **Needs** | SDDM, `git`, and the packages below. |

**What it is:** a third-party collection of SDDM themes and a Quickshell lock screen by Darkkal44.
**License:** GPL-3.0. Its themes are **not** included here and are **not** MIT licensed. Some are based on games and other media owned by their rights holders.
Source: <https://github.com/Darkkal44/qylock>

## Current state
🟢 **Verified**

| Part | State |
|---|---|
| SDDM theme | `last-of-us`, identical to the upstream Qt6 copy |
| Also copied to SDDM | `pixel-skyscrapers` |
| Quickshell lock screen | Installed in `~/.local/share/quickshell-lockscreen`, theme `bioshock-infinite` |
| Lock shortcut | `Super+L` runs the **DMS** lock screen, not Qylock |

## Prerequisites
From the upstream README:
```bash
sudo pacman -S --needed sddm quickshell qt6-declarative qt6-5compat qt6-svg qt6-multimedia qt6-multimedia-ffmpeg gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly fzf
```

## Install
🕘 **Recovered:** file times show the lock screen installed first (2026-12-18), then `pixel-skyscrapers`, then `last-of-us`. A `themes-qt5` folder shows the Qt5 conversion was run at least once, although the installed theme is the Qt6 copy. The commands were not recorded; upstream documents:

```bash
git clone https://github.com/Darkkal44/qylock.git ~/qylock
cd ~/qylock
less sddm.sh quickshell.sh     # read before running
chmod +x sddm.sh && ./sddm.sh  # choose Qt6 on current Arch
chmod +x quickshell.sh && ./quickshell.sh
```

`sddm.sh` uses `sudo`, replaces any theme folder of the same name, and edits the SDDM config. `quickshell.sh` replaces its target folder and links to the clone, so **do not delete `~/qylock`**.

## Use the Qylock lock screen
🧪 **Untested**, in `dms/binds-user.lua`, replacing the existing `SUPER + L` binding:
```lua
hl.bind("SUPER + L", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/share/quickshell-lockscreen/lock.sh"))
```
The script force-closes `hyprlock`, `swaylock` and `wlogout` if running.

## Verify
```bash
cat ~/.config/qylock/theme /etc/sddm.conf.d/theme.conf
```

## Common errors
| Problem | Fix |
|---|---|
| Theme fails with import errors | Install the dependencies above and choose Qt6. |
| Virtual keyboard appears | Set `InputMethod=` under `[General]` in `/etc/sddm.conf.d/virtualkeyboard.conf`. |

## Rollback
Restore a stock [SDDM theme](sddm.md#rollback). To remove the lock screen, restore your old binding, then delete `~/.local/share/quickshell-lockscreen`.

For theme previews, see the [upstream gallery](https://github.com/Darkkal44/qylock).
