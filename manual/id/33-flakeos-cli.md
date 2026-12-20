# Perintah flakeos

FlakeOS biasanya dikontrol lewat hotkey dan menu FlakeOS (`Super + Space`). Tapi semua yang mereka lakukan juga adalah perintah yang bisa kamu ketik di terminal: `flakeos`, CLI (command-line interface) milik FlakeOS. Ini sangat berguna untuk skrip, untuk hotkey kamu sendiri, dan saat kamu mengajak agen AI bekerja bersamamu dalam kustomisasi atau konfigurasi.

Kamu bisa melihat semua yang tersedia dengan menjalankan `flakeos` di terminal.

Tampilannya kira-kira seperti ini:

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

Dan kamu bisa menyelami lebih dalam setiap grup:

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

Output aslinya juga mencantumkan opsi yang diterima setiap perintah.

Setiap perintah juga menerima `--help`, baik kamu memintanya untuk satu grup penuh (`flakeos capture --help`) maupun satu perintah tunggal (`flakeos capture screenshot --help`).

### Membuka menu dari terminal

Menu FlakeOS juga bisa diskrip, yang praktis untuk hotkey kamu sendiri. `flakeos menu` membukanya di root, dan kamu bisa langsung melompat ke titik mana pun di pohonnya dengan menyebut namanya: `flakeos menu summon appearance.theme` langsung menuju ke pemilih tema, `flakeos menu toggle system` membuka menu sistem dan menutupnya lagi jika sudah terbuka, dan `flakeos menu close` menyingkirkannya.

### Diagnostik

Jalankan `flakeos debug --no-sudo --print` untuk mencetak diagnostik dan menulis `/tmp/flakeos-debug.log` tanpa prompt sudo. Lihat [pemecahan masalah](50-troubleshooting.md) untuk selengkapnya.
