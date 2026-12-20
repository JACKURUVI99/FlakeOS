# Príkaz flakeos

FlakeOS sa zvyčajne ovláda pomocou klávesových skratiek a ponuky FlakeOS (`Super + Space`). Ale všetko, čo robia, je aj príkaz, ktorý môžete zadať v termináli: `flakeos`, CLI (rozhranie príkazového riadka) FlakeOS. Je to obzvlášť užitočné pre skripty, pre vaše vlastné klávesové skratky a keď s vami spolupracuje AI agent na prispôsobení alebo konfigurácii.

Všetko, čo je k dispozícii, uvidíte spustením `flakeos` v termináli.

Vyzerá to približne takto:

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

A pri každej skupine môžete ísť hlbšie:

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

Skutočný výstup uvádza aj možnosti, ktoré každý príkaz prijíma.

Každý príkaz prijíma aj `--help`, či už sa pýtate na celú skupinu (`flakeos capture --help`), alebo na jeden príkaz (`flakeos capture screenshot --help`).

### Otvorenie ponuky z terminálu

Ponuka FlakeOS je tiež skriptovateľná, čo sa hodí pre vaše vlastné klávesové skratky. `flakeos menu` ju otvorí v koreni a pomenovaním môžete skočiť rovno na ktorýkoľvek bod v strome: `flakeos menu summon appearance.theme` prejde rovno na výber motívu, `flakeos menu toggle system` otvorí systémovú ponuku a znova ju zatvorí, ak už je otvorená, a `flakeos menu close` ju schová.

### Diagnostika

Spustite `flakeos debug --no-sudo --print`, ak chcete vytlačiť diagnostiku a zapísať `/tmp/flakeos-debug.log` bez výzvy na sudo. Viac nájdete v časti [riešenie problémov](50-troubleshooting.md).
