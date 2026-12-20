# Dual Boot with Windows

You can install FlakeOS next to Windows (or another OS) on the same drive, and choose between them when the computer starts. FlakeOS only needs unallocated space, which you make by shrinking Windows. The FlakeOS side is encrypted exactly like a full-drive install, with LUKS, the standard Linux disk encryption.

The whole thing is four steps:

1. Turn off [BitLocker](#bitlocker) in Windows, if it's on.
2. [Make space](#making-space-on-windows) by shrinking the Windows partition.
3. [Install FlakeOS](#installing-flakeos) into the free space.
4. [Choose your OS](#choosing-your-os-at-boot) at boot.

Back up anything you can't afford to lose before you start. Resizing partitions is routine, but it's still surgery on your drive.

## BitLocker

BitLocker is Windows' disk encryption, and the FlakeOS installer stops if the disk still uses it. So turn it off first:

1. In Windows, turn off BitLocker for every drive on that disk in **Control Panel > BitLocker Drive Encryption**, or turn off **Settings > Privacy & security > Device encryption**.
2. Wait until it's done decrypting before you shrink the volume.

Suspending BitLocker isn't enough here. (Suspending is what you do before [setting up Secure Boot](49-security.md#windows-and-bitlocker), which is a different job.)

![Windows Settings with Device encryption switched off](images/dual-boot-7.webp)

## Making Space on Windows

1. Type `disk management` in the Start menu and select the option for **Create and format hard disk partitions**.

![Searching the Windows start menu for "disk management"](images/dual-boot-1.webp)

2. Right-click the Windows partition and choose **Shrink Volume**.

![Right-clicking the C: partition in Disk Management and choosing Shrink Volume](images/dual-boot-2.webp)

3. Input the amount you'd like to shrink the volume by. This will be the size of your future FlakeOS install, including its boot partition.

![The Shrink dialog with 51200 MB entered as the amount to shrink](images/dual-boot-3.webp)

When you're finished, you should see something like this, where the 50GB section is where FlakeOS will be installed in this example.

![Disk Management showing 50 GB of unallocated space after the C: partition](images/dual-boot-4.webp)

## Installing FlakeOS

Boot the FlakeOS USB stick and go through the installer as in [Installing FlakeOS](02-getting-started.md). The only difference comes after you select your disk: you're given the option of **Free space install**. Select it to keep the installer from wiping the full disk.

![The installer with "Free space install (alongside existing data)" selected](images/dual-boot-5.webp)

Confirm that everything looks good and wait for the install to finish like normal.

![The installer asking to confirm installing FlakeOS in the 50 GB of free space](images/dual-boot-6.webp)

## Choosing your OS at boot

How you pick between FlakeOS and Windows depends on your bootloader, the small program that starts the operating system. Run `flakeos boot backend` to see which one you have:

| It prints | How to get to Windows |
| --- | --- |
| `systemd-boot` | Windows shows up in the boot menu by itself. If the menu doesn't appear, hold `Space` while the computer starts. If Windows isn't listed, pick Windows Boot Manager from your computer's own boot menu instead. |
| `limine` | Run `limine-scan` to add Windows to the menu. Press any key as soon as Limine starts to open the menu. |

## Turning BitLocker back on

If you turn BitLocker back on later, start Windows from your computer's own boot menu rather than FlakeOS's. Started from FlakeOS's menu, Windows asks for its BitLocker recovery key.

And if you set up Secure Boot afterwards, [suspend BitLocker](49-security.md#windows-and-bitlocker) before you do.

## Reinstalling Windows

If this computer shipped with Windows, its product key is stored in the firmware. Run `flakeos windows key` to print it, so you can activate Windows again if you ever reinstall it on this machine.
