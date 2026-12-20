# دستور flakeos

FlakeOS معمولاً از طریق کلیدهای میانبر و منوی FlakeOS ‏(`Super + Space`) کنترل می‌شود. اما هر کاری که آن‌ها انجام می‌دهند، یک دستور هم هست که می‌توانید در ترمینال تایپ کنید: `flakeos`، رابط خط فرمان (CLI) ‏FlakeOS. این به‌ویژه برای اسکریپت‌ها، برای کلیدهای میانبر خودتان، و وقتی یک ایجنت هوش مصنوعی را برای کمک در شخصی‌سازی یا پیکربندی در کنار خود دارید، مفید است.

می‌توانید با اجرای `flakeos` در ترمینال، همه چیزهای موجود را ببینید.

چیزی شبیه به این است:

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

و می‌توانید در هر گروه عمیق‌تر شوید:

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

خروجی واقعی همچنین گزینه‌هایی را که هر دستور می‌گیرد، فهرست می‌کند.

هر دستور `--help` را هم می‌گیرد، چه از یک گروه کامل بپرسید (`flakeos capture --help`) و چه از یک دستور تکی (`flakeos capture screenshot --help`).

### باز کردن منو از ترمینال

منوی FlakeOS قابل اسکریپت‌نویسی هم هست، که برای کلیدهای میانبر خودتان به کار می‌آید. `flakeos menu` آن را از ریشه باز می‌کند، و می‌توانید با نام بردن از هر نقطه‌ای در درخت، مستقیم به همان‌جا بروید: `flakeos menu summon appearance.theme` مستقیم به انتخاب‌گر تم می‌رود، `flakeos menu toggle system` منوی سیستم را باز می‌کند و اگر از قبل باز باشد، دوباره آن را می‌بندد، و `flakeos menu close` آن را کنار می‌گذارد.

### عیب‌یابی و تشخیص

`flakeos debug --no-sudo --print` را اجرا کنید تا اطلاعات تشخیصی چاپ شود و `/tmp/flakeos-debug.log` بدون درخواست sudo نوشته شود. برای اطلاعات بیشتر [عیب‌یابی](50-troubleshooting.md) را ببینید.
