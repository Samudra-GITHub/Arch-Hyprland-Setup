# First boot and initial setup

| | |
|---|---|
| **What** | Updates, services and a snapshot tool after first boot. |
| **Why** | A current, recoverable base before customizing. |
| **Needs** | A bootable install, internet, `sudo` access. |

## Current state
🟢 **Verified**

| Item | Value |
|---|---|
| Kernel | `7.3.9-arch1-1` |
| Locale / keymap | `en_US.UTF-8` / `us` |
| Hardware clock | UTC |
| System services | `NetworkManager`, `bluetooth`, `sddm`, `tuned`, `systemd-timesyncd`, `fstrim.timer`, [`lenovo-conservation`](power-management.md#lenovo-conservation-mode) |
| User services | `dms`, `pipewire`, `pipewire-pulse`, `wireplumber` |
| Login shell | `/usr/bin/zsh` |

## Steps
🕘 **Recovered:** the first actions after booting were full upgrades and installing Timeshift.

```bash
sudo pacman -Syu
sudo pacman -S timeshift
```

Use `pacman -Syu` for upgrades. Arch does not support partial upgrades.

🧪 **Untested:** configure Timeshift and create a snapshot before making risky changes.

```bash
sudo timeshift --create --comments "before changes" --rsync
```

Choose a destination with enough free space. A snapshot on the same disk does not protect against disk failure.

## Verify
```bash
systemctl --failed
systemctl --user --failed
timedatectl
localectl
```
Both `--failed` lists were empty when checked.

## Common errors
| Problem | Fix |
|---|---|
| `failed to synchronize all databases` | Check the network, then retry `sudo pacman -Syu`. |
| Signature errors | `sudo pacman -Sy archlinux-keyring && sudo pacman -Su` |

## Rollback
Disable a service with `sudo systemctl disable --now <name>`. Restoring a Timeshift snapshot requires that one was created first.
