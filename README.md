<div align="center">

# Arch Linux · Hyprland · Dank Material Shell

**A keyboard-driven, Material-styled Wayland desktop on a Lenovo LOQ 15IRX9, documented from ISO to login screen.**

![Arch Linux](https://img.shields.io/badge/Arch_Linux-rolling-1793D1?style=flat-square&logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-0.57.2-58E1FF?style=flat-square&logo=hyprland&logoColor=black)
![DMS](https://img.shields.io/badge/DMS-2.2.0-D0BCFF?style=flat-square)
![Shell](https://img.shields.io/badge/Zsh-Powerlevel10k-4EAA25?style=flat-square&logo=zsh&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)

[Desktop](#the-desktop) · [Hardware](#hardware) · [Install](#installation) · [Keys](#essential-keys) · [Apps](#applications) · [Docs](#documentation) · [Troubleshooting](#troubleshooting)

</div>

---

## About

This repository records a real, working setup: **vanilla Arch Linux** dual-booting with Windows, running **Hyprland** with **Dank Material Shell (DMS)**. It contains the configuration files, two cautious helper scripts and step-by-step guides for readers who know basic Linux but may be new to Arch or Hyprland.

The guides separate what was checked from what was not:

| Label | Meaning |
|---|---|
| 🟢 **Verified** | Read from the running machine (snapshot: 2026-12-19) |
| 🕘 **Recovered** | Reconstructed from package logs, shell history or file times |
| 📘 **General** | General guidance, not a record of what was done here |
| 🧪 **Untested** | Suggested, never run on this machine |

> [!WARNING]
> **NVIDIA users, read this first.** On this machine, installing Steam pulled in `nvidia-utils`, which blacklists the `nouveau` driver in use. The RTX 4050 is expected to have no driver after a reboot (not yet observed). See [NVIDIA: reboot warning](docs/02-system-configuration/nvidia.md#reboot-warning).

---

## The desktop

**Hyprland** tiles and animates the windows. **DMS** supplies everything around them, so there is one shell to configure instead of a stack of separate tools.

```mermaid
flowchart TD
    A[SDDM · last-of-us theme] --> B[Hyprland · Lua config]
    B --> C[DMS / dux-shell]
    B --> D[Apps: Kitty, Chrome, Dolphin]
    C --> E[Bar and dock]
    C --> F[Launcher and clipboard]
    C --> G[Notifications and lock screen]
    C --> H[Wallpaper colors via matugen]
```

### Highlights

| | Feature | Details |
|---|---|---|
| 🎨 | **Wallpaper-driven color** | matugen derives the palette for borders and shell |
| 📊 | **Translucent top bar** | Workspaces, window title, media, clock, weather, CPU/memory, tray, battery |
| 🚀 | **Dock** | Compact, smart auto-hide, launcher and running apps |
| 🔍 | **Spotlight-style launcher** | `Super+Space`, with clipboard history on `Super+V` |
| 🔒 | **Lock and power** | DMS lock screen on `Super+L`, power menu on `Super+X` |
| 🪟 | **Rounded, airy tiling** | 4 px gaps, 16 px rounding, blur, Bézier animations |
| 💻 | **Terminal** | Translucent Kitty, Zsh, Powerlevel10k |

> Several of these shortcuts are currently [registered twice](docs/07-troubleshooting/common-issues.md#shortcuts-registered-twice).

**Package name:** DMS is installed as `dux-shell`, which replaces `dms-shell`. The command is still `dms`.

Guides: [Hyprland](docs/03-hyprland-dms/hyprland.md) · [DMS setup](docs/03-hyprland-dms/dms-installation.md) · [Customization](docs/03-hyprland-dms/customization.md) · [Themes and wallpapers](docs/03-hyprland-dms/themes-wallpapers.md)

---

## Screenshots

![Desktop with the DMS top bar and dock](assets/screenshots/desktop.png)

| DMS launcher (`Super+Space`) | Tiled Kitty terminals |
|---|---|
| ![DMS launcher listing applications](assets/screenshots/launcher.png) | ![Two Kitty terminals tiled side by side](assets/screenshots/terminal.png) |

_Captured with a plain gradient wallpaper made for these images, so the colors differ from the everyday desktop._

---|---|---|
| Desktop with bar and dock | `desktop.png` | 📷 Pending |
| DMS launcher | `launcher.png` | 📷 Pending |
| Control center | `control-center.png` | 📷 Pending |
| Tiled terminals | `terminal.png` | 📷 Pending |
| Lock screen | `lockscreen.png` | 📷 Pending |
| SDDM login | `login.jpg` | 📷 Pending |

Press `Print` to capture a region, or `Ctrl+Print` for the full screen. Check images for personal information before adding them.

---

## Hardware

| Component | Details |
|---|---|
| Laptop | Lenovo LOQ 15IRX9 (`83DV`) |
| CPU | Intel Core i5-13450HX (16 threads) |
| Graphics | Intel UHD + NVIDIA GeForce RTX 4050 Mobile (hybrid) |
| Memory | 23 GiB usable |
| Display | 1920×1080 at 144 Hz |
| Linux disk | WD Blue SN580 500 GB NVMe |
| Windows disk | SK Hynix 512 GB NVMe |
| Boot | UEFI, systemd-boot with unified kernel image |

On other hardware, review the monitor file and the Intel and NVIDIA packages.

---

## Installation

> [!CAUTION]
> Partitioning can destroy data. Back up first and save your BitLocker recovery key. No script here partitions disks or changes boot settings.

### 1. Install Arch Linux

1. [Download and verify the ISO](docs/01-installation/iso-download.md)
2. [Create a bootable USB](docs/01-installation/usb-flashing.md)
3. [Configure the BIOS](docs/01-installation/bios-configuration.md)
4. [Prepare partitions for dual boot](docs/01-installation/partitioning.md)
5. [Install Arch](docs/01-installation/installation.md)
6. [Complete first-boot setup](docs/02-system-configuration/initial-setup.md)

### 2. Get this repository

```bash
sudo pacman -S --needed git
git clone https://github.com/Samudra-GITHub/Arch-Hyprland-Setup.git
cd Arch-Hyprland-Setup
```

### 3. Install packages

```bash
./scripts/install-packages.sh              # report only
./scripts/install-packages.sh --install    # official repositories
```

AUR packages need [yay](docs/02-system-configuration/essential-packages.md#installing-yay):

```bash
./scripts/install-packages.sh --aur
```

Add `--hardware` for the Intel-specific packages. Steam needs [`multilib`](docs/05-applications/entertainment.md#steam).

### 4. Set up the shell and configuration

1. Install [Oh My Zsh](docs/04-terminal/zsh.md) and [Powerlevel10k](docs/04-terminal/powerlevel10k.md).
2. Back up your current files: `./scripts/backup-configs.sh`
3. Follow the [copy or symlink instructions](configs/README.md).
4. Enable the services you need:

```bash
sudo systemctl enable NetworkManager bluetooth sddm tuned
systemctl --user add-wants hyprland-session.target dms.service
```

5. Optionally add the [login theme](docs/06-login-screen/qylock.md), then reboot.

> These steps have not been tested end to end on a fresh system.

---

## Essential keys

`Super` is the Windows key. [See all keybindings](docs/03-hyprland-dms/keybindings.md).

| Keys | Action | Keys | Action |
|---|---|---|---|
| `Super+Return` | Kitty | `Super+Q` | Close window |
| `Super+Space` | Launcher | `Super+F` | Maximize |
| `Super+E` | Files | `Super+Shift+T` | Float |
| `Super+V` | Clipboard | `Super+1…9` | Workspaces |
| `Super+A` | Control center | `Super+Tab` | Overview |
| `Super+Y` | Wallpapers | `Super+S` | Scratchpad |
| `Super+L` | Lock | `Super+Shift+/` | Shortcut help |

---

## Applications

| Category | Applications | Guide |
|---|---|---|
| Terminals | Kitty, Ghostty | [Kitty](docs/04-terminal/kitty.md) |
| Browser and chat | Google Chrome, Discord | [Communication](docs/05-applications/communication.md) |
| Development | Git, GitHub CLI, GitHub Desktop, Antigravity, Claude Code, GCC, CMake, Ninja | [Development](docs/05-applications/development.md) |
| Music and games | Spotify, Steam | [Entertainment](docs/05-applications/entertainment.md) |
| Files and images | Dolphin, Gwenview | [Packages](docs/02-system-configuration/essential-packages.md) |
| Launchers | DMS Spotlight, Wofi (`Super+D`) | [Keybindings](docs/03-hyprland-dms/keybindings.md) |
| Backup | Timeshift | [Initial setup](docs/02-system-configuration/initial-setup.md) |

---

## Documentation

| Section | Pages |
|---|---|
| **Installation** | [ISO](docs/01-installation/iso-download.md) · [USB](docs/01-installation/usb-flashing.md) · [BIOS](docs/01-installation/bios-configuration.md) · [Partitioning](docs/01-installation/partitioning.md) · [Install](docs/01-installation/installation.md) |
| **System** | [Initial setup](docs/02-system-configuration/initial-setup.md) · [NVIDIA](docs/02-system-configuration/nvidia.md) · [Essential packages](docs/02-system-configuration/essential-packages.md) |
| **Hyprland and DMS** | [Hyprland](docs/03-hyprland-dms/hyprland.md) · [DMS](docs/03-hyprland-dms/dms-installation.md) · [Keybindings](docs/03-hyprland-dms/keybindings.md) · [Customization](docs/03-hyprland-dms/customization.md) · [Themes](docs/03-hyprland-dms/themes-wallpapers.md) |
| **Terminal** | [Kitty](docs/04-terminal/kitty.md) · [Zsh](docs/04-terminal/zsh.md) · [Powerlevel10k](docs/04-terminal/powerlevel10k.md) |
| **Applications** | [Development](docs/05-applications/development.md) · [Communication](docs/05-applications/communication.md) · [Entertainment](docs/05-applications/entertainment.md) |
| **Login screen** | [SDDM](docs/06-login-screen/sddm.md) · [Qylock](docs/06-login-screen/qylock.md) |
| **Help** | [Troubleshooting](docs/07-troubleshooting/common-issues.md) · [Label guide](docs/README.md) |

### Repository layout

```text
Arch-Hyprland-Setup/
├── README.md
├── LICENSE
├── THIRD_PARTY_LICENSES.md
├── docs/        guides, numbered in reading order
├── configs/     hypr, kitty, zsh, dms, environment.d
├── scripts/     install-packages.sh, backup-configs.sh
└── assets/      screenshots, diagrams
```

---

## Troubleshooting

| Symptom | Start here |
|---|---|
| No NVIDIA driver after reboot | [Reboot warning](docs/02-system-configuration/nvidia.md#reboot-warning) |
| Steam will not install | [Enable multilib](docs/07-troubleshooting/common-issues.md#steam-would-not-install) |
| 32-bit games fail | [Vulkan driver](docs/07-troubleshooting/common-issues.md#steam-has-no-matching-32-bit-vulkan-driver) |
| A menu flashes and closes | [Duplicate shortcuts](docs/07-troubleshooting/common-issues.md#shortcuts-registered-twice) |
| Boxes instead of icons | [Fonts](docs/07-troubleshooting/common-issues.md#icons-show-as-boxes) |
| Wrong lock screen | [Lock screen theme](docs/07-troubleshooting/common-issues.md#lock-screen-theme-does-not-appear) |

---

## Credits

Built on [Arch Linux](https://archlinux.org/) and the [Arch Wiki](https://wiki.archlinux.org/), [Hyprland](https://hypr.land/), [DMS / dux-shell](https://github.com/duxlabs-dev/dux-shell), [Quickshell](https://quickshell.org/), [matugen](https://github.com/InioX/matugen), [Kitty](https://sw.kovidgoyal.net/kitty/), [Oh My Zsh](https://ohmyz.sh/), [Powerlevel10k](https://github.com/romkatv/powerlevel10k) and [Qylock](https://github.com/Darkkal44/qylock) by Darkkal44.

## License

Original documentation, scripts and configuration are released under the [MIT License](LICENSE), © 2026 Samudra Kar.

Third-party software, generated configuration, themes and artwork keep their own licenses and attribution; see [third-party notices](THIRD_PARTY_LICENSES.md). Qylock is GPL-3.0 and is **not included**. Wallpapers are not included.
