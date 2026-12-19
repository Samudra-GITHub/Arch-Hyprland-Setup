# Partitioning for dual boot

| | |
|---|---|
| **What** | Dividing disks so both systems have their own space. |
| **Why** | Keeps Windows intact next to Linux. |
| **Needs** | A backup, a bootable USB and free space. |

## Current layout
🟢 **Verified**

| Disk | Contents |
|---|---|
| Windows NVMe drive | Its own EFI partition and Windows (NTFS) |
| Linux NVMe drive | Its own EFI partition (mounted at `/efi`), an ext4 root and an NTFS partition |

Linux and Windows each have **their own EFI partition on separate disks**.

```bash
lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINTS,MODEL
```

Device numbers (`nvme0n1`, `nvme1n1`) can differ between machines and boots. Identify disks by model and size.

## Preparing Windows
> 📘 **General — unverified historical information.** How space was originally freed is not recorded.

1. Back up your data and save the BitLocker recovery key.
2. In **Disk Management**, shrink a volume to leave unallocated space large enough for Linux and your applications.
3. Disable Fast Startup.

## Creating the Linux partitions
> 📘 **General.** These commands destroy data on the partition you name. No script in this repository runs them.

```bash
lsblk -o NAME,SIZE,FSTYPE,MODEL      # check three times
cfdisk /dev/nvmeXn1                  # create an "EFI System" and a "Linux filesystem" partition
mkfs.fat -F 32 /dev/nvmeXn1pA        # ONLY the new EFI partition
mkfs.ext4 /dev/nvmeXn1pB             # ONLY the new root partition
mount /dev/nvmeXn1pB /mnt
mount --mkdir /dev/nvmeXn1pA /mnt/efi
```

## Common errors
| Problem | Fix |
|---|---|
| Windows cannot shrink far enough | Temporarily disable hibernation and the page file. |
| Linux mounts NTFS read-only | Windows was hibernated; shut it down fully. |

## Rollback
Before formatting, you can quit `cfdisk` without writing. After formatting, the old data is not recoverable by normal means: restore from backup.

## Verify
```bash
lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINTS,MODEL
```
Check that Windows partitions are unchanged and the new partitions are mounted where expected. Then boot Windows once.
