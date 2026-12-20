# Mac Support

FlakeOS runs on both kinds of Mac, but the two installs have little in common:

- **[Apple Silicon Macs](#flakeos-for-apple-silicon)** (M1, M2, M3 and the MacBook Neo) install from macOS, and FlakeOS lives next to macOS.
- **[Intel Macs](#intel-macs)** install from a USB stick like a PC, and FlakeOS replaces macOS.

Got a notice about FlakeOS Mac? Go to [Coming from FlakeOS Mac](#coming-from-flakeos-mac).

## FlakeOS for Apple Silicon

FlakeOS for Apple Silicon is an official Omacom solution. It installs next to macOS, and you choose between the two when your Mac starts.

It runs on these Macs:

| Mac | Chips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 and newer Macs aren't supported yet. M4 support is in testing on the edge channel and comes next. The installer checks your Mac before it changes anything.

On any Apple Silicon Mac, including M4 and newer, you can run FlakeOS in a virtual machine with [Try FlakeOS](https://github.com/omacom/try-flakeos).

### What you need

- macOS 15 Sequoia or later, and an administrator account
- Free disk space for FlakeOS. The installer suggests a size and lets you change it.
- A backup of your Mac, power, and an internet connection. The install downloads several gigabytes.

### Installing

You install from macOS. macOS stays on the disk and no USB drive is needed.

1. Get the FlakeOS Installer. Either install it with [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/flakeos
   ```

   Or download it from [flakeos.org](https://flakeos.org/#install) and open it.

2. Run the installer. It checks your Mac, shows you the plan, and makes room for FlakeOS by shrinking the macOS partition.
3. When the first stage is done, finish setup in macOS Recovery, as the installer walks you through: shut down, hold the power button until "Loading startup options" appears, choose FlakeOS, and follow the steps.
4. On first boot, pick the password that encrypts FlakeOS's disk. There's no recovery key: if you forget the password, your FlakeOS files can't be recovered.

### Switching between FlakeOS and macOS

Shut down, then hold the power button until the startup options appear and choose one.

### Good to know

- On M1 and M2 MacBooks, wake from sleep by opening the lid or pressing the power button.
- New installs start on the edge [channel](47-updates.md#four-channels). There's a stable channel like on every other FlakeOS machine: switch under _Update > Channel_ in the FlakeOS menu.
- Hibernation and Secure Boot aren't available on Apple Silicon Macs.
- Questions or problems: ask in the [Discord](https://discord.gg/tXFUdasqhY).

The [installer's README](https://github.com/omacom/flakeos-mac-installer#readme) covers release channels, updating the installer and removing FlakeOS.

## Intel Macs

In a simple test, a 2019 MacBook Pro gained 36% in performance just by installing FlakeOS.

![The same test suite finishing in 396 seconds on macOS and 253 seconds on FlakeOS](images/macbook-flakeos.webp)

On an Intel Mac, FlakeOS has to be the **only** OS installed. During the installation, the drive is wiped and macOS will no longer be bootable. You can still restore macOS later via Internet Recovery if you'd like.

### Installing on an Intel Mac

Read [Installing FlakeOS](02-getting-started.md) first and have your USB stick with the x86 ISO ready. Then there are two Mac-specific parts: letting the Mac boot from USB, and starting from the stick.

#### 1. Disable Secure Boot

Apple's Secure Boot has to be off to boot both the USB stick and FlakeOS itself:

1. Turn off your Mac.
2. Turn it on and _immediately_ press and hold `Cmd + R` until you see the loading screen appear.
3. Select your user and enter your password if prompted.
4. Once in the recovery screen, choose _Utilities > Startup Security Utility_ from the menu bar.
5. Enter your password when prompted to authenticate.
6. Choose **No Security** from the Secure Boot options.
7. Choose **Allow booting from external or removable media** from the External Boot options.

#### 2. Start the installation

1. Insert the USB stick.
2. Restart your Mac and _immediately_ press and hold `Option` until you see a screen of boot devices.
3. Select the orange EFI Boot device.
4. Proceed with the [install as normal](02-getting-started.md).

The installer detects Mac hardware and applies the needed fixes automatically:

- Broadcom Wi-Fi drivers and firmware.
- The FaceTime HD camera driver on machines with a Broadcom 1570. Its firmware is downloaded from Apple once the Mac is online, since the installer works offline.
- The SPI keyboard driver on the MacBook models that need it, and an NVMe suspend fix for those same models.

### Which Intel Macs work, and how well

What works depends mostly on which Apple security chip the Mac has.

| Mac | Model | Chip | What to expect |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar and sound don't work |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar and sound don't work |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar and sound don't work |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | See [below](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Set up automatically |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Set up automatically |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Set up automatically |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Set up automatically |
| Mac mini (2018) | A1998 | T2 | Set up automatically |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Set up automatically |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Set up automatically |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Set up automatically |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Set up automatically |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Set up automatically |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Set up automatically |

The T1 chip was used only in the first-generation MacBook Pro models with Touch Bar, from late 2016. The T2 chip followed in 2017 and lasted until the move to Apple Silicon in 2020.

On T2 models, the installer automatically sets up the patched `linux-t2` kernel, the T2 audio configuration, Apple's Broadcom Wi-Fi/Bluetooth firmware, and fan control via `t2fanrd`. The Touch Bar runs on the kernel's built-in Boot Camp-style support.

The community is constantly working on the remaining gaps, so if one is a problem for you, join #flakeos-on-other in the [Discord](https://discord.gg/tXFUdasqhY) and see if there's an up-to-date fix.

#### iMac Retina 5K (2017)

The 2017 27-inch iMac has no T2 chip, so the installer sets it up like the other Intel Macs. It has these known issues:

- The display doesn't run at its native 5120×2880: the panel is two tiles, and the stock driver lights only one.
- Sound doesn't work.
- The brightness control has no effect.
- Sleep hangs the machine, and only a power cycle recovers it.

A community patcher for this model fixes the display, sound and brightness: [flakeos-imac18-3](https://github.com/ahmadtv/flakeos-imac18-3).

### The FaceTime HD camera

Two things to know about the built-in camera on Intel Macs:

**It only works once the Mac has been online.** The camera's firmware is downloaded from Apple. The download starts at boot and is retried every 15 minutes while the network is the problem; if Apple's file has changed, it stops and waits for an FlakeOS update. If the camera doesn't appear:

| Command | What it does |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Says why the download failed |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Tries the download again |

If the download finished but the camera still isn't there, reboot to load the driver.

**Close camera apps before you hibernate.** The camera driver hangs the machine if it's loaded when the Mac hibernates, so FlakeOS unloads it first, and it can't be unloaded while an app has the camera open. In that case hibernation is cancelled with a notification naming the app: close it and hibernate again. That includes hibernating automatically on a critical battery, and suspend-then-hibernate, which is refused before it suspends. Ordinary suspend is refused by the driver itself while the camera is open, without a notification.

## Coming from FlakeOS Mac

FlakeOS Mac, the earlier FlakeOS for Apple Silicon Macs, is now part of FlakeOS for Apple Silicon, and every Mac that ran it is supported. Your current install keeps running, and its system packages still update, but it gets no more FlakeOS updates.

There's no deadline and no in-place upgrade: you back up, remove the old install, install fresh, and restore. Steps 2 to 5 happen in macOS, so open this page on your phone before you restart.

1. **Back up from FlakeOS, off the Mac.** Removing the old install erases it, and macOS can't read the FlakeOS disk. Copy your home folder to an external drive or another computer, including SSH and GPG keys, browser profiles and unpushed work. Save your package list with `pacman -Qqe > ~/packages.txt`. Back up macOS too, since removing and installing both resize its disk.
2. **Start your Mac in macOS.** Shut down, hold the power button until the startup options appear, and choose macOS.
3. **Install the FlakeOS Installer** as shown in [Installing](#installing).
4. **Remove the old install.** Open the FlakeOS Installer and choose _Installation > Remove FlakeOS_. It shows what it will delete and returns the space to macOS. If it doesn't recognize your install, it stops without changing the disk. Ask for help in [Discord](https://discord.gg/tXFUdasqhY) rather than deleting partitions by hand, which can erase macOS.
5. **Install FlakeOS for Apple Silicon** with the installer.
6. **Restore your files.** Bring your settings back a piece at a time rather than copying all of `~/.config` over the new defaults, since old settings can override them.
