# Käsk flakeos

FlakeOSt juhitakse tavaliselt kiirklahvide ja FlakeOS menüü kaudu (`Super + Space`). Kuid kõik, mida need teevad, on ka käsk, mille saad terminali tippida: `flakeos`, FlakeOS CLI (käsurealiides). See on eriti abiks skriptide puhul, oma kiirklahvide puhul ja siis, kui AI agent töötab koos sinuga kohandamise või konfigureerimise kallal.

Saad kõike saadaolevat näha, käivitades terminalis `flakeos`.

See näeb välja umbes nii:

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

Ja sa saad iga rühma kohta sügavamale minna:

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

Tegelik väljund loetleb ka iga käsu valikud.

Iga käsk võtab ka `--help`, olenemata sellest, kas küsid terve rühma (`flakeos capture --help`) või ühe käsu (`flakeos capture screenshot --help`) kohta.

### Menüü avamine terminalist

FlakeOS menüü on samuti skriptitav, mis on oma kiirklahvide puhul käepärane. `flakeos menu` avab selle juurtasemel ja sa saad selle nimetamise teel hüpata otse mis tahes kohta puus: `flakeos menu summon appearance.theme` läheb otse teemavalijasse, `flakeos menu toggle system` avab süsteemimenüü ja sulgeb selle uuesti, kui see on juba avatud, ning `flakeos menu close` paneb selle ära.

### Diagnostika

Käivita `flakeos debug --no-sudo --print`, et printida diagnostika ja kirjutada `/tmp/flakeos-debug.log` ilma sudo viibata. Vaata lisateabe saamiseks [tõrkeotsing](50-troubleshooting.md).
