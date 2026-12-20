# Командата flakeos

FlakeOS обикновено се управлява чрез клавишните комбинации и менюто на FlakeOS (`Super + Space`). Но всичко, което те правят, е и команда, която можете да въведете в терминала: `flakeos`, CLI на FlakeOS (интерфейс на командния ред). Това е особено полезно за скриптове, за собствените ви клавишни комбинации и когато AI агент работи с вас по персонализиране или конфигуриране.

Можете да видите всичко налично, като изпълните `flakeos` в терминала.

Изглежда приблизително така:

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

И можете да навлезете по-дълбоко във всяка група:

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

Истинският изход изброява и опциите, които приема всяка команда.

Всяка команда приема и `--help`, независимо дали питате цяла група (`flakeos capture --help`) или отделна команда (`flakeos capture screenshot --help`).

### Отваряне на менюто от терминала

Менюто на FlakeOS също може да се управлява чрез скриптове, което е удобно за собствените ви клавишни комбинации. `flakeos menu` го отваря в корена, а можете да прескочите направо до всяка точка в дървото, като я посочите: `flakeos menu summon appearance.theme` отива директно до избора на тема, `flakeos menu toggle system` отваря системното меню и го затваря отново, ако вече е отворено, а `flakeos menu close` го прибира.

### Диагностика

Изпълнете `flakeos debug --no-sudo --print`, за да отпечатате диагностика и да запишете `/tmp/flakeos-debug.log` без подкана за sudo. Вижте [отстраняване на неизправности](50-troubleshooting.md) за повече информация.
