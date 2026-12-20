# flakeos 명령어

FlakeOS는 보통 단축키와 FlakeOS 메뉴(`Super + Space`)로 제어합니다. 하지만 이들이 하는 모든 것은 터미널에 입력할 수 있는 명령이기도 합니다: `flakeos`, FlakeOS의 CLI(명령줄 인터페이스)입니다. 이는 스크립트, 나만의 단축키, 그리고 AI 에이전트와 함께 사용자 지정이나 설정을 작업할 때 특히 유용합니다.

터미널에서 `flakeos`를 실행하면 사용 가능한 모든 것을 볼 수 있습니다.

대략 이런 모습입니다:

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

그리고 모든 그룹을 더 깊이 파고들 수 있습니다:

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

실제 출력에는 각 명령이 받는 옵션도 나열됩니다.

모든 명령은 `--help`도 받습니다. 전체 그룹(`flakeos capture --help`)에 대해 묻든 단일 명령(`flakeos capture screenshot --help`)에 대해 묻든 마찬가지입니다.

### 터미널에서 메뉴 열기

FlakeOS 메뉴도 스크립트로 제어할 수 있어 나만의 단축키에 편리합니다. `flakeos menu`는 루트에서 메뉴를 열고, 이름을 지정하면 트리의 어느 지점으로든 바로 이동할 수 있습니다: `flakeos menu summon appearance.theme`는 테마 선택기로 바로 이동하고, `flakeos menu toggle system`은 시스템 메뉴를 열며 이미 열려 있으면 다시 닫고, `flakeos menu close`는 메뉴를 닫습니다.

### 진단

sudo 프롬프트 없이 진단을 출력하고 `/tmp/flakeos-debug.log`를 쓰려면 `flakeos debug --no-sudo --print`를 실행하세요. 자세한 내용은 [문제 해결](50-troubleshooting.md)을 참조하세요.
