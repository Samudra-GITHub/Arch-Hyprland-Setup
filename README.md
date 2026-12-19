<div align="center">

<img src="assets/banner.svg" alt="Arch Linux, Hyprland and Dank Material Shell on a Lenovo LOQ 15IRX9" width="100%">

<br>

![Arch Linux](https://img.shields.io/badge/Arch_Linux-rolling-1793D1?style=for-the-badge&logo=archlinux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-0.57.2-58E1FF?style=for-the-badge&logo=hyprland&logoColor=black)
![DMS](https://img.shields.io/badge/DMS-2.2.0-D0BCFF?style=for-the-badge)
![Shell](https://img.shields.io/badge/Zsh-Powerlevel10k-4EAA25?style=for-the-badge&logo=zsh&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-F2C94C?style=for-the-badge)

**A keyboard-driven, Material-styled Wayland desktop, with every config file and every step written down.**

[**Screenshots**](#screenshots) &nbsp;•&nbsp;
[**Features**](#features) &nbsp;•&nbsp;
[**Install**](#installation) &nbsp;•&nbsp;
[**Keys**](#essential-keys) &nbsp;•&nbsp;
[**Docs**](#documentation) &nbsp;•&nbsp;
[**Help**](#troubleshooting)

</div>

<br>

> [!IMPORTANT]
> **NVIDIA users, read this first.** On this machine `nouveau` crashed, and it was replaced with `nvidia-open`. Installing Steam alone adds a `nouveau` blacklist without a kernel driver. Make a fallback boot image before changing drivers: see [NVIDIA recovery and hybrid graphics](docs/02-system-configuration/nvidia.md).

---

## Screenshots

<div align="center">

<img src="assets/screenshots/desktop.png" alt="Desktop with the DMS top bar and dock" width="100%">

<sub><b>The desktop:</b> DMS top bar and dock</sub>

<br><br>

<table>
  <tr>
    <td width="50%"><img src="assets/screenshots/launcher.png" alt="DMS launcher listing applications"></td>
    <td width="50%"><img src="assets/screenshots/terminal.png" alt="Two Kitty terminals tiled side by side"></td>
  </tr>
  <tr>
    <td align="center"><sub><b>Launcher:</b> <kbd>Super</kbd> + <kbd>Space</kbd></sub></td>
    <td align="center"><sub><b>Tiling:</b> Kitty windows side by side</sub></td>
  </tr>
</table>

<sub>Captured with a plain gradient wallpaper made for these images, so the colors differ from the everyday desktop.</sub>

</div>

---

## About

This repository records a real, working setup: **vanilla Arch Linux** dual-booting with Windows, running **Hyprland** with **Dank Material Shell (DMS)**. It holds the configuration files, two cautious helper scripts and step-by-step guides for readers who know basic Linux but may be new to Arch or Hyprland.

## Features

<table>
  <tr>
    <td width="33%" valign="top">
      <p align="center"><img src="assets/icons/colors.svg" alt="" width="44"></p>
      <h3 align="center">Matching colors</h3>
      <p align="center">matugen derives the border and shell palette from the wallpaper.</p>
    </td>
    <td width="33%" valign="top">
      <p align="center"><img src="assets/icons/bar.svg" alt="" width="44"></p>
      <h3 align="center">Informative bar</h3>
      <p align="center">Workspaces, window title, media, clock, weather, CPU, memory, tray and battery.</p>
    </td>
    <td width="33%" valign="top">
      <p align="center"><img src="assets/icons/dock.svg" alt="" width="44"></p>
      <h3 align="center">Smart dock</h3>
      <p align="center">Compact, hides itself when needed, with a launcher and running apps.</p>
    </td>
  </tr>
  <tr>
    <td width="33%" valign="top">
      <p align="center"><img src="assets/icons/launcher.svg" alt="" width="44"></p>
      <h3 align="center">One launcher</h3>
      <p align="center">Apps and files on <kbd>Super</kbd> + <kbd>Space</kbd>, clipboard history on <kbd>Super</kbd> + <kbd>V</kbd>.</p>
    </td>
    <td width="33%" valign="top">
      <p align="center"><img src="assets/icons/tiling.svg" alt="" width="44"></p>
      <h3 align="center">Airy tiling</h3>
      <p align="center">4 px gaps, 16 px rounded corners, blur and Bézier animations.</p>
    </td>
    <td width="33%" valign="top">
      <p align="center"><img src="assets/icons/shell.svg" alt="" width="44"></p>
      <h3 align="center">Comfortable shell</h3>
      <p align="center">Translucent Kitty with Zsh, Oh My Zsh and Powerlevel10k.</p>
    </td>
  </tr>
</table>

> [!NOTE]
> Some shortcuts, including the launcher and clipboard, are currently [registered twice](docs/07-troubleshooting/common-issues.md#shortcuts-registered-twice).

### How it fits together

**Hyprland** tiles and animates the windows. **DMS** supplies the shell around them, so there is one thing to configure instead of a stack of separate tools.

```mermaid
flowchart LR
    A([SDDM login]) --> B([Hyprland<br/>Lua config])
    B --> C([DMS / dux-shell])
    B --> D([Kitty · Chrome · Dolphin])
    C --> E[Bar and dock]
    C --> F[Launcher and clipboard]
    C --> G[Notifications and lock]
    C --> H[matugen colors]
```

> [!TIP]
> DMS is installed as the `dux-shell` package, which replaces `dms-shell`. The command is still `dms`.

---

## Hardware

<div align="center">

| Component | Details |
|---|---|
| **Laptop** | Lenovo LOQ 15IRX9 (`83DV`) |
| **CPU** | Intel Core i5-13450HX (16 threads) |
| **Graphics** | Intel UHD + NVIDIA GeForce RTX 4050 Mobile (hybrid), `nvidia-open` 620.85.02 |
| **Memory** | 23 GiB usable |
| **Display** | 1920×1080 at 144 Hz |
| **Linux disk** | WD Blue SN580 500 GB NVMe |
| **Windows disk** | SK Hynix 512 GB NVMe |
| **Boot** | UEFI, systemd-boot with unified kernel image |

</div>

On other hardware, review the monitor file and the Intel and NVIDIA packages.

---

## Installation

> [!CAUTION]
> Partitioning can destroy data. Back up first and save your BitLocker recovery key. No script here partitions disks or changes boot settings.

### Step 1: Install Arch Linux

| # | Guide | What you do |
|:---:|---|---|
| 1 | [**Download the ISO**](docs/01-installation/iso-download.md) | Get the image and verify it |
| 2 | [**Flash a USB drive**](docs/01-installation/usb-flashing.md) | Make it bootable |
| 3 | [**Set up the BIOS**](docs/01-installation/bios-configuration.md) | Prepare the firmware |
| 4 | [**Partition for dual boot**](docs/01-installation/partitioning.md) | Make room beside Windows |
| 5 | [**Install Arch**](docs/01-installation/installation.md) | Base system, boot loader, desktop |
| 6 | [**First boot**](docs/02-system-configuration/initial-setup.md) | Update and enable services |

### Step 2: Get this repository

```bash
sudo pacman -S --needed git
git clone https://github.com/Samudra-GITHub/Arch-Hyprland-Setup.git
cd Arch-Hyprland-Setup
```

### Step 3: Install the packages

```bash
./scripts/install-packages.sh              # report only, changes nothing
./scripts/install-packages.sh --install    # official repositories
./scripts/install-packages.sh --aur        # AUR packages, needs yay
```

Add `--hardware` for the Intel-specific packages. See how to [install yay](docs/02-system-configuration/essential-packages.md#installing-yay) and [enable `multilib` for Steam](docs/05-applications/entertainment.md#steam).

The script does **not** install the NVIDIA driver. Follow the [NVIDIA guide](docs/02-system-configuration/nvidia.md) for that, and [power management](docs/02-system-configuration/power-management.md) for battery settings.

### Step 4: Apply the configuration

1. Install [Oh My Zsh](docs/04-terminal/zsh.md) and [Powerlevel10k](docs/04-terminal/powerlevel10k.md).
2. Back up your current files: `./scripts/backup-configs.sh`
3. Follow the [copy or symlink instructions](configs/README.md).
4. Enable the services:

```bash
sudo systemctl enable NetworkManager bluetooth sddm tuned
systemctl --user add-wants hyprland-session.target dms.service
```

5. Optionally add the [login theme](docs/06-login-screen/qylock.md), then reboot.

> [!IMPORTANT]
> These steps have not been tested end to end on a fresh system.

---

## Essential keys

<kbd>Super</kbd> is the Windows key. The [full list is here](docs/03-hyprland-dms/keybindings.md).

<div align="center">

| Open | Keys | Manage | Keys |
|---|---|---|---|
| Terminal | <kbd>Super</kbd> + <kbd>Return</kbd> | Close window | <kbd>Super</kbd> + <kbd>Q</kbd> |
| Launcher | <kbd>Super</kbd> + <kbd>Space</kbd> | Maximize | <kbd>Super</kbd> + <kbd>F</kbd> |
| Files | <kbd>Super</kbd> + <kbd>E</kbd> | Float | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>T</kbd> |
| Clipboard | <kbd>Super</kbd> + <kbd>V</kbd> | Workspace 1 to 9 | <kbd>Super</kbd> + <kbd>1…9</kbd> |
| Control center | <kbd>Super</kbd> + <kbd>A</kbd> | Overview | <kbd>Super</kbd> + <kbd>Tab</kbd> |
| Wallpapers | <kbd>Super</kbd> + <kbd>Y</kbd> | Scratchpad | <kbd>Super</kbd> + <kbd>S</kbd> |
| Lock screen | <kbd>Super</kbd> + <kbd>L</kbd> | Shortcut help | <kbd>Super</kbd> + <kbd>Shift</kbd> + <kbd>/</kbd> |

</div>

---

## Applications

| Category | Applications | Guide |
|---|---|---|
| Terminals | Kitty, Ghostty | [Kitty](docs/04-terminal/kitty.md) |
| Browser and chat | Google Chrome, Discord | [Communication](docs/05-applications/communication.md) |
| Development | Git, GitHub CLI, GitHub Desktop, Antigravity, Claude Code, GCC, CMake, Ninja | [Development](docs/05-applications/development.md) |
| Music and games | Spotify, Steam | [Entertainment](docs/05-applications/entertainment.md) |
| Files and images | Dolphin, Gwenview | [Packages](docs/02-system-configuration/essential-packages.md) |
| Launchers | DMS Spotlight, Wofi (<kbd>Super</kbd> + <kbd>D</kbd>) | [Keybindings](docs/03-hyprland-dms/keybindings.md) |
| Backup | Timeshift | [Initial setup](docs/02-system-configuration/initial-setup.md) |

---

## Documentation

<table>
  <tr>
    <td width="33%" valign="top">
      <b>Installation</b><br><br>
      <a href="docs/01-installation/iso-download.md">ISO download</a><br>
      <a href="docs/01-installation/usb-flashing.md">USB flashing</a><br>
      <a href="docs/01-installation/bios-configuration.md">BIOS</a><br>
      <a href="docs/01-installation/partitioning.md">Partitioning</a><br>
      <a href="docs/01-installation/installation.md">Installing Arch</a>
    </td>
    <td width="33%" valign="top">
      <b>System</b><br><br>
      <a href="docs/02-system-configuration/initial-setup.md">Initial setup</a><br>
      <a href="docs/02-system-configuration/nvidia.md">NVIDIA and hybrid graphics</a><br>
      <a href="docs/02-system-configuration/power-management.md">Power and battery</a><br>
      <a href="docs/02-system-configuration/essential-packages.md">Essential packages</a>
    </td>
    <td width="33%" valign="top">
      <b>Hyprland and DMS</b><br><br>
      <a href="docs/03-hyprland-dms/hyprland.md">Hyprland</a><br>
      <a href="docs/03-hyprland-dms/dms-installation.md">DMS setup</a><br>
      <a href="docs/03-hyprland-dms/keybindings.md">Keybindings</a><br>
      <a href="docs/03-hyprland-dms/customization.md">Customization</a><br>
      <a href="docs/03-hyprland-dms/themes-wallpapers.md">Themes and wallpapers</a>
    </td>
  </tr>
  <tr>
    <td width="33%" valign="top">
      <b>Terminal</b><br><br>
      <a href="docs/04-terminal/kitty.md">Kitty</a><br>
      <a href="docs/04-terminal/zsh.md">Zsh</a><br>
      <a href="docs/04-terminal/powerlevel10k.md">Powerlevel10k</a>
    </td>
    <td width="33%" valign="top">
      <b>Applications</b><br><br>
      <a href="docs/05-applications/development.md">Development</a><br>
      <a href="docs/05-applications/communication.md">Communication</a><br>
      <a href="docs/05-applications/entertainment.md">Entertainment</a>
    </td>
    <td width="33%" valign="top">
      <b>Login and help</b><br><br>
      <a href="docs/06-login-screen/sddm.md">SDDM</a><br>
      <a href="docs/06-login-screen/qylock.md">Qylock themes</a><br>
      <a href="docs/07-troubleshooting/common-issues.md">Troubleshooting</a><br>
      <a href="docs/README.md">Documentation index</a>
    </td>
  </tr>
</table>

### How far to trust each page

Every guide says where its information comes from.

| Label | Meaning |
|---|---|
| 🟢 **Verified** | Read from the running machine (snapshot: 2026-12-19) |
| 🗒️ **Reported** | Seen by the owner while troubleshooting; not re-checked |
| 🕘 **Recovered** | Reconstructed from package logs, shell history or file times |
| 📘 **General** | General guidance, not a record of what was done here |
| 🧪 **Untested** | Suggested, never run on this machine |

<details>
<summary><b>Repository layout</b></summary>

```text
Arch-Hyprland-Setup/
├── README.md
├── LICENSE
├── THIRD_PARTY_LICENSES.md
├── docs/        guides, numbered in reading order
├── configs/     hypr, kitty, zsh, dms, environment.d
├── scripts/     install-packages.sh, backup-configs.sh
└── assets/      banner, screenshots, diagrams
```

</details>

---

## Troubleshooting

| Symptom | Start here |
|---|---|
| `nouveau` crashes or GSP errors | [NVIDIA recovery](docs/02-system-configuration/nvidia.md#the-original-problem) |
| No graphical desktop after a driver change | [Boot recovery](docs/07-troubleshooting/common-issues.md#graphical-failure-after-a-driver-change) |
| Wrong GPU, no GPU sleep, battery drain | [Quick reference](docs/07-troubleshooting/common-issues.md#quick-reference-graphics-boot-and-battery) |
| Steam will not install | [Enable multilib](docs/07-troubleshooting/common-issues.md#steam-would-not-install) |
| 32-bit games fail | [Vulkan driver](docs/07-troubleshooting/common-issues.md#steam-has-no-matching-32-bit-vulkan-driver) |
| A menu flashes and closes | [Duplicate shortcuts](docs/07-troubleshooting/common-issues.md#shortcuts-registered-twice) |
| Boxes instead of icons | [Fonts](docs/07-troubleshooting/common-issues.md#icons-show-as-boxes) |
| Wrong lock screen | [Lock screen theme](docs/07-troubleshooting/common-issues.md#lock-screen-theme-does-not-appear) |

---

## Credits

Built on [Arch Linux](https://archlinux.org/) and the [Arch Wiki](https://wiki.archlinux.org/), [Hyprland](https://hypr.land/), [DMS / dux-shell](https://github.com/duxlabs-dev/dux-shell), [Quickshell](https://quickshell.org/), [matugen](https://github.com/InioX/matugen), [Kitty](https://sw.kovidgoyal.net/kitty/), [Oh My Zsh](https://ohmyz.sh/), [Powerlevel10k](https://github.com/romkatv/powerlevel10k) and [Qylock](https://github.com/Darkkal44/qylock) by Darkkal44.

## License

Original documentation, scripts, artwork and configuration are released under the [MIT License](LICENSE), © 2026 Samudra Kar.

Third-party software, generated configuration and themes keep their own licenses and attribution; see [third-party notices](THIRD_PARTY_LICENSES.md). Qylock is GPL-3.0 and is **not included**. Desktop wallpapers are not included.

<div align="center">

<br>

[⬆ Back to top](#top)

</div>
