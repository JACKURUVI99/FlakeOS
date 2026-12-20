# Il comando flakeos

FlakeOS di solito si controlla tramite i tasti di scelta rapida e il menu di FlakeOS (`Super + Space`). Ma tutto ciò che fanno è anche un comando che puoi digitare nel terminale: `flakeos`, la CLI (command-line interface) di FlakeOS. È particolarmente utile per gli script, per i tuoi tasti di scelta rapida personalizzati e quando hai un agente AI che lavora con te alla personalizzazione o alla configurazione.

Puoi vedere tutto ciò che è disponibile eseguendo `flakeos` nel terminale.

Ha più o meno questo aspetto:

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

E puoi approfondire ogni gruppo:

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

L'output reale elenca anche le opzioni accettate da ciascun comando.

Anche ogni comando accetta `--help`, sia che tu lo chieda a un intero gruppo (`flakeos capture --help`) sia a un singolo comando (`flakeos capture screenshot --help`).

### Aprire il menu dal terminale

Anche il menu di FlakeOS è scriptabile, il che è comodo per i tuoi tasti di scelta rapida personalizzati. `flakeos menu` lo apre alla radice, e puoi saltare direttamente a qualsiasi punto dell'albero indicandolo per nome: `flakeos menu summon appearance.theme` va dritto al selettore dei temi, `flakeos menu toggle system` apre il menu di sistema e lo richiude se è già aperto, e `flakeos menu close` lo fa sparire.

### Diagnostica

Esegui `flakeos debug --no-sudo --print` per stampare la diagnostica e scrivere `/tmp/flakeos-debug.log` senza una richiesta di sudo. Vedi [risoluzione dei problemi](50-troubleshooting.md) per saperne di più.
