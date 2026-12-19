# Troubleshooting and lessons learned

## NVIDIA GPU has no driver after reboot
🟢 Cause identified; symptom **predicted, not yet observed**. `nvidia-utils`, pulled in by Steam, blacklists `nouveau`. See [NVIDIA](../02-system-configuration/nvidia.md#reboot-warning).

**Lesson:** read the dependency and provider prompts before confirming an install.

## Steam would not install
🕘 **Recovered:** `pacman -S steam` was tried several times, with `-Syu`, `-Syy`, `pacman -Sl multilib | grep steam` and `pacman-conf --repo-list`, before it succeeded. The likely cause (inferred) was `multilib` not being enabled. See [Steam](../05-applications/entertainment.md#steam).

```bash
pacman-conf --repo-list        # must list multilib
sudo pacman -Syu
```

## Steam has no matching 32-bit Vulkan driver
🟢 `lib32-nvidia-utils` is installed, but `lib32-vulkan-intel` and `lib32-vulkan-nouveau` are not. 32-bit Vulkan games may fail.

🧪 **Untested**
```bash
sudo pacman -S lib32-vulkan-intel lib32-vulkan-nouveau
```
Rollback: `sudo pacman -Rns lib32-vulkan-intel lib32-vulkan-nouveau`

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
