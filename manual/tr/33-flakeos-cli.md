# flakeos Komutu

FlakeOS genellikle kısayol tuşları ve FlakeOS menüsü (`Super + Space`) üzerinden kontrol edilir. Ama bunların yaptığı her şey aynı zamanda terminalde yazabileceğiniz bir komuttur: `flakeos`, FlakeOS'nin CLI'sı (command-line interface). Bu özellikle script'ler için, kendi kısayol tuşlarınız için ve bir AI agent ile birlikte özelleştirme veya yapılandırma üzerinde çalışırken faydalıdır.

Terminalde `flakeos` çalıştırarak mevcut olan her şeyi görebilirsiniz.

Görünümü şöyle bir şeydir:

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

Ve her grubun daha derinine de inebilirsiniz:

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

Gerçek çıktı, her komutun aldığı seçenekleri de listeler.

Her komut `--help` de kabul eder; ister bütün bir grubu (`flakeos capture --help`) ister tek bir komutu (`flakeos capture screenshot --help`) sorun.

### Menüyü terminalden açma

FlakeOS menüsü de script'lenebilir; bu da kendi kısayol tuşlarınız için kullanışlıdır. `flakeos menu` onu kökte açar ve adını vererek ağacın herhangi bir noktasına doğrudan atlayabilirsiniz: `flakeos menu summon appearance.theme` doğrudan tema seçiciye gider, `flakeos menu toggle system` sistem menüsünü açar ve zaten açıksa tekrar kapatır, `flakeos menu close` ise onu kaldırır.

### Tanılama

Tanılamayı yazdırmak ve sudo istemi olmadan `/tmp/flakeos-debug.log` dosyasını yazmak için `flakeos debug --no-sudo --print` çalıştırın. Daha fazlası için bkz. [sorun giderme](50-troubleshooting.md).
