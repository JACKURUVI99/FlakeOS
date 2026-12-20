# Команда flakeos

FlakeOS зазвичай керується через гарячі клавіші та меню FlakeOS (`Super + Space`). Але все, що вони роблять, — це також команда, яку можна ввести в терміналі: `flakeos`, CLI (інтерфейс командного рядка) FlakeOS. Це особливо стане в пригоді для скриптів, для власних гарячих клавіш і коли AI-агент допомагає вам із кастомізацією чи конфігурацією.

Побачити все доступне можна, запустивши `flakeos` у терміналі.

Виглядає це приблизно так:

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

І можна заглибитися в кожну групу:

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

У реальному виводі також перелічено параметри, які приймає кожна команда.

Кожна команда також приймає `--help`, чи то для цілої групи (`flakeos capture --help`), чи то для окремої команди (`flakeos capture screenshot --help`).

### Відкриття меню з термінала

Меню FlakeOS також можна викликати зі скриптів, що зручно для власних гарячих клавіш. `flakeos menu` відкриває його в корені, а можна одразу перейти до будь-якого місця в дереві, назвавши його: `flakeos menu summon appearance.theme` одразу відкриває вибір теми, `flakeos menu toggle system` відкриває системне меню і закриває його знову, якщо воно вже відкрите, а `flakeos menu close` ховає його.

### Діагностика

Запустіть `flakeos debug --no-sudo --print`, щоб вивести діагностику та записати `/tmp/flakeos-debug.log` без запиту sudo. Докладніше див. у розділі [усунення несправностей](50-troubleshooting.md).
