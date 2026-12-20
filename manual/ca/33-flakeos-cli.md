# L'ordre flakeos

FlakeOS se sol controlar amb les dreceres de teclat i el menú d'FlakeOS (`Super + Space`). Però tot el que fan també és una ordre que pots escriure al terminal: `flakeos`, la CLI (interfície de línia d'ordres) d'FlakeOS. Això és especialment útil per als scripts, per a les teves pròpies dreceres de teclat i quan fas que un agent d'IA treballi amb tu en la personalització o la configuració.

Pots veure tot el que està disponible executant `flakeos` al terminal.

És semblant a això:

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

I pots aprofundir en cada grup:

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

La sortida real també enumera les opcions que admet cada ordre.

Cada ordre també admet `--help`, tant si preguntes per un grup sencer (`flakeos capture --help`) com per una sola ordre (`flakeos capture screenshot --help`).

### Obrir el menú des del terminal

El menú d'FlakeOS també es pot controlar amb scripts, cosa que va molt bé per a les teves pròpies dreceres de teclat. `flakeos menu` l'obre a l'arrel, i pots saltar directament a qualsevol punt de l'arbre anomenant-lo: `flakeos menu summon appearance.theme` va directe al selector de temes, `flakeos menu toggle system` obre el menú del sistema i el torna a tancar si ja està obert, i `flakeos menu close` el tanca.

### Diagnòstics

Executa `flakeos debug --no-sudo --print` per imprimir els diagnòstics i escriure `/tmp/flakeos-debug.log` sense que et demani sudo. Consulta [resolució de problemes](50-troubleshooting.md) per a més informació.
