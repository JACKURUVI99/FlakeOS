# Polecenie flakeos

FlakeOS zazwyczaj steruje się za pomocą skrótów klawiszowych i menu FlakeOS (`Super + Space`). Ale wszystko, co one robią, jest też poleceniem, które możesz wpisać w terminalu: `flakeos`, CLI (command-line interface) FlakeOS. Jest to szczególnie przydatne w przypadku skryptów, własnych skrótów klawiszowych oraz gdy agent AI pracuje z tobą nad dostosowywaniem lub konfiguracją.

Wszystko, co jest dostępne, możesz zobaczyć, uruchamiając `flakeos` w terminalu.

Wygląda to mniej więcej tak:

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

A w każdą grupę możesz zagłębić się jeszcze bardziej:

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

Prawdziwe dane wyjściowe zawierają też listę opcji, które przyjmuje każde polecenie.

Każde polecenie przyjmuje też `--help`, niezależnie od tego, czy zapytasz o całą grupę (`flakeos capture --help`), czy o pojedyncze polecenie (`flakeos capture screenshot --help`).

### Otwieranie menu z terminala

Menu FlakeOS również da się obsługiwać skryptowo, co przydaje się przy własnych skrótach klawiszowych. `flakeos menu` otwiera je na poziomie głównym, a ty możesz przejść od razu do dowolnego miejsca w drzewie, nazywając je: `flakeos menu summon appearance.theme` przechodzi prosto do wyboru motywu, `flakeos menu toggle system` otwiera menu systemowe i zamyka je ponownie, jeśli jest już otwarte, a `flakeos menu close` je chowa.

### Diagnostyka

Uruchom `flakeos debug --no-sudo --print`, aby wypisać dane diagnostyczne i zapisać `/tmp/flakeos-debug.log` bez monitu o sudo. Więcej informacji znajdziesz w sekcji [rozwiązywanie problemów](50-troubleshooting.md).
