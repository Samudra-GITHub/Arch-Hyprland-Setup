# BIOS configuration (Lenovo LOQ 15IRX9)

| | |
|---|---|
| **What** | Firmware settings that control how the laptop boots. |
| **Needs** | Access to Windows and the BitLocker recovery key. |

## Current state
🟢 **Verified**

| Item | Value |
|---|---|
| Model | LOQ 15IRX9 (`83DV`) |
| Boot mode | UEFI |

```bash
cat /sys/class/dmi/id/product_version
bootctl status
```

## Changes before installing
> 📘 **General — unverified historical information.** It is not recorded which settings were changed by hand.

1. In Windows, **save your BitLocker recovery key** and turn off Fast Startup.
2. Enter setup with **F2** at power-on (**F12** opens the boot menu).
3. Disable **Secure Boot**. The stock Arch ISO does not boot with it enabled.
4. Leave the other settings alone unless the installer cannot see your drives or graphics.

**Why:** Secure Boot blocks unsigned boot files. Fast Startup leaves NTFS partitions in a half-hibernated state.

## Common errors
| Problem | Fix |
|---|---|
| Windows asks for a BitLocker key | Enter the saved key. |
| Installer shows no NVMe drive | Check the storage controller mode. Changing it can stop Windows from booting, so read Lenovo's guidance first. |

## Rollback
Return each changed setting to its old value. Write the old values down before changing them.

## Verify
After booting Linux, run the two commands under [Current state](#current-state).
