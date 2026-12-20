# Comanda flakeos

FlakeOS este de obicei controlat prin tastele rapide și meniul FlakeOS (`Super + Space`). Dar tot ce fac acestea este și o comandă pe care o poți tasta în terminal: `flakeos`, CLI-ul (command-line interface) al FlakeOS. Acest lucru este deosebit de util pentru scripturi, pentru propriile tale taste rapide și atunci când ai un agent AI care lucrează cu tine la personalizare sau configurare.

Poți vedea tot ce este disponibil rulând `flakeos` în terminal.

Arată cam așa:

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

Și poți aprofunda fiecare grup:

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

Ieșirea reală listează și opțiunile pe care le acceptă fiecare comandă.

Fiecare comandă acceptă și `--help`, indiferent dacă întrebi un grup întreg (`flakeos capture --help`) sau o singură comandă (`flakeos capture screenshot --help`).

### Deschiderea meniului din terminal

Meniul FlakeOS poate fi folosit și în scripturi, ceea ce este util pentru propriile tale taste rapide. `flakeos menu` îl deschide la rădăcină și poți sări direct în orice punct al arborelui numindu-l: `flakeos menu summon appearance.theme` merge direct la selectorul de teme, `flakeos menu toggle system` deschide meniul de sistem și îl închide din nou dacă este deja deschis, iar `flakeos menu close` îl închide.

### Diagnosticare

Rulează `flakeos debug --no-sudo --print` pentru a afișa informațiile de diagnosticare și a scrie `/tmp/flakeos-debug.log` fără o solicitare sudo. Vezi [depanare](50-troubleshooting.md) pentru mai multe detalii.
