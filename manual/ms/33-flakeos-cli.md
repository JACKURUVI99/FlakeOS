# Perintah flakeos

FlakeOS biasanya dikawal melalui kekunci pintas dan menu FlakeOS (`Super + Space`). Tetapi semua yang dilakukannya juga merupakan perintah yang boleh anda taip dalam terminal: `flakeos`, CLI (command-line interface) FlakeOS. Ini amat berguna untuk skrip, untuk kekunci pintas anda sendiri, dan apabila anda membiarkan ejen AI bekerja dengan anda dalam penyesuaian atau konfigurasi.

Anda boleh melihat semua yang tersedia dengan menjalankan `flakeos` dalam terminal.

Ia kelihatan lebih kurang seperti ini:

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

Dan anda boleh menyelami setiap kumpulan dengan lebih mendalam:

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

Output sebenar turut menyenaraikan pilihan yang diterima oleh setiap perintah.

Setiap perintah turut menerima `--help`, sama ada anda bertanya kepada keseluruhan kumpulan (`flakeos capture --help`) atau satu perintah sahaja (`flakeos capture screenshot --help`).

### Membuka menu daripada terminal

Menu FlakeOS juga boleh diskrip, yang berguna untuk kekunci pintas anda sendiri. `flakeos menu` membukanya pada akar, dan anda boleh melompat terus ke mana-mana titik dalam pepohon dengan menamakannya: `flakeos menu summon appearance.theme` terus pergi ke pemilih tema, `flakeos menu toggle system` membuka menu sistem dan menutupnya semula jika ia sudah dipaparkan, dan `flakeos menu close` menyimpannya.

### Diagnostik

Jalankan `flakeos debug --no-sudo --print` untuk mencetak diagnostik dan menulis `/tmp/flakeos-debug.log` tanpa gesaan sudo. Lihat [penyelesaian masalah](50-troubleshooting.md) untuk maklumat lanjut.
