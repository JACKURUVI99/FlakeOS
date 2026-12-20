# Kommandot flakeos

FlakeOS styrs vanligtvis via snabbtangenterna och FlakeOS-menyn (`Super + Space`). Men allt de gör är också ett kommando du kan skriva i terminalen: `flakeos`, FlakeOSs CLI (command-line interface). Detta är särskilt användbart för skript, för dina egna snabbtangenter och när du låter en AI-agent arbeta tillsammans med dig med anpassning eller konfiguration.

Du kan se allt som är tillgängligt genom att köra `flakeos` i terminalen.

Det ser ut ungefär så här:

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

Och du kan gå djupare in i varje grupp:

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

Den verkliga utdatan listar också de alternativ som varje kommando tar.

Varje kommando tar också `--help`, oavsett om du frågar en hel grupp (`flakeos capture --help`) eller ett enskilt kommando (`flakeos capture screenshot --help`).

### Öppna menyn från terminalen

FlakeOS-menyn går också att styra med skript, vilket är praktiskt för dina egna snabbtangenter. `flakeos menu` öppnar den vid roten, och du kan hoppa direkt till valfri punkt i trädet genom att namnge den: `flakeos menu summon appearance.theme` går direkt till temaväljaren, `flakeos menu toggle system` öppnar systemmenyn och stänger den igen om den redan är uppe, och `flakeos menu close` stänger den.

### Diagnostik

Kör `flakeos debug --no-sudo --print` för att skriva ut diagnostik och skriva `/tmp/flakeos-debug.log` utan en sudo-prompt. Se [felsökning](50-troubleshooting.md) för mer.
