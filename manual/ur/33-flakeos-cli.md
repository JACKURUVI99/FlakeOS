# flakeos کمانڈ

FlakeOS عام طور پر ہاٹ کیز اور FlakeOS مینو (`Super + Space`) کے ذریعے کنٹرول کیا جاتا ہے۔ لیکن وہ جو کچھ بھی کرتے ہیں، وہ سب ایک کمانڈ بھی ہے جسے آپ ٹرمینل میں ٹائپ کر سکتے ہیں: `flakeos`، FlakeOS کی CLI (command-line interface)۔ یہ خاص طور پر اسکرپٹس کے لیے، آپ کی اپنی ہاٹ کیز کے لیے، اور اس وقت مفید ہے جب آپ کسی AI agent سے حسبِ منشا تبدیلی یا ترتیب پر اپنے ساتھ کام کروا رہے ہوں۔

آپ ٹرمینل میں `flakeos` چلا کر دستیاب ہر چیز دیکھ سکتے ہیں۔

یہ کچھ اس طرح نظر آتا ہے:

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

اور آپ ہر گروپ میں مزید گہرائی تک جا سکتے ہیں:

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

اصل آؤٹ پٹ میں ہر کمانڈ کے اختیارات بھی درج ہوتے ہیں۔

ہر کمانڈ `--help` بھی لیتی ہے، خواہ آپ پورے گروپ کے بارے میں پوچھیں (`flakeos capture --help`) یا ایک ہی کمانڈ کے بارے میں (`flakeos capture screenshot --help`)۔

### ٹرمینل سے مینو کھولنا

FlakeOS مینو کو بھی اسکرپٹ کے ذریعے چلایا جا سکتا ہے، جو آپ کی اپنی ہاٹ کیز کے لیے کارآمد ہے۔ `flakeos menu` اسے جڑ سے کھولتا ہے، اور آپ اس کا نام بتا کر درخت کے کسی بھی مقام پر سیدھا جا سکتے ہیں: `flakeos menu summon appearance.theme` سیدھا تھیم منتخب کرنے والے حصے پر لے جاتا ہے، `flakeos menu toggle system` سسٹم مینو کھولتا ہے اور اگر وہ پہلے سے کھلا ہو تو اسے دوبارہ بند کر دیتا ہے، اور `flakeos menu close` اسے ہٹا دیتا ہے۔

### تشخیص

تشخیصی معلومات پرنٹ کرنے اور sudo کے اشارے کے بغیر `/tmp/flakeos-debug.log` لکھنے کے لیے `flakeos debug --no-sudo --print` چلائیں۔ مزید کے لیے [خرابیوں کا حل](50-troubleshooting.md) دیکھیں۔
