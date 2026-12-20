# Amri ya flakeos

FlakeOS kwa kawaida hudhibitiwa kupitia hotkeys na menyu ya FlakeOS (`Super + Space`). Lakini kila kitu wanachofanya pia ni amri unayoweza kuandika katika terminal: `flakeos`, CLI (command-line interface) ya FlakeOS. Hii ni muhimu hasa kwa scripts, kwa hotkeys zako mwenyewe, na unapokuwa na agent ya AI inayofanya kazi nawe kwenye ubinafsishaji au usanidi.

Unaweza kuona kila kitu kinachopatikana kwa kuendesha `flakeos` katika terminal.

Inaonekana kitu kama hiki:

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

Na unaweza kuchimba zaidi katika kila kikundi:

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

Matokeo halisi pia huorodhesha chaguo ambazo kila amri inachukua.

Kila amri pia inachukua `--help`, iwe unauliza kikundi kizima (`flakeos capture --help`) au amri moja (`flakeos capture screenshot --help`).

### Kufungua menyu kutoka katika terminal

Menyu ya FlakeOS pia inaweza kuendeshwa kwa script, jambo ambalo ni muhimu kwa hotkeys zako mwenyewe. `flakeos menu` huifungua katika mzizi, na unaweza kuruka moja kwa moja hadi sehemu yoyote katika mti kwa kuitaja: `flakeos menu summon appearance.theme` huenda moja kwa moja kwenye kichagua mandhari, `flakeos menu toggle system` hufungua menyu ya mfumo na kuifunga tena ikiwa tayari iko wazi, na `flakeos menu close` huiweka kando.

### Uchunguzi

Endesha `flakeos debug --no-sudo --print` ili kuchapisha uchunguzi na kuandika `/tmp/flakeos-debug.log` bila ombi la sudo. Tazama [utatuzi wa matatizo](50-troubleshooting.md) kwa maelezo zaidi.
