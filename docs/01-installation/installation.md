# Installing Arch Linux

| | |
|---|---|
| **What** | Installing the base system, boot loader and desktop packages. |
| **Why** | Arch installs only what you select. |
| **Needs** | Bootable USB, prepared space, internet. |

## What was installed
🕘 **Recovered** from `/var/log/pacman.log` (2026-12-18). The installer ran `pacman -r /mnt` in these batches:

| Order | Packages | Purpose |
|---|---|---|
| 1 | `base sudo linux-firmware mkinitcpio linux intel-ucode` | Base system and CPU microcode |
| 2 | `efibootmgr` | Firmware boot entries |
| 3 | `networkmanager wpa_supplicant network-manager-applet` | Networking |
| 4 | `bluez bluez-utils` | Bluetooth |
| 5 | `sof-firmware` | Audio firmware |
| 6 | `pipewire` and its ALSA, JACK and Pulse parts | Audio |
| 7 | `tuned tuned-ppd` | Power profiles |
| 8 | `mesa` and video drivers | Graphics |
| 9 | `nano vim openssh htop wget smartmontools xdg-utils` | Basic tools |
| 10 | `hyprland dunst kitty uwsm dolphin wofi` and portal/Qt packages | Desktop |
| 11 | `sddm` | Login manager |

This pattern resembles the `archinstall` guided installer with its Hyprland profile. That is an **inference**: no installer log was found.

## Boot setup
🟢 **Verified**

- Boot loader: **systemd-boot**.
- Kernel: a **unified kernel image** (kernel, initramfs and command line in one EFI file) at `/efi/EFI/Linux/arch-linux.efi`, as set in `/etc/mkinitcpio.d/linux.preset`.
- Kernel options (`/etc/kernel/cmdline`): `root=PARTUUID=<your-uuid> rw rootfstype=ext4`
- Firmware entries: `Linux Boot Manager` (first) and `Windows Boot Manager`.
- A second image, `arch-linux-previous.efi`, is a manual copy kept for [recovery](../02-system-configuration/nvidia.md#recovery-with-the-previous-boot-image).

## How to reproduce
> 📘 **General — unverified historical information.**

1. Boot the USB and connect to the network (`iwctl` for Wi-Fi).
2. Run `archinstall`.
3. Choose: your **new Linux partitions only**, `systemd-boot` with unified kernel image, Hyprland profile, SDDM, PipeWire, NetworkManager.
4. Review the disk summary before confirming. Make sure no Windows partition will be formatted.

See the [installation guide](https://wiki.archlinux.org/title/Installation_guide) for the manual method.

## Verify
```bash
cat /etc/os-release
bootctl status
efibootmgr
systemctl --failed
```

`efibootmgr` output includes network adapter addresses; do not paste it publicly.

## Common errors
| Problem | Fix |
|---|---|
| Laptop boots straight to Windows | Choose `Linux Boot Manager` with F12, then fix the firmware boot order. |
| No network after first boot | `systemctl enable --now NetworkManager` |

## Rollback
Windows has its own disk and EFI partition. Selecting `Windows Boot Manager` in the F12 menu boots it regardless of the Linux install.
