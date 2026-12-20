# פקודת flakeos

בדרך כלל שולטים ב-FlakeOS באמצעות מקשי הקיצור ותפריט FlakeOS (`Super + Space`). אבל כל מה שהם עושים הוא גם פקודה שאפשר להקליד בטרמינל: `flakeos`, ה-CLI (ממשק שורת הפקודה) של FlakeOS. זה שימושי במיוחד עבור סקריפטים, עבור מקשי קיצור משלך, וכשסוכן AI עובד איתך על התאמה אישית או על הגדרות.

אפשר לראות את כל מה שזמין על ידי הרצת `flakeos` בטרמינל.

זה נראה בערך כך:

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

ואפשר לצלול עמוק יותר לתוך כל קבוצה:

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

הפלט האמיתי מפרט גם את האפשרויות שכל פקודה מקבלת.

כל פקודה מקבלת גם `--help`, בין אם מבקשים קבוצה שלמה (`flakeos capture --help`) ובין אם פקודה בודדת (`flakeos capture screenshot --help`).

### פתיחת התפריט מהטרמינל

גם את תפריט FlakeOS אפשר להפעיל באמצעות סקריפט, וזה נוח עבור מקשי קיצור משלך. `flakeos menu` פותח אותו בשורש, ואפשר לקפוץ ישר לכל נקודה בעץ על ידי ציון שמה: `flakeos menu summon appearance.theme` עובר ישר לבורר ערכות הנושא, `flakeos menu toggle system` פותח את תפריט המערכת וסוגר אותו שוב אם הוא כבר פתוח, ו-`flakeos menu close` מסתיר אותו.

### אבחון

הריצו את `flakeos debug --no-sudo --print` כדי להדפיס פרטי אבחון ולכתוב את `/tmp/flakeos-debug.log` בלי בקשת sudo. ראו [פתרון בעיות](50-troubleshooting.md) למידע נוסף.
