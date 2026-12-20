# flakeos-komento

FlakeOSa ohjataan yleensä pikanäppäimillä ja FlakeOS-valikolla (`Super + Space`). Mutta kaikki, mitä ne tekevät, on myös komento, jonka voit kirjoittaa terminaaliin: `flakeos`, FlakeOSn CLI (komentoriviliittymä). Tämä on erityisen hyödyllistä skripteille, omille pikanäppäimillesi ja silloin, kun annat tekoälyagentin työskennellä kanssasi mukautusten tai määritysten parissa.

Näet kaiken saatavilla olevan suorittamalla `flakeos` terminaalissa.

Se näyttää suunnilleen tältä:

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

Ja voit sukeltaa syvemmälle jokaiseen ryhmään:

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

Todellinen tuloste luettelee myös kunkin komennon hyväksymät valitsimet.

Jokainen komento hyväksyy myös `--help`-valitsimen, kysyitpä sitä koko ryhmältä (`flakeos capture --help`) tai yksittäiseltä komennolta (`flakeos capture screenshot --help`).

### Valikon avaaminen terminaalista

FlakeOS-valikko on myös skriptattavissa, mikä on kätevää omia pikanäppäimiäsi varten. `flakeos menu` avaa sen juuresta, ja voit hypätä suoraan mihin tahansa kohtaan puussa nimeämällä sen: `flakeos menu summon appearance.theme` siirtyy suoraan teemanvalitsimeen, `flakeos menu toggle system` avaa järjestelmävalikon ja sulkee sen uudelleen, jos se on jo auki, ja `flakeos menu close` sulkee sen.

### Diagnostiikka

Suorita `flakeos debug --no-sudo --print` tulostaaksesi diagnostiikan ja kirjoittaaksesi `/tmp/flakeos-debug.log` ilman sudo-kehotetta. Katso lisätietoja kohdasta [vianmääritys](50-troubleshooting.md).
