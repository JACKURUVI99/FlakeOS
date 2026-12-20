# Het flakeos-commando

FlakeOS wordt meestal bediend via de sneltoetsen en het FlakeOS-menu (`Super + Space`). Maar alles wat ze doen is ook een commando dat je in de terminal kunt typen: `flakeos`, de CLI (command-line interface) van FlakeOS. Dit is vooral handig voor scripts, voor je eigen sneltoetsen, en wanneer je een AI-agent met je laat meewerken aan aanpassingen of configuratie.

Je kunt alles wat beschikbaar is zien door `flakeos` in de terminal uit te voeren.

Het ziet er ongeveer zo uit:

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

En je kunt dieper in elke groep duiken:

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

De echte uitvoer vermeldt ook de opties die elk commando accepteert.

Elk commando accepteert ook `--help`, of je nu een hele groep vraagt (`flakeos capture --help`) of een enkel commando (`flakeos capture screenshot --help`).

### Het menu openen vanuit de terminal

Het FlakeOS-menu is ook scriptbaar, wat handig is voor je eigen sneltoetsen. `flakeos menu` opent het bij de root, en je kunt direct naar elk punt in de boom springen door het te benoemen: `flakeos menu summon appearance.theme` gaat direct naar de themakiezer, `flakeos menu toggle system` opent het systeemmenu en sluit het weer als het al open is, en `flakeos menu close` ruimt het op.

### Diagnostiek

Voer `flakeos debug --no-sudo --print` uit om diagnostiek af te drukken en `/tmp/flakeos-debug.log` te schrijven zonder sudo-prompt. Zie [probleemoplossing](50-troubleshooting.md) voor meer informatie.
