# Downloading and verifying the Arch ISO

> 📘 **General — unverified historical information.** No record shows which ISO was downloaded or whether it was verified.
>
> 🟢 **Verified:** the installed system is vanilla **Arch Linux** (rolling), with the `core`, `extra` and `multilib` repositories. No evidence of a CachyOS installation was found in the checked records.

**What it is:** the ISO is a bootable live system used to install Arch.
**Why Arch:** it is rolling-release and starts minimal, so you choose each component.

## Prerequisites
- About 2 GB of free space and a USB drive of 4 GB or more.
- A backup of anything you cannot afford to lose.

## Steps
1. Download the ISO and its `.sig` file from <https://archlinux.org/download/>. Take `b2sums.txt` from the same page.
2. Put the files in one empty folder and check them:

```bash
b2sum -c b2sums.txt --ignore-missing     # integrity
gpg --auto-key-locate clear,wkd -v --locate-external-key pierre@archlinux.org
gpg --verify archlinux-*.iso.sig         # authenticity
```

Compare the key fingerprint with the one on the download page. On an existing Arch system you can use `pacman-key -v archlinux-*.iso.sig` instead.

## Verify
You need both `OK` from `b2sum` and `Good signature` from `gpg`.

## Common errors
| Error | Fix |
|---|---|
| Checksum `FAILED` | Delete the ISO and download it again from another mirror. |
| `No public key` | Run the `--locate-external-key` command first. |

## Rollback
Delete the downloaded files. Nothing on the system changes.
