# Komanda flakeos

FlakeOS parasti pārvalda ar karstajiem taustiņiem un FlakeOS izvēlni (`Super + Space`). Bet viss, ko tie dara, ir arī komanda, ko vari ierakstīt terminālī: `flakeos`, FlakeOS CLI (command-line interface). Tas ir īpaši noderīgi skriptiem, saviem karstajiem taustiņiem un tad, kad kopā ar tevi pie pielāgošanas vai konfigurēšanas strādā AI agents.

Visu pieejamo vari redzēt, terminālī palaižot `flakeos`.

Tas izskatās aptuveni šādi:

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

Un vari iedziļināties katrā grupā:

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

Īstajā izvadē ir norādītas arī opcijas, ko katra komanda pieņem.

Arī katra komanda pieņem `--help`, neatkarīgi no tā, vai jautā par veselu grupu (`flakeos capture --help`) vai vienu komandu (`flakeos capture screenshot --help`).

### Izvēlnes atvēršana no termināļa

FlakeOS izvēlni var arī skriptēt, kas noder saviem karstajiem taustiņiem. `flakeos menu` atver to saknē, un vari pāriet tieši uz jebkuru punktu kokā, to nosaucot: `flakeos menu summon appearance.theme` ved tieši uz tēmu atlasītāju, `flakeos menu toggle system` atver sistēmas izvēlni un atkal to aizver, ja tā jau ir atvērta, un `flakeos menu close` to aizver.

### Diagnostika

Palaid `flakeos debug --no-sudo --print`, lai izdrukātu diagnostiku un ierakstītu `/tmp/flakeos-debug.log` bez sudo pieprasījuma. Vairāk skatī [problēmu novēršana](50-troubleshooting.md).
