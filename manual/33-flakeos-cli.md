# The flakeos Command

FlakeOS is usually controlled through the hotkeys and the FlakeOS menu (`Super + Space`). But everything they do is also a command you can type in the terminal: `flakeos`, FlakeOS's CLI (command-line interface). This is particularly helpful for scripts, for your own hotkeys, and when you're having an AI agent work with you on customization or configuration.

You can see everything that's available by running `flakeos` in the terminal.

It looks something like this:

```
~ ❯ flakeos
FlakeOS command center

Usage:
  flakeos <command> [args...]
  flakeos commands [--all] [--json] [--check]
  flakeos <group> --help
  flakeos <group> <command> --help

Common commands:
  flakeos update              Update FlakeOS and system packages
  flakeos theme list          List available themes
  flakeos theme set <name>    Apply a theme
  flakeos font list           List available fonts
  flakeos screenshot          Take a screenshot
  flakeos-debug               Print debugging information

Groups:
  agent          AI coding agents, their usage, and subscription accounts
  ascii          Text drawn as ASCII art
  audio          Audio input and output controls
  bar            FlakeOS shell bar layout and settings
  battery        Battery status helpers
  bluetooth      Bluetooth device controls
  boot           Boot loader, boot images and snapshot boot entries
  branding       About and screensaver branding
  brightness     Display and keyboard brightness
  camera         Webcam relay and image tuning
  capture        Screenshots and screen recording
  channel        FlakeOS release channel management
  cmd            Command and shortcut helpers
  crash          Crash notification controls
  ...
```

And you can dive deeper on every group:

```
~ ❯ flakeos capture
Capture commands — Screenshots and screen recording:
  flakeos capture color              Pick a color from the screen and copy it to the clipboard
  flakeos capture qr                 Decode a QR code from a screenshot region
  flakeos capture screenrecording    Start or stop screen recording
  flakeos capture screenshot         Take a screenshot
  flakeos capture text               Extract text from a screenshot region with OCR
  flakeos capture webcam resize      Resize the active webcam recording overlay
  ...
```

The real output also lists the options each command takes.

Every command takes `--help` too, whether you ask a whole group (`flakeos capture --help`) or a single command (`flakeos capture screenshot --help`).

### Opening the menu from the terminal

The FlakeOS menu is scriptable as well, which is handy for your own hotkeys. `flakeos menu` opens it at the root, and you can jump straight to any point in the tree by naming it: `flakeos menu summon appearance.theme` goes right to the theme picker, `flakeos menu toggle system` opens the system menu and closes it again if it's already up, and `flakeos menu close` puts it away.

### Diagnostics

Run `flakeos debug --no-sudo --print` to print diagnostics and write `/tmp/flakeos-debug.log` without a sudo prompt. See [troubleshooting](50-troubleshooting.md) for more.
