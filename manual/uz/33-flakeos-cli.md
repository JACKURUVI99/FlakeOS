# `flakeos` buyrug'i

FlakeOS odatda tezkor tugmalar va FlakeOS menyusi (`Super + Space`) orqali boshqariladi. Ammo ular bajaradigan barcha ish terminalda terishingiz mumkin bo'lgan buyruq hamdir: `flakeos`, FlakeOS'ning CLI (command-line interface)si. Bu ayniqsa skriptlar uchun, o'zingizning tezkor tugmalaringiz uchun va AI agent siz bilan birga moslashtirish yoki konfiguratsiya ustida ishlayotganda juda qulay.

Mavjud bo'lgan barcha narsalarni terminalda `flakeos` ni ishga tushirish orqali ko'rishingiz mumkin.

Bu taxminan shunday ko'rinadi:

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

Va har bir guruhni chuqurroq o'rganishingiz mumkin:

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

Haqiqiy chiqish har bir buyruq qabul qiladigan variantlarni ham ro'yxatlaydi.

Har bir buyruq `--help` ni ham qabul qiladi, xoh butun guruhni so'rang (`flakeos capture --help`), xoh bitta buyruqni (`flakeos capture screenshot --help`).

### Menyuni terminaldan ochish

FlakeOS menyusini ham skriptlash mumkin, bu o'zingizning tezkor tugmalaringiz uchun qulay. `flakeos menu` uni ildizdan ochadi va siz uni nomlab, daraxtning istalgan nuqtasiga to'g'ridan-to'g'ri o'tishingiz mumkin: `flakeos menu summon appearance.theme` to'g'ridan-to'g'ri mavzu tanlagichga o'tadi, `flakeos menu toggle system` tizim menyusini ochadi va agar u allaqachon ochilgan bo'lsa, uni yana yopadi, `flakeos menu close` esa uni yopib qo'yadi.

### Diagnostika

Diagnostikani chop etish va sudo so'rovisiz `/tmp/flakeos-debug.log` ni yozish uchun `flakeos debug --no-sudo --print` ni ishga tushiring. Batafsil ma'lumot uchun [muammolarni bartaraf etish](50-troubleshooting.md) ga qarang.
