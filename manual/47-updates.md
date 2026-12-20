# Updates

One menu entry keeps everything current: _Update > FlakeOS_ in the FlakeOS menu (`Super + Space`), or `flakeos update` in the terminal. It updates FlakeOS itself and every package on the system, and takes a [snapshot](48-system-snapshots.md) first, so a bad update is never more than a restart away from being undone.

When a new release is out, a circle arrow icon appears to the right of your clock. Click it and the update process will start.

![The update icon next to the clock in the top bar](images/update-available.webp)

### What an update does

FlakeOS itself is installed as regular pacman packages (pacman is Arch's package manager) from the [FlakeOS Package Repository](https://github.com/omacom-io/flakeos-pkgs). An update:

1. Takes a snapshot of the system as it is.
2. Installs [the latest FlakeOS release](https://github.com/omacom/flakeos/releases) and updates all system packages from the [FlakeOS Arch Mirror](https://github.com/omacom-io/flakeos-mirror).
3. Runs any pending migrations, the small scripts that bring your existing setup in line with the new release.
4. Updates packages from the [AUR](https://aur.archlinux.org/), if you've installed any.

### Don't update with pacman or yay directly

If you're already familiar with Arch, you might be tempted to just run `pacman -Syu` or `yay -Syu` yourself. But then you'd miss the snapshot, migrations, and configuration updates that FlakeOS runs together with new packages. That's why FlakeOS stops a direct system upgrade and points you to `flakeos update` instead. (If you really know what you're doing, the guard will tell you how to bypass it for a single transaction.)

### Rolling back bad updates

If you have a problem after an update, roll the system back to the snapshot taken just before it. Pick _System > Snapshots_ in the FlakeOS menu, or hold `Space` while the machine starts, and choose the snapshot from before the update. On older installs that boot with Limine, press any key as Limine starts and pick the snapshot there. See [system snapshots](48-system-snapshots.md) for the full procedure, including what to do when the machine won't start at all.

If it's your configuration files that are broken rather than the update, see [resetting to the defaults](44-dotfiles.md#resetting-to-the-defaults).

### Firmware updates

Your packages aren't the only thing that goes stale. Many laptops and peripherals ship BIOS, SSD, and dock firmware through the Linux Vendor Firmware Service, and _Update > Firmware_ in the FlakeOS menu will fetch and install whatever your hardware has waiting. It installs `fwupd` the first time you run it. Plenty of firmware can only be written during a reboot, so don't be surprised to be asked for one.

When you need to change a setting in the BIOS itself, hold `Alt` in the system menu (`Super + Escape`) and _Reboot_ turns into _Reboot to BIOS_, which restarts straight into the firmware setup without having to catch the right key at boot. From the terminal, it's `flakeos system firmware`.

### Four channels

A channel decides how fresh your updates are. Most people should stay on stable.

| Channel | What you get | Who it's for |
| --- | --- | --- |
| stable | The [official releases](https://github.com/omacom/flakeos/releases/), plus the [stable FlakeOS Arch mirror](https://github.com/omacom-io/flakeos-mirror), which runs one month behind the latest Arch packages so new incompatibilities are caught before they cause you problems | Everyone. New installations start here (edge on Apple Silicon, where you can pick stable under _Update > Channel_). |
| RC | The release candidate of the next major release, for final validation | Anyone who wants to help with final polishing. Come hang out in #flakeos-release-candidates on the Discord. |
| edge | The latest FlakeOS development builds, and the latest Arch packages as soon as they're available | People experienced with Linux who know how to recover a system that has problems, and want to help spot issues early. |
| dev | FlakeOS linked directly to a git checkout of the source code in `~/flakeos`, combined with the edge packages | Experienced Linux users working directly on FlakeOS, and willing to tolerate breakage. |

Switch between channels using _Update > Channel_ from the FlakeOS menu, or `flakeos channel set <stable|rc|edge|dev>` in the terminal, with `flakeos channel current` to see where you are.

### Switching kernels

The kernel is the core of Linux, the part that talks to your hardware. FlakeOS boots its own `linux-flakeos` kernel, but you can keep others installed next to it, like the stock Arch `linux` kernel or an experimental build you're testing.

When there's more than one, _Update > Kernel_ in the FlakeOS menu lists them with a check next to the one that boots by default. Pick another, enter your password once, and it'll boot after the next restart. The other kernels stay in the boot menu, so you can still pick one by hand if the new default gives you trouble.

In the terminal:

- `flakeos kernel` shows the current default.
- `flakeos kernel list` shows what's installed.
- `flakeos kernel set <kernel>` switches.
