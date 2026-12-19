# Browser and communication

| | |
|---|---|
| **What** | Web browser and chat client. |
| **Why** | Daily browsing, voice and messaging. |

| App | Source | Why |
|---|---|---|
| Google Chrome | AUR (`google-chrome`) | Web browser |
| Discord | `extra` | Voice and chat |

## Install
🕘 **Recovered**
```bash
yay -S google-chrome
sudo pacman -S discord
```

**Prerequisites:** [yay](../02-system-configuration/essential-packages.md#installing-yay) for Chrome.

## Verify
```bash
pacman -Q google-chrome discord
```

## Configuration
No custom app configuration is published. `ELECTRON_OZONE_PLATFORM_HINT=auto` asks supported Electron apps to use Wayland. Never commit app profiles: they contain login sessions.

## Common errors
| Problem | Fix |
|---|---|
| Discord says an update is required | `sudo pacman -Syu` |
| Screen sharing fails | Check that `xdg-desktop-portal-hyprland` is installed and restart the session. |

## Rollback
```bash
sudo pacman -Rns discord google-chrome
```
