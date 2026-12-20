# Ukaz flakeos

FlakeOS se običajno upravlja z bližnjicami na tipkovnici in menijem FlakeOS (`Super + Space`). Toda vse, kar počneta, je tudi ukaz, ki ga lahko vtipkate v terminal: `flakeos`, FlakeOSjev CLI (vmesnik ukazne vrstice). To je še posebej uporabno za skripte, za vaše lastne bližnjice na tipkovnici in ko vam pri prilagajanju ali konfiguraciji pomaga agent UI.

Vse, kar je na voljo, si lahko ogledate tako, da v terminalu zaženete `flakeos`.

Videti je nekako takole:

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

In v vsako skupino se lahko poglobite še bolj:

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

Dejanski izpis navede tudi možnosti, ki jih sprejme vsak ukaz.

Vsak ukaz sprejme tudi `--help`, ne glede na to, ali vprašate celo skupino (`flakeos capture --help`) ali en sam ukaz (`flakeos capture screenshot --help`).

### Odpiranje menija iz terminala

Meni FlakeOS je mogoče upravljati tudi s skripti, kar prav pride za vaše lastne bližnjice na tipkovnici. `flakeos menu` ga odpre na korenu, s poimenovanjem pa lahko skočite naravnost na katero koli točko v drevesu: `flakeos menu summon appearance.theme` gre naravnost v izbirnik tem, `flakeos menu toggle system` odpre sistemski meni in ga znova zapre, če je že odprt, `flakeos menu close` pa ga pospravi.

### Diagnostika

Zaženite `flakeos debug --no-sudo --print`, da izpišete diagnostiko in zapišete `/tmp/flakeos-debug.log` brez poziva za sudo. Več o tem v [odpravljanje težav](50-troubleshooting.md).
