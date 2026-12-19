# Troubleshooting and lessons learned

## Quick reference: graphics, boot and battery

| Problem | Diagnostic command | Likely action |
|---|---|---|
| `nouveau` loaded instead of `nvidia` | `lspci -k -s 01:00.0` | Look for a `/dev/null` override in `/etc/modprobe.d`, check the initramfs. [Details](../02-system-configuration/nvidia.md#remove-the-nouveau-override) |
| NVIDIA module missing | `modinfo nvidia` | Check that the driver package matches the running kernel (`uname -r`). [Details](../02-system-configuration/nvidia.md#install-the-driver) |
| Modules absent from the UKI | `sudo lsinitcpio /efi/EFI/Linux/arch-linux.efi \| grep nvidia` | Check `MODULES`, then `sudo mkinitcpio -P`. [Details](../02-system-configuration/nvidia.md#add-the-modules-to-the-initramfs) |
| `nvidia-smi` fails | `nvidia-smi` | Compare `pacman -Q nvidia-utils nvidia-open`; reboot after an upgrade |
| RTX 4050 never suspends | `cat /sys/bus/pci/devices/0000:01:00.0/power/{runtime_status,control}` | Find programs or services holding the GPU: `sudo fuser -v /dev/nvidia*`. [Details](../02-system-configuration/nvidia.md#runtime-power-management) |
| Renderer is Intel | `glxinfo -B` | Normal on hybrid graphics. Use `prime-run` for one program |
| Monitor rule ignored | `hyprctl monitors` | The panel may now be `eDP-2`. [Details](../02-system-configuration/nvidia.md#the-panel-changed-name) |
| Battery drains quickly | `tuned-adm active`, `upower -i "$(upower -e \| grep BAT \| head -n 1)"` | Check `energy-rate`, brightness, CPU, GPU and background programs. [Details](../02-system-configuration/power-management.md) |
| No conservation mode | `find /sys -name conservation_mode` | Nothing found: check that `ideapad_laptop` is loaded and your model is supported |

## Graphical failure after a driver change
1. Try a TTY with `Ctrl+Alt+F3` (this was not always reliable with `nouveau`).
2. If the new boot image is at fault, reboot into `arch-linux-previous.efi`. [Recovery guide](../02-system-configuration/nvidia.md#recovery-with-the-previous-boot-image).
3. The previous image shares your root filesystem. If the installed driver is at fault, use the steps under [what the fallback cannot do](../02-system-configuration/nvidia.md#what-the-fallback-cannot-do), or an Arch USB installer.

Do not delete the fallback image while troubleshooting.

## `nouveau` crashes with GSP errors
🟢 `nouveau_gem_object_del` warnings and `r535_gsp_*` calls in the kernel log. Replaced with NVIDIA's open modules. See [the original problem](../02-system-configuration/nvidia.md#the-original-problem).

**Lesson:** read the dependency and provider prompts before confirming an install. Steam pulled in `nvidia-utils`, which blacklists `nouveau` but installs no kernel driver.

## Steam would not install
🕘 **Recovered:** `pacman -S steam` was tried several times, with `-Syu`, `-Syy`, `pacman -Sl multilib | grep steam` and `pacman-conf --repo-list`, before it succeeded. The likely cause (inferred) was `multilib` not being enabled. See [Steam](../05-applications/entertainment.md#steam).

```bash
pacman-conf --repo-list        # must list multilib
sudo pacman -Syu
```

## Steam has no matching 32-bit Vulkan driver
🟢 `lib32-nvidia-utils` (32-bit NVIDIA Vulkan) is installed, but `lib32-vulkan-intel` is not. 32-bit Vulkan games running on the Intel GPU may fail.

🧪 **Untested**
```bash
sudo pacman -S lib32-vulkan-intel
```
Rollback: `sudo pacman -Rns lib32-vulkan-intel`

## Shortcuts registered twice
🟢 `Super+Space`, `Super+V`, `Super+X` and `Super+Q` are bound in both `binds.lua` and `binds-user.lua`.

Hyprland runs every matching binding, so a toggle may open and close at once, and `Super+Q` may close two windows. These effects have not been tested here.

🧪 **Untested fix:** in `binds-user.lua`, add before your bindings:
```lua
hl.unbind("SUPER + Space")
hl.unbind("SUPER + V")
hl.unbind("SUPER + X")
hl.unbind("SUPER + Q")
```
Verify with `hyprctl binds`. Roll back by deleting the lines.

## Icons show as boxes
No Nerd Font is installed. See [Powerlevel10k](../04-terminal/powerlevel10k.md#fonts).

## Lock screen theme does not appear
`Super+L` uses the DMS lock screen. See [Qylock](../06-login-screen/qylock.md).

## Guides say `dms-shell` but pacman shows `dux-shell`
`dux-shell` replaces `dms-shell`. The command is still `dms`.

## Collecting information
```bash
journalctl -b -p err
systemctl --user status dms
hyprctl configerrors
```
Review output for hardware addresses and personal data before sharing it.

## Dolphin "Open with" list is empty
🟢 `dms doctor` reports that `hyprland-applications.menu` is missing. See <https://duxlabs.dev/docs/dms/cli-doctor#xdg-menu-prefix>. No fix has been tested here.
