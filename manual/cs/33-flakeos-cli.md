# Příkaz flakeos

FlakeOS se obvykle ovládá pomocí klávesových zkratek a nabídky FlakeOS (`Super + Space`). Všechno, co dělají, je ale také příkaz, který můžete zadat v terminálu: `flakeos`, CLI FlakeOS (rozhraní příkazového řádku). To se hodí zejména pro skripty, pro vaše vlastní klávesové zkratky a když s vámi na úpravách nebo konfiguraci pracuje AI agent.

Vše, co je k dispozici, si můžete zobrazit spuštěním příkazu `flakeos` v terminálu.

Vypadá to nějak takto:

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

A u každé skupiny můžete jít více do hloubky:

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

Skutečný výstup také uvádí volby, které každý příkaz přijímá.

Každý příkaz také přijímá `--help`, ať už se zeptáte na celou skupinu (`flakeos capture --help`), nebo na jeden příkaz (`flakeos capture screenshot --help`).

### Otevření nabídky z terminálu

Nabídka FlakeOS je také skriptovatelná, což se hodí pro vaše vlastní klávesové zkratky. Příkaz `flakeos menu` ji otevře v kořenu a zadáním názvu můžete přejít rovnou na libovolné místo ve stromu: `flakeos menu summon appearance.theme` přejde přímo do výběru motivu, `flakeos menu toggle system` otevře systémovou nabídku a znovu ji zavře, pokud je už otevřená, a `flakeos menu close` ji zavře.

### Diagnostika

Spuštěním příkazu `flakeos debug --no-sudo --print` vytisknete diagnostiku a zapíšete `/tmp/flakeos-debug.log` bez výzvy sudo. Další informace najdete v části [řešení potíží](50-troubleshooting.md).
