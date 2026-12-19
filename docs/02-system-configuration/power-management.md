# Power management and battery

| | |
|---|---|
| **What** | TuneD power profile, Lenovo Conservation Mode and battery health. |
| **Why** | Longer time on battery and less wear while plugged in. |
| **Needs** | `tuned` installed, `sudo` access, the `ideapad_laptop` kernel module. |

GPU sleep is the other half of battery saving: see [runtime power management](nvidia.md#runtime-power-management).

> [!NOTE]
> No runtime was measured before or after these changes, so this page makes **no claim** about how much they help.

Labels are explained in the [documentation index](../README.md#how-to-read-the-labels).

## Use one power manager

```bash
systemctl is-active power-profiles-daemon tlp auto-cpufreq tuned
```

🟢 Output here, in the same order:

```text
inactive
inactive
inactive
active
```

TuneD was already installed and running. **Do not add TLP, auto-cpufreq or power-profiles-daemon** next to it without a clear reason: they would fight over the same settings.

`tuned-ppd` also runs. It lets desktop tools such as DMS talk to TuneD as if it were power-profiles-daemon.

## Choose the profile

```bash
tuned-adm active
tuned-adm list
```

The active profile was `powersave`. Profiles of interest in the list: `powersave`, `balanced`, `balanced-battery`, `laptop-ac-powersave`, `laptop-battery-powersave`, `desktop-powersave`.

```bash
sudo tuned-adm profile laptop-battery-powersave
tuned-adm active
```

It was chosen as the profile meant for a laptop running on battery.

> [!IMPORTANT]
> 🟢 In TuneD 2.29.0, `laptop-battery-powersave` only says `include=powersave`. It applies the **same settings**, so do not expect a difference from this switch alone. Check yours: `cat /usr/lib/tuned/profiles/laptop-battery-powersave/tuned.conf`

To go back: `sudo tuned-adm profile powersave`, or `balanced` for more performance.

## What the CPU is doing

```bash
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor                 # powersave
cat /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference    # power
cat /sys/devices/system/cpu/intel_pstate/no_turbo                         # 1
```

| Setting | In plain words |
|---|---|
| Governor `powersave` | With the `intel_pstate` driver this is **not** "stuck at the lowest speed". The CPU still scales up with load |
| Energy preference `power` | A hint to favor saving energy over speed |
| `no_turbo` = `1` | Turbo boost is off, lowering peak speed and power draw |

The profile also asks the firmware for its `low-power` platform mode. It stays in effect on AC power too, so builds and games run slower. Switch to `balanced` when you need speed.

## Warnings seen

These are recorded as observed. They were **not investigated or fixed**.

**`tuned-adm verify` did not pass.** It reported that some settings differ from the profile and suggested restarting TuneD. It was run while `powersave` was active, before the switch. The log shows `boost` reading `None` where `0` was expected, for every CPU:

```bash
grep -E 'verify: failed|ERROR' /var/log/tuned/tuned.log
```

A likely explanation is that `intel_pstate` has no per-CPU `boost` file (turbo is controlled by `no_turbo`), but that is an inference.

**Errors while applying the new profile:** writing `energy_perf_bias` failed with `Invalid argument` on all 16 CPU threads. The energy preference above did read `power`.

## The profile may not survive a reboot

🟢 `/etc/tuned/ppd_base_profile` holds `power-saver`, which `/etc/tuned/ppd.conf` maps to `powersave`. From the `tuned-ppd` code, that mapping is applied when the service starts, replacing a profile chosen with `tuned-adm`. **Predicted, not yet observed.** The repository's DMS settings also enable `batteryAutoPowerSaver`, whose effect on the profile is untested.

After rebooting, check `tuned-adm active`. With TuneD 2.29.0 the two profiles behave the same, so this changes little.

🧪 **Untested**, to make the choice stick: in `/etc/tuned/ppd.conf`, under `[profiles]`, change `power-saver=powersave` to `power-saver=laptop-battery-powersave`, then:

```bash
sudo systemctl restart tuned tuned-ppd
```

This applies to the power-saver mode on AC as well. Restore the old line to undo it.

## Lenovo Conservation Mode

A battery held full on AC power all day ages faster. Conservation Mode makes Lenovo's firmware stop charging well below full. **The firmware decides the level**; it is not a threshold you can set, and not exactly 80 %.

Good if you are mostly plugged in. Turn it off before a trip when you need the full capacity.

Find the switch. The path differs between models:

```bash
find /sys -name conservation_mode 2>/dev/null
```

On this laptop:

```text
/sys/devices/pci0000:00/0000:00:1f.0/PNP0C09:00/VPC2004:00/conservation_mode
```

Enable and check (`1` is on, `0` is off):

```bash
echo 1 | sudo tee /sys/devices/pci0000:00/0000:00:1f.0/PNP0C09:00/VPC2004:00/conservation_mode
cat /sys/devices/pci0000:00/0000:00:1f.0/PNP0C09:00/VPC2004:00/conservation_mode
```

🟢 It reads `1`. The battery still showed 100 % shortly afterwards, so do not expect the level to drop at once.

🧪 This kernel also offers the standard interface `/sys/class/power_supply/BAT1/charge_types`, showing `Fast Standard [Long_Life]`; `Long_Life` corresponds to Conservation Mode.

### Service to set it at boot

🟢 `/etc/systemd/system/lenovo-conservation.service`, as installed here:

```ini
[Unit]
Description=Enable Lenovo Battery Conservation Mode
After=multi-user.target

[Service]
Type=oneshot
ExecStart=/usr/bin/bash -c 'echo 1 > /sys/devices/pci0000:00/0000:00:1f.0/PNP0C09:00/VPC2004:00/conservation_mode'
RemainAfterExit=yes

[Install]
WantedBy=multi-user.target
```

Create it with `sudoedit /etc/systemd/system/lenovo-conservation.service`, using **your** path from `find`. Then:

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now lenovo-conservation.service
```

Notes:

- The `VPC2004:00` directory is part of the path. Without it the write fails and the service shows as failed.
- `After=multi-user.target` with `WantedBy=multi-user.target` looks like a loop but is not one. systemd normally orders a target after the units it wants, and skips that when the unit already declares the opposite order. No ordering cycle was logged, and `systemd-analyze verify` reported nothing. The line is unusual but harmless: the service simply runs late in boot, when the Lenovo module is loaded.

### Enabled is not the same as proven
`enable` creates the link that starts the service at boot; `--now` also runs it immediately. 🟢 It is enabled and ran successfully once. 🧪 **It has not been tested across a reboot.** After rebooting:

```bash
systemctl status lenovo-conservation.service
journalctl -b -u lenovo-conservation.service     # must show a run in this boot
cat /sys/devices/pci0000:00/0000:00:1f.0/PNP0C09:00/VPC2004:00/conservation_mode
```

A `1` alone is not proof, because the value could have been kept from before.

### Turn it off
The service has no stop action, so disabling it does not change the mode:

```bash
sudo systemctl disable --now lenovo-conservation.service
echo 0 | sudo tee /sys/devices/pci0000:00/0000:00:1f.0/PNP0C09:00/VPC2004:00/conservation_mode
```

## Battery health

```bash
upower -i "$(upower -e | grep BAT | head -n 1)"
```

🟢 Snapshot from 2026-12-19:

| Metric | Value |
|---|---:|
| Battery model | Lenovo L23M4PK4 |
| Design capacity | 60 Wh |
| Current full capacity | 53.84 Wh |
| Health | 89.73 % |
| Charge cycles | 344 |
| Technology | Lithium-polymer |
| State | Fully charged |

Health is current full capacity divided by design capacity: 53.84 ÷ 60. All batteries lose capacity with age and use. Runtime depends on the 53.84 Wh you have now, not the 60 Wh on the label: at the same power draw, expect about 10 % less than when new.

## Expected battery life

**These are estimates, not measurements.** They assume a full 53.84 Wh charge; with Conservation Mode on you start lower and get less.

| Usage | Estimated runtime | Average draw this implies |
|---|---:|---:|
| Light browsing and documents | 4–5 h | 11–13 W |
| Coding, VS Code and terminal | 3.5–4.5 h | 12–15 W |
| Browsing, music and multitasking | 3–4 h | 13–18 W |
| Heavy development and builds | 2–3 h | 18–27 W |
| Gaming and GPU work | 1–1.5 h | 36–54 W |

Real results depend on brightness, refresh rate, CPU load, GPU use, Wi-Fi, background programs and what you are doing.

## Future ideas
🧪 **None of these has been done.**

| Idea | Note |
|---|---|
| Dim the screen automatically when unplugged | Usually one of the larger savings |
| Use 60 Hz on battery | The panel offers 60 and 144 Hz (`hyprctl monitors`) |
| Watch background CPU use | `htop` is installed |
| Monitor power draw | `energy-rate` in the `upower` output while discharging; `powertop` (not installed) |
| Review Hyprland blur, animations and always-running apps | Test one change at a time |
| Test NVIDIA suspend under real use | Check `runtime_status` after closing GPU programs |
| Measure runtime before and after | Same brightness, apps and starting charge |

To measure: unplug, wait a few minutes for the reading to settle, note `energy-rate` and the task, and repeat after one change.
