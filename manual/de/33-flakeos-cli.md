# Der flakeos-Befehl

FlakeOS wird normalerweise über die Hotkeys und das FlakeOS-Menü (`Super + Space`) gesteuert. Aber alles, was sie tun, ist auch ein Befehl, den du im Terminal eingeben kannst: `flakeos`, FlakeOSs CLI (command-line interface). Das ist besonders hilfreich für Skripte, für deine eigenen Hotkeys und wenn ein KI-Agent mit dir an Anpassungen oder an der Konfiguration arbeitet.

Du kannst alles sehen, was verfügbar ist, indem du `flakeos` im Terminal ausführst.

Es sieht in etwa so aus:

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

Und du kannst bei jeder Gruppe tiefer einsteigen:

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

Die echte Ausgabe listet auch die Optionen auf, die jeder Befehl entgegennimmt.

Jeder Befehl nimmt auch `--help` entgegen, egal, ob du eine ganze Gruppe abfragst (`flakeos capture --help`) oder einen einzelnen Befehl (`flakeos capture screenshot --help`).

### Das Menü vom Terminal aus öffnen

Das FlakeOS-Menü ist ebenfalls skriptbar, was für deine eigenen Hotkeys praktisch ist. `flakeos menu` öffnet es auf der obersten Ebene, und du kannst direkt zu jedem Punkt im Baum springen, indem du ihn benennst: `flakeos menu summon appearance.theme` geht direkt zur Theme-Auswahl, `flakeos menu toggle system` öffnet das Systemmenü und schließt es wieder, wenn es bereits geöffnet ist, und `flakeos menu close` räumt es weg.

### Diagnose

Führe `flakeos debug --no-sudo --print` aus, um Diagnosen auszugeben und `/tmp/flakeos-debug.log` ohne sudo-Abfrage zu schreiben. Mehr dazu unter [Fehlerbehebung](50-troubleshooting.md).
