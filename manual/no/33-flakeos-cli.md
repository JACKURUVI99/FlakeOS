# flakeos-kommandoen

FlakeOS styres vanligvis med hurtigtastene og FlakeOS-menyen (`Super + Space`). Men alt de gjør, er også en kommando du kan skrive i terminalen: `flakeos`, CLI-et (command-line interface) til FlakeOS. Dette er særlig nyttig for skript, for dine egne hurtigtaster, og når du har en AI-agent til å jobbe sammen med deg med tilpasning eller konfigurasjon.

Du kan se alt som er tilgjengelig ved å kjøre `flakeos` i terminalen.

Det ser omtrent slik ut:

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

Og du kan gå dypere inn i hver gruppe:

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

Den faktiske utskriften viser også hvilke alternativer hver kommando tar.

Hver kommando tar også `--help`, enten du spør en hel gruppe (`flakeos capture --help`) eller en enkelt kommando (`flakeos capture screenshot --help`).

### Åpne menyen fra terminalen

FlakeOS-menyen kan også skriptes, noe som er praktisk for dine egne hurtigtaster. `flakeos menu` åpner den på rotnivå, og du kan hoppe rett til et hvilket som helst punkt i treet ved å navngi det: `flakeos menu summon appearance.theme` går rett til temavelgeren, `flakeos menu toggle system` åpner systemmenyen og lukker den igjen hvis den allerede er oppe, og `flakeos menu close` legger den bort.

### Diagnostikk

Kjør `flakeos debug --no-sudo --print` for å skrive ut diagnostikk og skrive `/tmp/flakeos-debug.log` uten en sudo-forespørsel. Se [feilsøking](50-troubleshooting.md) for mer.
