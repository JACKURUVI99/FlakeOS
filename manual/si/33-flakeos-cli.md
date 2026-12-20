# flakeos විධානය

FlakeOS සාමාන්‍යයෙන් පාලනය කරන්නේ hotkeys සහ FlakeOS menu එක (`Super + Space`) හරහාය. නමුත් ඒවා කරන සියල්ලම terminal එකේ ඔබට type කළ හැකි විධානයක් ද වේ: `flakeos`, එය FlakeOS හි CLI (command-line interface) එකයි. මෙය scripts සඳහා, ඔබේම hotkeys සඳහා, සහ අභිරුචිකරණය හෝ වින්‍යාසය සම්බන්ධයෙන් AI agent කෙනෙකු ඔබ සමඟ වැඩ කරන විට විශේෂයෙන් උපකාරී වේ.

Terminal එකේ `flakeos` ධාවනය කිරීමෙන් ලබා ගත හැකි සියල්ල ඔබට දැක ගත හැකිය.

එය මේ වගේ දෙයක් ලෙස පෙනේ:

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

තවද ඔබට සෑම group එකක් ගැනම ගැඹුරින් සොයා බැලිය හැකිය:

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

සැබෑ ප්‍රතිදානයේ එක් එක් විධානය ගන්නා options ද ලැයිස්තුගත කෙරේ.

ඔබ සම්පූර්ණ group එකක් (`flakeos capture --help`) හෝ තනි විධානයක් (`flakeos capture screenshot --help`) ඇසුවත්, සෑම විධානයක්ම `--help` ද ගනියි.

### Terminal එකෙන් menu එක විවෘත කිරීම

FlakeOS menu එක script කළ හැකි දෙයක් ද වන අතර, එය ඔබේම hotkeys සඳහා ප්‍රයෝජනවත් වේ. `flakeos menu` එය root එකෙන් විවෘත කරයි, තවද එය නම් කිරීමෙන් ඔබට ගසේ ඕනෑම ස්ථානයකට කෙලින්ම යා හැකිය: `flakeos menu summon appearance.theme` කෙලින්ම theme picker එකට යයි, `flakeos menu toggle system` system menu එක විවෘත කරන අතර එය දැනටමත් විවෘතව තිබේ නම් එය නැවත වසා දමයි, තවද `flakeos menu close` එය ඉවත් කරයි.

### රෝග විනිශ්චය

Sudo prompt එකක් නොමැතිව diagnostics මුද්‍රණය කිරීමට සහ `/tmp/flakeos-debug.log` ලිවීමට `flakeos debug --no-sudo --print` ධාවනය කරන්න. වැඩි විස්තර සඳහා [ගැටළු නිරාකරණය](50-troubleshooting.md) බලන්න.
