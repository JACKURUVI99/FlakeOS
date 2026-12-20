# flakeos コマンド

FlakeOS は通常、ホットキーと FlakeOS メニュー（`Super + Space`）で操作します。しかし、それらで行えることはすべて、ターミナルで入力できるコマンドでもあります：`flakeos`、FlakeOS の CLI (command-line interface) です。これは特に、スクリプト用、自分専用のホットキー用、そして AI エージェントにカスタマイズや設定を手伝ってもらうときに役立ちます。

ターミナルで `flakeos` を実行すれば、利用できるものすべてが表示されます。

大体こんな感じです：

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

そして、すべてのグループについてさらに詳しく見られます：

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

実際の出力には、各コマンドが受け付けるオプションも一覧表示されます。

すべてのコマンドは `--help` も受け付けます。グループ全体を指定する場合（`flakeos capture --help`）でも、個別のコマンドを指定する場合（`flakeos capture screenshot --help`）でも使えます。

### ターミナルからメニューを開く

FlakeOS メニューはスクリプトからも操作でき、自分専用のホットキーに便利です。`flakeos menu` はルートで開きます。名前を指定すれば、ツリー内の任意の場所に直接移動できます：`flakeos menu summon appearance.theme` はテーマピッカーに直接移動し、`flakeos menu toggle system` はシステムメニューを開き、すでに開いている場合は閉じます。そして `flakeos menu close` で片付けられます。

### 診断

`flakeos debug --no-sudo --print` を実行すると、sudo プロンプトなしで診断情報を表示し、`/tmp/flakeos-debug.log` に書き込みます。詳しくは [トラブルシューティング](50-troubleshooting.md) を参照してください。
