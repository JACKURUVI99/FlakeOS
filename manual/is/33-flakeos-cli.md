# `flakeos`-skipunin

FlakeOS er venjulega stjórnað með flýtilyklunum og FlakeOS-valmyndinni (`Super + Space`). En allt sem þau gera er líka skipun sem þú getur slegið inn í terminal: `flakeos`, CLI (command-line interface) FlakeOS. Þetta er sérstaklega gagnlegt fyrir skriptur, fyrir þína eigin flýtilykla og þegar þú lætur gervigreindaragent vinna með þér að sérstillingum eða uppsetningu.

Þú getur séð allt sem er í boði með því að keyra `flakeos` í terminal.

Það lítur einhvern veginn svona út:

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

Og þú getur kafað dýpra í hvern hóp:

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

Raunverulega úttakið telur líka upp þá valkosti sem hver skipun tekur.

Sérhver skipun tekur líka `--help`, hvort sem þú spyrð um heilan hóp (`flakeos capture --help`) eða eina skipun (`flakeos capture screenshot --help`).

### Að opna valmyndina úr terminal

FlakeOS-valmyndin er líka skriptanleg, sem kemur sér vel fyrir þína eigin flýtilykla. `flakeos menu` opnar hana við rótina og þú getur hoppað beint á hvaða punkt sem er í trénu með því að nefna hann: `flakeos menu summon appearance.theme` fer beint í þemavalið, `flakeos menu toggle system` opnar kerfisvalmyndina og lokar henni aftur ef hún er þegar opin og `flakeos menu close` felur hana.

### Greining

Keyrðu `flakeos debug --no-sudo --print` til að prenta greiningarupplýsingar og skrifa `/tmp/flakeos-debug.log` án sudo-beiðni. Sjá [bilanaleit](50-troubleshooting.md) fyrir meira.
