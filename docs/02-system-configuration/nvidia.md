# Hybrid graphics (Intel + NVIDIA)

| | |
|---|---|
| **What** | Driver setup for the Intel and NVIDIA GPUs. |
| **Why** | The NVIDIA GPU needs a kernel driver to be usable. |
| **Needs** | A current system and a way to reach a TTY or USB installer. |

The Intel GPU is the low-power one; the RTX 4050 handles demanding work.

## State observed on 2026-12-19
🟢 **Verified**

| GPU | Kernel driver in use |
|---|---|
| Intel UHD (`00:02.0`) | `i915` |
| NVIDIA RTX 4050 Mobile (`01:00.0`) | `nouveau` |

No proprietary or open NVIDIA **kernel** driver is installed. `nouveau` is the open-source driver from the Linux kernel and Mesa.

```bash
lspci -k | grep -A3 -E 'VGA|3D'
```

## Reboot warning
🟢 **Verified facts**
- The observed boot started at 09:22.
- Installing Steam at 10:01 also installed `nvidia-utils` and `lib32-nvidia-utils`.
- `nvidia-utils` ships `/usr/lib/modprobe.d/nvidia-utils.conf`, which blacklists `nouveau`.
- The boot image was rebuilt in the same transaction.

**Expected, not yet observed:** after the next reboot `nouveau` will not load automatically, and the RTX 4050 will have no driver. The built-in screen should still work through Intel. Outputs wired to the NVIDIA GPU may not.

After rebooting, check:

```bash
lspci -k -s 01:00.0
```

### 🧪 Untested: keep using nouveau
A file of the same name in `/etc/modprobe.d` overrides the packaged one.

```bash
sudo ln -s /dev/null /etc/modprobe.d/nvidia-utils.conf
sudo mkinitcpio -P
```

Rollback:

```bash
sudo rm /etc/modprobe.d/nvidia-utils.conf
sudo mkinitcpio -P
```

## 🧪 Optional and untested: NVIDIA's driver
Choose this **instead of** the override above. It has not been run on this machine. Read the [Arch wiki NVIDIA page](https://wiki.archlinux.org/title/NVIDIA) first, create a backup, and keep a USB installer nearby. The wiki could not be read during this repository's audit, so these steps are **not checked against it**. Only the package names and dependencies were checked (`pacman -Si`).

```bash
sudo pacman -Syu nvidia-open nvidia-prime
sudo reboot
```

Verify:

```bash
lspci -k -s 01:00.0      # expect: nvidia
nvidia-smi
prime-run glxinfo | grep 'renderer string'   # glxinfo is in mesa-utils
```

Rollback (from a TTY if the desktop fails):

```bash
sudo pacman -Rns nvidia-open nvidia-prime
sudo mkinitcpio -P
```

Removing the driver leaves `nvidia-utils`, because other installed packages still require it, so the blacklist stays. Apply the override above to get `nouveau` back.

## Common errors
| Problem | Fix |
|---|---|
| Black screen after driver change | Switch to a TTY with `Ctrl+Alt+F3` and roll back. |
| 32-bit games fail to start | See [troubleshooting](../07-troubleshooting/common-issues.md#steam-has-no-matching-32-bit-vulkan-driver). |
