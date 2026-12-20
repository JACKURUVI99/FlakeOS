# Команда flakeos

FlakeOS обычно управляется с помощью горячих клавиш и меню FlakeOS (`Super + Space`). Но всё, что они делают, — это также команда, которую можно ввести в терминале: `flakeos`, CLI FlakeOS (интерфейс командной строки). Это особенно полезно для скриптов, для ваших собственных горячих клавиш и когда ИИ-агент помогает вам с индивидуальной настройкой или конфигурацией.

Вы можете увидеть всё, что доступно, выполнив `flakeos` в терминале.

Выглядит это примерно так:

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

И по каждой группе можно копнуть глубже:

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

В реальном выводе также перечислены параметры, которые принимает каждая команда.

Каждая команда также принимает `--help`, независимо от того, запрашиваете ли вы всю группу (`flakeos capture --help`) или одну команду (`flakeos capture screenshot --help`).

### Открытие меню из терминала

Меню FlakeOS также можно вызывать из скриптов, что удобно для ваших собственных горячих клавиш. `flakeos menu` открывает его в корне, и вы можете перейти прямо к любому пункту дерева, назвав его: `flakeos menu summon appearance.theme` сразу открывает выбор темы, `flakeos menu toggle system` открывает системное меню и снова закрывает его, если оно уже открыто, а `flakeos menu close` убирает его.

### Диагностика

Выполните `flakeos debug --no-sudo --print`, чтобы вывести диагностику и записать `/tmp/flakeos-debug.log` без запроса sudo. Подробнее см. в [устранении неполадок](50-troubleshooting.md).
