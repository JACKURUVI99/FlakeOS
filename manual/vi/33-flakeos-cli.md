# Lệnh flakeos

FlakeOS thường được điều khiển qua các phím tắt và menu FlakeOS (`Super + Space`). Nhưng mọi thứ chúng làm cũng đều là một lệnh bạn có thể gõ trong terminal: `flakeos`, CLI (command-line interface) của FlakeOS. Điều này đặc biệt hữu ích cho các script, cho phím tắt của riêng bạn, và khi bạn để một AI agent cùng làm việc với bạn về tùy chỉnh hoặc cấu hình.

Bạn có thể xem mọi thứ hiện có bằng cách chạy `flakeos` trong terminal.

Trông nó đại khái như thế này:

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

Và bạn có thể đào sâu hơn vào từng nhóm:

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

Đầu ra thực tế cũng liệt kê các tùy chọn mà mỗi lệnh nhận.

Mọi lệnh cũng đều nhận `--help`, dù bạn hỏi cả một nhóm (`flakeos capture --help`) hay một lệnh đơn lẻ (`flakeos capture screenshot --help`).

### Mở menu từ terminal

Menu FlakeOS cũng có thể dùng trong script, rất tiện cho các phím tắt của riêng bạn. `flakeos menu` mở nó ở cấp gốc, và bạn có thể nhảy thẳng tới bất kỳ điểm nào trong cây bằng cách gọi tên nó: `flakeos menu summon appearance.theme` đi thẳng tới bộ chọn theme, `flakeos menu toggle system` mở menu hệ thống và đóng nó lại nếu nó đã đang mở, còn `flakeos menu close` thì cất nó đi.

### Chẩn đoán

Chạy `flakeos debug --no-sudo --print` để in thông tin chẩn đoán và ghi vào `/tmp/flakeos-debug.log` mà không cần lời nhắc sudo. Xem thêm tại [khắc phục sự cố](50-troubleshooting.md).
