# NVIDIA driver recovery and hybrid graphics

| | |
|---|---|
| **What** | Replacing a crashing `nouveau` setup with NVIDIA's open kernel modules, keeping Intel for the desktop. |
| **Why** | `nouveau` logged repeated GPU firmware errors and the desktop became unstable. |
| **Needs** | `sudo` access, a boot image that works, and ideally an Arch USB installer. |

The Intel GPU draws the desktop. The RTX 4050 sleeps until something needs it.

On this page: [Hardware](#hardware) · [The problem](#the-original-problem) · [Recovery](#recovery-with-the-previous-boot-image) · [Install](#install-the-driver) · [Initramfs](#add-the-modules-to-the-initramfs) · [Verify](#reboot-and-verify) · [Hybrid graphics](#hybrid-graphics-and-prime) · [Runtime power](#runtime-power-management) · [Rollback](#rollback)

Battery settings are on their own page: [power management](power-management.md). Symptoms are listed in [troubleshooting](../07-troubleshooting/common-issues.md#quick-reference-graphics-boot-and-battery).

Labels are explained in the [documentation index](../README.md#how-to-read-the-labels).

## Hardware
🟢 **Verified** on 2026-12-19

| Item | Value |
|---|---|
| Laptop | Lenovo LOQ 15IRX9 (`83DV`) |
| CPU | Intel Core i5-13450HX |
| Dedicated GPU | NVIDIA AD107M, GeForce RTX 4050 Max-Q / Mobile, PCI `01:00.0` |
| Integrated GPU | Intel UHD Graphics (Alder Lake-S), PCI `00:02.0` |
| Internal panel | AU Optronics, 1920×1080 |
| OS and kernel | Arch Linux, `7.3.9-arch1-1` |
| Desktop and login | Hyprland 0.57.2, SDDM |
| Boot | systemd-boot, unified kernel image (UKI), EFI partition at `/efi` |
| Initramfs config | `/etc/mkinitcpio.conf` |

> [!IMPORTANT]
> Your hardware, PCI addresses, kernel, package versions and available drivers may differ. Check each value before copying a command.

## The original problem

The RTX 4050 was driven by `nouveau`, the open-source driver in the Linux kernel.

🗒️ **Reported:** the system crashed while graphical programs were running, Xorg, Xwayland and Hyprland could become unstable, and switching to a TTY with `Ctrl+Alt+F3` did not always work.

🟢 **Verified in the kernel log:** two boots on 2026-12-19 contained warnings from `nouveau`, raised by `Xorg` in one and `chrome` in the other, together with these names:

| Name in the log | Part of |
|---|---|
| `nouveau_gem_object_del`, `nouveau_drm_postclose` | `nouveau` releasing graphics memory and closing a program's GPU session |
| `r535_gsp_msgq_wait`, `r535_gsp_msg_recv`, `r535_gsp_rpc_send`, `r535_gsp_rpc_push` | Messages between `nouveau` and the GPU System Processor (GSP), a controller on the GPU running NVIDIA firmware |

Trimmed excerpt:

```text
WARNING: drivers/gpu/drm/nouveau/nouveau_gem.c:85 at nouveau_gem_object_del+0x62/0x70 [nouveau], CPU#8: chrome/2753
 drm_gem_object_release_handle+0x7f/0xf0
 drm_gem_release+0x20/0x30
 drm_file_free+0x215/0x2a0
 drm_release+0xc3/0x150
```

To search the previous boot on your machine (`-b -2` is the one before that):

```bash
sudo journalctl -b -1 -k --no-pager | grep -iE 'nouveau|r535_gsp|drm'
```

**What it means:** the logs strongly point to a problem between the `nouveau` driver and the GSP firmware. They do **not** rule out faulty hardware. The errors did not appear on every boot, so one quiet boot does not prove a fix.

**Why NVIDIA's driver:** it is maintained by the GPU's vendor together with its GSP firmware, and it replaces the code path that was logging errors.

## Recovery with the previous boot image

A UKI is one `.efi` file holding the kernel, initramfs and kernel command line. systemd-boot lists every UKI in `/efi/EFI/Linux/`. This machine had two:

| File | Role |
|---|---|
| `/efi/EFI/Linux/arch-linux.efi` | Current image, rebuilt by `mkinitcpio` |
| `/efi/EFI/Linux/arch-linux-previous.efi` | Saved copy of an earlier image |

🗒️ **Reported:** booting the previous image gave a working desktop again. Both entries pointed to the same root partition (same `PARTUUID`).

### Make a fallback before you change anything
The fallback is **not automatic**. `/etc/mkinitcpio.d/linux.preset` here builds only `arch-linux.efi`; the previous image was made by copying it. Do this while the current image still boots well:

```bash
df -h /efi                      # is there room for one more image?
sudo ls -lh /efi/EFI/Linux/
sudo cp -n /efi/EFI/Linux/arch-linux.efi /efi/EFI/Linux/arch-linux-previous.efi
```

`-n` keeps an existing copy instead of overwriting it.

### Inspect and boot the entries
```bash
sudo bootctl list
```

Both files should appear. Reboot and pick the previous one from the systemd-boot menu (📘 if the menu does not show, hold `Space` while the machine starts).

🧪 **Untested:** to select it for the next boot only:

```bash
sudo bootctl set-oneshot arch-linux-previous.efi
sudo reboot
```

### What the fallback cannot do

> [!WARNING]
> Both images mount the **same root filesystem**. Booting the previous UKI does not undo package installs or edits in `/etc`. Now that the NVIDIA driver is installed, the previous image can still load it from disk.

- It helps when the **new image** is broken: a bad initramfs or a failed rebuild.
- `mkinitcpio -P` does not update it, so it goes stale. After a kernel upgrade removes the old modules from `/usr/lib/modules`, the old kernel may start without Wi-Fi, graphics or other drivers.
- **Keep it anyway** while troubleshooting. Do not delete it. Replace it only after a newer image has proved itself.

🧪 **If the NVIDIA driver itself breaks the desktop** (not tried here): highlight a boot entry, press `e`, and boot once with the driver disabled and no graphical login. This needs the boot editor enabled and Secure Boot off. For a UKI the typed line **replaces** the built-in command line, so include `root=`:

```text
root=PARTUUID=<your-uuid> rw rootfstype=ext4 systemd.unit=multi-user.target module_blacklist=nvidia,nvidia_modeset,nvidia_uvm,nvidia_drm
```

Your value is in `/etc/kernel/cmdline`; write it down beforehand. Then follow [Rollback](#rollback). If that fails, boot the USB installer, mount your partitions and use `arch-chroot`.

## Remove the nouveau override

`nvidia-utils` ships `/usr/lib/modprobe.d/nvidia-utils.conf`:

```conf
# Blacklist nouveau and nova
blacklist nouveau
blacklist nova_core
blacklist nova_drm
softdep nvidia post: nvidia-uvm nvidia-drm
options nvidia NVreg_TemporaryFilePath=/var/tmp
```

(Comments after the first line are trimmed.)

| Line | Effect |
|---|---|
| `blacklist …` | Stops `nouveau` and `nova`, the other open-source NVIDIA drivers, from loading automatically for the GPU |
| `softdep …` | Loads `nvidia-uvm` and `nvidia-drm` after `nvidia` |
| `options …` | Keeps the driver's temporary file in `/var/tmp`, not in RAM-backed `/tmp` |

A file with the same name in `/etc/modprobe.d` **replaces** the packaged one. Here `/etc/modprobe.d/nvidia-utils.conf` was a symlink to `/dev/null`, so all of the above was switched off and `nouveau` kept loading.

> [!NOTE]
> That symlink came from earlier advice in this repository to "keep using nouveau". The advice has been removed.

Check first:

```bash
ls -l /etc/modprobe.d/nvidia-utils.conf
```

`No such file or directory` means there is nothing to do. If it points to `/dev/null`:

```bash
sudo rm /etc/modprobe.d/nvidia-utils.conf
cat /usr/lib/modprobe.d/nvidia-utils.conf
```

The second command fails until `nvidia-utils` is installed. Never delete package files under `/usr/lib`.

## Install the driver
🟢 **Verified** in `pacman.log`

```bash
sudo pacman -Syu nvidia-open nvidia-prime
```

| Package | Version here | Provides |
|---|---|---|
| `nvidia-open` | 620.85.02-4 | NVIDIA's open-source kernel modules, prebuilt for Arch's `linux` kernel |
| `nvidia-utils` | 620.85.02-1 | User-space libraries (OpenGL, Vulkan), `nvidia-smi` and the file above. Already installed here, pulled in by Steam |
| `nvidia-prime` | 1.0-6 | The `prime-run` launcher |

"Open" refers to the **kernel modules** (dual MIT/GPL). The user-space libraries are still proprietary. This is not `nouveau`.

**Versions must match.** The libraries and the kernel modules talk to each other, so both must be the same driver version (`620.85.02`; the number after the dash is the package rebuild and may differ). A module also only loads on the kernel it was built for. Always upgrade with `pacman -Syu`, never one package alone.

```bash
uname -r
find /usr/lib/modules/$(uname -r) -type f -iname 'nvidia*.ko*'
modinfo nvidia
```

Here the module was `/usr/lib/modules/7.3.9-arch1-1/extramodules/nvidia.ko.zst`, version `620.85.02`.

This machine had a prebuilt module for its running kernel, so no kernel headers or DKMS were needed. That is not true everywhere: 📘 with `linux-lts`, `linux-zen` or a custom kernel you need the matching package (such as `nvidia-open-lts`) or `nvidia-open-dkms` with the kernel headers. `nvidia-open` also needs a Turing or newer GPU. If `-Syu` upgraded the kernel, `modinfo` for the old running kernel may find nothing until you reboot.

## Add the modules to the initramfs

The initramfs is the small system the kernel unpacks at boot. Listing the modules loads the driver early.

```bash
sudo cp /etc/mkinitcpio.conf /etc/mkinitcpio.conf.bak
sudoedit /etc/mkinitcpio.conf
```

Before:

```bash
MODULES=()
HOOKS=(base udev autodetect microcode modconf kms keyboard keymap consolefont block filesystems fsck)
```

After (only `MODULES` changes):

```bash
MODULES=(nvidia nvidia_modeset nvidia_uvm nvidia_drm)
HOOKS=(base udev autodetect microcode modconf kms keyboard keymap consolefont block filesystems fsck)
```

| Module | Job |
|---|---|
| `nvidia` | Core driver |
| `nvidia_modeset` | Display mode setting |
| `nvidia_uvm` | Unified Virtual Memory, used by CUDA |
| `nvidia_drm` | Connects the driver to the kernel's graphics layer (DRM/KMS), which Wayland needs |

Rebuild:

```bash
sudo mkinitcpio -P
```

The UKI is a snapshot: edits to the configuration have no effect until it is rebuilt. Read the output and do not reboot after an error.

### Check the new image
```bash
sudo lsinitcpio /efi/EFI/Linux/arch-linux.efi | grep -E 'nvidia(-drm|-modeset|-uvm)?\.ko'
sudo lsinitcpio /efi/EFI/Linux/arch-linux.efi | grep 'nvidia-utils.conf'
```

Expected: four files and the configuration.

```text
nvidia.ko.zst
nvidia-modeset.ko.zst
nvidia-uvm.ko.zst
nvidia-drm.ko.zst
usr/lib/modprobe.d/nvidia-utils.conf
```

The module lines show their full directory too. File names use `-`, module names use `_`.

`nouveau` may still be listed in the image, because the `kms` hook includes it. A file being present does not mean it loads: the blacklist prevents that.

## Reboot and verify

Before rebooting:

- [ ] `mkinitcpio -P` finished without errors.
- [ ] `arch-linux-previous.efi` still exists.
- [ ] The new image holds the four modules and `nvidia-utils.conf`.

Boot `arch-linux.efi`, then:

```bash
lspci -k -s 01:00.0
```
🟢 Expected line (`nouveau` may still appear under `Kernel modules`, which only lists candidates):
```text
	Kernel driver in use: nvidia
```

```bash
cat /sys/module/nvidia_drm/parameters/modeset    # expected: Y
lsmod | grep -E 'nvidia'
```
🟢 Modules listed: `nvidia`, `nvidia_modeset`, `nvidia_uvm`, `nvidia_drm`. The stack is `nvidia` at the bottom, `nvidia_modeset` and `nvidia_uvm` using it, and `nvidia_drm` on top of `nvidia_modeset`. A fifth entry, `nvidia_wmi_ec_backlight`, is a small in-kernel backlight module, not part of the driver.

```bash
nvidia-smi
```
🗒️ **Reported** by the working configuration: NVIDIA-SMI `620.85.02`, KMD version `620.85.02`, GeForce RTX 4050, `6141 MiB` video memory.

## Hybrid graphics and PRIME

🗒️ **Reported** by `hyprctl systeminfo`: Hyprland 0.57.2 on the DRM backend, both GPUs detected, NVIDIA driver 620.85.02, 1920×1080 internal panel.

```bash
glxinfo -B          # package: mesa-utils
```

```text
Vendor: Intel
Device: Mesa Intel(R) UHD Graphics (ADL-S GT0.5)
Accelerated: yes
OpenGL version: 4.6
```

(🗒️ Reported, shortened.) **Intel here is correct.** The desktop renders on the integrated GPU. Forcing everything onto NVIDIA would keep it awake and is likely to cost battery life.

To run one program on the NVIDIA GPU:

```bash
prime-run <application>
```

`prime-run` sets environment variables for PRIME render offload, for that program only. 🧪 It was **not separately confirmed** here. To check it:

```bash
prime-run glxinfo -B      # the vendor line should say NVIDIA
```

### The panel changed name
🟢 With both drivers active, the NVIDIA card has its own unused `eDP-1` connector and the built-in panel, on the Intel card, is **`eDP-2`**. A Hyprland monitor rule written only for `eDP-1` silently stops matching. The [LOQ monitor file](../../configs/hypr/hardware/outputs.loq-15irx9.lua) lists both names. Check yours with:

```bash
hyprctl monitors
```

## Runtime power management

Installing a driver does not mean the GPU can rest. This checks whether it actually powers down when idle:

```bash
cat /sys/bus/pci/devices/0000:01:00.0/power/runtime_status
cat /sys/bus/pci/devices/0000:01:00.0/power/control
```

🟢 Result here:

```text
suspended
auto
```

| Value | Meaning |
|---|---|
| `suspended` | The GPU is powered down **at this moment** |
| `active` | Something is using it, or it was just woken |
| `auto` | The kernel may suspend it when idle (`on` would keep it awake) |

This is what you want on a hybrid laptop. Running a GPU program, or even `nvidia-smi`, wakes it, so read `runtime_status` first. Nothing was configured to get this result, so leave it alone unless you can show a problem.

More detail:

```bash
cat /proc/driver/nvidia/gpus/0000:01:00.0/power    # "Runtime D3 status: Enabled (fine-grained)" here
sudo fuser -v /dev/nvidia*                         # who holds the GPU open (package: psmisc)
```

## Not tested yet
- Suspend and hibernate. `nvidia-suspend`, `nvidia-resume` and `nvidia-hibernate` services are disabled here.
- External displays on each port.
- `prime-run`, CUDA and games.
- Whether the crashes stay away over weeks of normal use.

## Rollback

Edit the initramfs **first**, or `mkinitcpio` will look for modules that no longer exist.

```bash
sudoedit /etc/mkinitcpio.conf        # set MODULES=()
sudo pacman -Rns nvidia-open nvidia-prime
sudo mkinitcpio -P
sudo reboot
```

This may leave `nvidia-utils` installed because other packages need it, so `nouveau` stays blacklisted. The RTX 4050 then has no driver; the built-in screen still works through Intel.

🧪 Returning to `nouveau` would mean recreating the `/dev/null` symlink and rebuilding. It is not recommended here, because that is the setup that logged the crashes.
