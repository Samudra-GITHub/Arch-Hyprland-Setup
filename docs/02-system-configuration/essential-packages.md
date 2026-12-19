# Essential packages

| | |
|---|---|
| **Why** | Listing explicit packages makes the setup reproducible. |
| **What** | The software this desktop is built from. |
| **Needs** | `sudo` access and internet; `multilib` for Steam. |

🟢 **Verified:** explicitly installed packages, grouped by purpose.

## Official repositories

| Group | Packages |
|---|---|
| Base | `base base-devel linux linux-firmware intel-ucode mkinitcpio sudo efibootmgr` |
| Network and Bluetooth | `networkmanager network-manager-applet wpa_supplicant bluez bluez-utils` |
| Audio | `pipewire pipewire-alsa pipewire-jack pipewire-pulse wireplumber libpulse sof-firmware gst-plugin-pipewire` |
| Desktop | `hyprland uwsm sddm dux-shell quickshell matugen wofi dunst dolphin gwenview grim slurp accountsservice polkit-kde-agent xdg-desktop-portal-hyprland xdg-desktop-portal-gtk qt5-wayland qt6-wayland` |
| Terminal | `kitty ghostty zsh fzf jq nano vim htop wget` |
| Development | `git github-cli gcc make cmake ninja cli11 vulkan-headers` |
| Power and disk | `tuned tuned-ppd smartmontools timeshift` |
| NVIDIA | `nvidia-open nvidia-prime` ([guide](nvidia.md), not installed by the script) |
| Graphics tools | `mesa-utils` |
| Apps | `discord spotify-launcher steam` |
| Media codecs | `gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly` |
| Graphics and video | `intel-media-driver vulkan-intel vulkan-nouveau vulkan-radeon libva-intel-driver libvpl vpl-gpu-rt xf86-video-amdgpu xf86-video-ati xf86-video-nouveau` |
| Utilities | `xdg-utils` |

The AMD and `xf86-video-*` packages came with the original install. This laptop has no AMD GPU, and the install script leaves them out.

## AUR
AUR packages are community build recipes, not official packages. Read the `PKGBUILD` before building.

| Package | Purpose |
|---|---|
| `yay` | AUR helper |
| `google-chrome` | Browser |
| `github-desktop-bin` | GitHub client |
| `dux-qt-runtime` | Qt runtime built locally during DMS setup |

## Installing yay
🕘 **Recovered:** the log shows `git base-devel` installed, `go` added as a build dependency, and `yay` installed from a package built in `~/yay`. The standard commands for this are:

```bash
sudo pacman -S --needed git base-devel
git clone https://aur.archlinux.org/yay.git
cd yay
makepkg -si          # never run makepkg with sudo
```

## Verify
```bash
pacman -Qqen    # explicit official packages
pacman -Qqem    # foreign (AUR) packages
```

## Common errors
| Problem | Fix |
|---|---|
| `makepkg` refuses to run | Run it as your normal user. |
| AUR build fails after an upgrade | Run `yay -Syu`, then rebuild the package. |

## Rollback
`sudo pacman -Rns <package>` removes a package and unused dependencies. Review the list before confirming.
