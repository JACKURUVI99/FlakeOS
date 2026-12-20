# Команда flakeos

FlakeOS се обично контролише преко пречица и FlakeOS менија (`Super + Space`). Али све што они раде је и команда коју можете да откуцате у терминалу: `flakeos`, FlakeOS-јев CLI (интерфејс командне линије). Ово је посебно корисно за скрипте, за ваше сопствене пречице и када вам AI агент помаже око прилагођавања или конфигурисања.

Све што је доступно можете да видите покретањем `flakeos` у терминалу.

Изгледа отприлике овако:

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

И можете да зароните дубље у сваку групу:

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

Прави излаз такође наводи опције које свака команда прихвата.

Свака команда такође прихвата `--help`, било да питате целу групу (`flakeos capture --help`) или појединачну команду (`flakeos capture screenshot --help`).

### Отварање менија из терминала

FlakeOS менијем се такође може управљати скриптама, што је згодно за ваше сопствене пречице. `flakeos menu` га отвара у корену, а можете да скочите директно на било коју тачку у стаблу тако што ћете је именовати: `flakeos menu summon appearance.theme` иде право на бирач тема, `flakeos menu toggle system` отвара системски мени и поново га затвара ако је већ отворен, а `flakeos menu close` га склања.

### Дијагностика

Покрените `flakeos debug --no-sudo --print` да бисте одштампали дијагностику и записали `/tmp/flakeos-debug.log` без захтева за sudo. Погледајте [решавање проблема](50-troubleshooting.md) за више информација.
