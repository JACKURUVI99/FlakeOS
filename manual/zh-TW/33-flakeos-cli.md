# flakeos 指令

FlakeOS 通常透過熱鍵和 FlakeOS 選單（`Super + Space`）來控制。但它們所做的一切，也都是你可以在終端機中輸入的指令：`flakeos`，也就是 FlakeOS 的 CLI（command-line interface）。這在撰寫腳本、使用你自己的熱鍵，以及讓 AI agent 協助你進行客製化或設定時，特別好用。

在終端機中執行 `flakeos`，就可以看到所有可用的內容。

它看起來大致像這樣：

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

而你可以深入查看每個群組：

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

實際的輸出還會列出每個指令所接受的選項。

每個指令也都接受 `--help`，無論你是詢問整個群組（`flakeos capture --help`）還是單一指令（`flakeos capture screenshot --help`）。

### 從終端機開啟選單

FlakeOS 選單同樣可以透過腳本控制，這對設定你自己的熱鍵來說很方便。`flakeos menu` 會從根目錄開啟選單，而且你只要指定名稱，就能直接跳到樹狀結構中的任何位置：`flakeos menu summon appearance.theme` 會直接前往主題選擇器，`flakeos menu toggle system` 會開啟系統選單，若選單已開啟則會將其關閉，而 `flakeos menu close` 則會將選單收起來。

### 診斷

執行 `flakeos debug --no-sudo --print` 即可印出診斷資訊並寫入 `/tmp/flakeos-debug.log`，且不會出現 sudo 提示。如需更多資訊，請參閱[疑難排解](50-troubleshooting.md)。
