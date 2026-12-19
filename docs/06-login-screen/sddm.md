# SDDM

| | |
|---|---|
| **Needs** | A working graphical session and TTY access for recovery. |

**What it is:** the graphical login manager.
**Why here:** it supports animated QML themes such as Qylock's.

## Current state
🟢 **Verified:** `sddm` 0.21.0, enabled. Theme `last-of-us`, set in `/etc/sddm.conf.d/theme.conf`:

```ini
[Theme]
Current=last-of-us
```

## Install
```bash
sudo pacman -S --needed sddm
sudo systemctl enable sddm
```

## Preview a theme safely
📘 **General**
```bash
sddm-greeter-qt6 --test-mode --theme /usr/share/sddm/themes/last-of-us
```

## Verify
```bash
systemctl status sddm
cat /etc/sddm.conf.d/theme.conf
```

## Common errors
| Problem | Fix |
|---|---|
| Black or broken greeter | Switch to `Ctrl+Alt+F3`, restore a stock theme (below). |

## Rollback
```bash
sudo sed -i 's/^Current=.*/Current=maya/' /etc/sddm.conf.d/theme.conf
```
Restarting SDDM ends your session, so save work and reboot instead.
