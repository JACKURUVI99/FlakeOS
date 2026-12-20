# Komanda flakeos

FlakeOS paprastai valdoma sparčiaisiais klavišais ir FlakeOS meniu (`Super + Space`). Tačiau viskas, ką jie daro, yra ir komanda, kurią galite įvesti terminale: `flakeos`, FlakeOS CLI (komandinės eilutės sąsaja). Tai ypač praverčia scenarijams, jūsų pačių sparčiesiems klavišams ir kai AI agentas dirba kartu su jumis pritaikant ar konfigūruojant sistemą.

Viską, kas prieinama, galite pamatyti terminale paleidę `flakeos`.

Tai atrodo maždaug taip:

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

Ir galite gilintis į kiekvieną grupę:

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

Tikroji išvestis taip pat išvardija kiekvienos komandos priimamas parinktis.

Kiekviena komanda taip pat priima `--help`, nesvarbu, ar klausiate visos grupės (`flakeos capture --help`), ar vienos komandos (`flakeos capture screenshot --help`).

### Meniu atidarymas iš terminalo

FlakeOS meniu taip pat galima valdyti scenarijais, o tai praverčia jūsų pačių sparčiesiems klavišams. `flakeos menu` atidaro jį nuo šaknies, o jūs galite pereiti tiesiai į bet kurią medžio vietą ją įvardydami: `flakeos menu summon appearance.theme` nukelia tiesiai į temų rinkiklį, `flakeos menu toggle system` atidaro sistemos meniu ir vėl jį uždaro, jei jis jau atidarytas, o `flakeos menu close` jį pašalina.

### Diagnostika

Paleiskite `flakeos debug --no-sudo --print`, kad išspausdintumėte diagnostiką ir įrašytumėte `/tmp/flakeos-debug.log` be sudo raginimo. Daugiau žr. [trikčių šalinimas](50-troubleshooting.md).
