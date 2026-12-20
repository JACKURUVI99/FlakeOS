# La commande flakeos

FlakeOS se pilote habituellement via les raccourcis clavier et le menu FlakeOS (`Super + Space`). Mais tout ce qu'ils font est aussi une commande que vous pouvez taper dans le terminal : `flakeos`, la CLI (command-line interface) d'FlakeOS. C'est particulièrement utile pour les scripts, pour vos propres raccourcis clavier, et lorsque vous faites travailler un agent IA avec vous sur la personnalisation ou la configuration.

Vous pouvez voir tout ce qui est disponible en exécutant `flakeos` dans le terminal.

Cela ressemble à quelque chose comme ceci :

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

Et vous pouvez approfondir chaque groupe :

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

La sortie réelle liste aussi les options acceptées par chaque commande.

Chaque commande accepte aussi `--help`, que vous interrogiez un groupe entier (`flakeos capture --help`) ou une seule commande (`flakeos capture screenshot --help`).

### Ouvrir le menu depuis le terminal

Le menu FlakeOS est également scriptable, ce qui est pratique pour vos propres raccourcis clavier. `flakeos menu` l'ouvre à la racine, et vous pouvez accéder directement à n'importe quel point de l'arborescence en le nommant : `flakeos menu summon appearance.theme` mène directement au sélecteur de thème, `flakeos menu toggle system` ouvre le menu système et le referme s'il est déjà affiché, et `flakeos menu close` le masque.

### Diagnostics

Exécutez `flakeos debug --no-sudo --print` pour afficher les diagnostics et écrire `/tmp/flakeos-debug.log` sans invite sudo. Voir [dépannage](50-troubleshooting.md) pour plus d'informations.
