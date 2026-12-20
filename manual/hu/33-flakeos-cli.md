# Az flakeos parancs

Az FlakeOSt általában a gyorsbillentyűkkel és az FlakeOS menüvel (`Super + Space`) vezérled. De minden, amit ezek tesznek, egy-egy parancs is, amelyet beírhatsz a terminálba: az `flakeos`, az FlakeOS CLI-je (command-line interface). Ez különösen hasznos szkriptekhez, a saját gyorsbillentyűidhez, és amikor egy AI agenttel dolgozol együtt a testreszabáson vagy a konfiguráláson.

Ha lefuttatod az `flakeos` parancsot a terminálban, mindent láthatsz, ami elérhető.

Valahogy így néz ki:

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

És minden csoportba mélyebben is beleáshatsz:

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

A valódi kimenet felsorolja az egyes parancsok által elfogadott opciókat is.

Minden parancs elfogadja a `--help` kapcsolót is, akár egy egész csoportról (`flakeos capture --help`), akár egyetlen parancsról (`flakeos capture screenshot --help`) kérdezel.

### A menü megnyitása a terminálból

Az FlakeOS menü is szkriptelhető, ami jól jön a saját gyorsbillentyűidhez. Az `flakeos menu` a gyökérnél nyitja meg, és a fa bármely pontjára egyenesen odaugorhatsz, ha megnevezed: az `flakeos menu summon appearance.theme` egyenesen a témaválasztóhoz visz, az `flakeos menu toggle system` megnyitja a rendszermenüt, és újra bezárja, ha már nyitva van, az `flakeos menu close` pedig eltünteti.

### Diagnosztika

Futtasd az `flakeos debug --no-sudo --print` parancsot a diagnosztika kiírásához és a `/tmp/flakeos-debug.log` megírásához sudo prompt nélkül. További részletekért lásd a [hibaelhárítás](50-troubleshooting.md) oldalt.
