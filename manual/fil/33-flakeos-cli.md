# Ang utos na flakeos

Karaniwang kinokontrol ang FlakeOS sa pamamagitan ng mga hotkey at ng menu ng FlakeOS (`Super + Space`). Ngunit ang lahat ng ginagawa nila ay isa ring utos na maaari mong i-type sa terminal: `flakeos`, ang CLI (command-line interface) ng FlakeOS. Partikular itong kapaki-pakinabang para sa mga script, para sa sarili mong mga hotkey, at kapag may AI agent kang katrabaho sa pag-customize o pag-configure.

Makikita mo ang lahat ng available sa pamamagitan ng pagpapatakbo ng `flakeos` sa terminal.

Ganito ang hitsura nito:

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

At maaari kang sumisid nang mas malalim sa bawat grupo:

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

Inililista rin ng tunay na output ang mga opsyon na tinatanggap ng bawat utos.

Tinatanggap din ng bawat utos ang `--help`, hilingin mo man ito sa isang buong grupo (`flakeos capture --help`) o sa isang utos lang (`flakeos capture screenshot --help`).

### Pagbubukas ng menu mula sa terminal

Nasascript din ang menu ng FlakeOS, na madaling gamitin para sa sarili mong mga hotkey. Binubuksan ito ng `flakeos menu` sa root, at maaari kang tumalon nang diretso sa anumang punto sa tree sa pamamagitan ng pagtukoy dito: dumidiretso ang `flakeos menu summon appearance.theme` sa theme picker, binubuksan ng `flakeos menu toggle system` ang system menu at isinasara itong muli kung nakabukas na ito, at inililigpit ito ng `flakeos menu close`.

### Mga diagnostic

Patakbuhin ang `flakeos debug --no-sudo --print` upang i-print ang mga diagnostic at isulat ang `/tmp/flakeos-debug.log` nang walang sudo prompt. Tingnan ang [pag-troubleshoot](50-troubleshooting.md) para sa karagdagang impormasyon.
