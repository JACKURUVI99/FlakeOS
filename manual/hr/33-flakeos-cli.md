# Naredba flakeos

FlakeOS se obično upravlja putem tipkovničkih prečaca i izbornika FlakeOS (`Super + Space`). Ali sve što oni rade također je naredba koju možete upisati u terminal: `flakeos`, FlakeOSjev CLI (sučelje naredbenog retka). To je posebno korisno za skripte, za vaše vlastite tipkovničke prečace i kada AI agent radi s vama na prilagodbi ili konfiguraciji.

Sve što je dostupno možete vidjeti pokretanjem naredbe `flakeos` u terminalu.

Izgleda otprilike ovako:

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

A možete zaroniti dublje u svaku grupu:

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

Stvarni ispis također navodi opcije koje svaka naredba prima.

Svaka naredba također prima `--help`, bez obzira pitate li cijelu grupu (`flakeos capture --help`) ili jednu naredbu (`flakeos capture screenshot --help`).

### Otvaranje izbornika iz terminala

Izbornik FlakeOS također se može skriptirati, što je zgodno za vaše vlastite tipkovničke prečace. `flakeos menu` otvara ga u korijenu, a možete skočiti izravno na bilo koju točku u stablu imenujući je: `flakeos menu summon appearance.theme` ide izravno na birač tema, `flakeos menu toggle system` otvara izbornik sustava i ponovno ga zatvara ako je već otvoren, a `flakeos menu close` ga uklanja.

### Dijagnostika

Pokrenite `flakeos debug --no-sudo --print` za ispis dijagnostike i zapisivanje `/tmp/flakeos-debug.log` bez sudo upita. Pogledajte [rješavanje problema](50-troubleshooting.md) za više informacija.
