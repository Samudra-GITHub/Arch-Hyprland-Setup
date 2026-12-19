# Creating the bootable USB

| | |
|---|---|
| **Why** | The firmware cannot boot an ISO file stored on your disk. |

> 📘 **General — unverified historical information.** The flashing tool originally used is unknown.

**What it does:** writes the ISO to a USB drive so the laptop can boot from it.

## Prerequisites
- A [verified ISO](iso-download.md) and a USB drive whose contents you can lose.

## Option A: Ventoy or Rufus (from Windows)
- **Rufus:** select the ISO and the USB drive, then write in **DD image** mode.
- **Ventoy:** install Ventoy on the USB drive, then copy the ISO onto it.

## Option B: `dd` (from Linux)

> ⚠️ `dd` erases the target without asking. A wrong device name can destroy Windows or Linux.

```bash
lsblk -o NAME,SIZE,MODEL,TRAN          # find the drive whose TRAN is "usb"
sudo umount /dev/sdX?*                 # replace sdX
sudo dd if=archlinux-x86_64.iso of=/dev/sdX bs=4M status=progress conv=fsync oflag=direct
```

Use the whole drive (`/dev/sdX`), not a partition (`/dev/sdX1`).

## Verify
Boot from the drive using the [boot menu](bios-configuration.md). You should reach the Arch live prompt.

## Common errors
| Problem | Fix |
|---|---|
| USB not in boot menu | Rewrite in DD mode; try another port. |
| `Security violation` | Disable Secure Boot. |

## Rollback
Reformat the USB drive to reuse it.
