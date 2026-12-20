# flakeos-kommandoen

FlakeOS styres normalt via genvejstasterne og FlakeOS-menuen (`Super + Space`). Men alt, hvad de gør, er også en kommando, du kan skrive i terminalen: `flakeos`, FlakeOSs CLI (command-line interface). Det er især nyttigt til scripts, til dine egne genvejstaster, og når du har en AI-agent til at arbejde sammen med dig om tilpasning eller konfiguration.

Du kan se alt, hvad der er tilgængeligt, ved at køre `flakeos` i terminalen.

Det ser nogenlunde sådan her ud:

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

Og du kan dykke dybere ned i hver eneste gruppe:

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

Det rigtige output viser også de indstillinger, hver kommando tager.

Hver kommando tager også `--help`, uanset om du spørger en hel gruppe (`flakeos capture --help`) eller en enkelt kommando (`flakeos capture screenshot --help`).

### Sådan åbner du menuen fra terminalen

FlakeOS-menuen kan også scriptes, hvilket er praktisk til dine egne genvejstaster. `flakeos menu` åbner den ved roden, og du kan springe direkte til ethvert punkt i træet ved at navngive det: `flakeos menu summon appearance.theme` går direkte til temavælgeren, `flakeos menu toggle system` åbner systemmenuen og lukker den igen, hvis den allerede er oppe, og `flakeos menu close` lukker den.

### Diagnostik

Kør `flakeos debug --no-sudo --print` for at udskrive diagnostik og skrive `/tmp/flakeos-debug.log` uden en sudo-prompt. Se [fejlfinding](50-troubleshooting.md) for mere.
