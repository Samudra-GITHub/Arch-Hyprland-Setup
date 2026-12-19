# Music and games

| | |
|---|---|
| **What** | Music streaming and games. |
| **Why** | Official clients from the Arch repositories. |
| **Needs** | Accounts, internet; `multilib` for Steam. |

## Spotify
🕘 **Recovered:** installed with `yay`; the package comes from `extra`.
```bash
sudo pacman -S spotify-launcher
```
The first launch downloads Spotify itself.

## Steam
**Prerequisite:** the `multilib` repository (32-bit libraries). In `/etc/pacman.conf`:
```ini
[multilib]
Include = /etc/pacman.d/mirrorlist
```
Then:
```bash
sudo pacman -Syu
sudo pacman -S steam
```

When pacman asks for a Vulkan provider, pick the one for your GPU. For this laptop 🧪 `lib32-vulkan-intel` is the suggested choice. See the [known issue](../07-troubleshooting/common-issues.md#steam-has-no-matching-32-bit-vulkan-driver).

## Verify
```bash
pacman-conf --repo-list
pacman -Q steam spotify-launcher
```

## Common errors
| Problem | Fix |
|---|---|
| `target not found: steam` | Enable `multilib`, then `sudo pacman -Syu`. |

## Rollback
```bash
sudo pacman -Rns steam spotify-launcher
```
Game files under your home folder are not removed. A removal simulation shows that this also removes `lib32-nvidia-utils`, but **not** `nvidia-utils`, so the [`nouveau` blacklist](../02-system-configuration/nvidia.md#remove-the-nouveau-override) stays.
