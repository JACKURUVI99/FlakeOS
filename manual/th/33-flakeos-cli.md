# คำสั่ง flakeos

โดยปกติแล้ว FlakeOS จะควบคุมผ่านปุ่มลัดและเมนู FlakeOS (`Super + Space`) แต่ทุกอย่างที่ปุ่มลัดและเมนูเหล่านั้นทำ ก็เป็นคำสั่งที่คุณพิมพ์ในเทอร์มินัลได้เช่นกัน: `flakeos` ซึ่งเป็น CLI (command-line interface) ของ FlakeOS สิ่งนี้มีประโยชน์เป็นพิเศษสำหรับสคริปต์ สำหรับปุ่มลัดของคุณเอง และเมื่อคุณให้ AI agent ช่วยงานปรับแต่งหรือตั้งค่าต่าง ๆ ร่วมกับคุณ

คุณสามารถดูทุกอย่างที่มีให้ใช้ได้โดยการรัน `flakeos` ในเทอร์มินัล

หน้าตาของมันจะประมาณนี้:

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

และคุณสามารถเจาะลึกลงไปในแต่ละกลุ่มได้ด้วย:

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

ผลลัพธ์จริงยังแสดงตัวเลือกที่แต่ละคำสั่งรับได้อีกด้วย

ทุกคำสั่งรับ `--help` ได้ด้วยเช่นกัน ไม่ว่าคุณจะถามทั้งกลุ่ม (`flakeos capture --help`) หรือคำสั่งเดียว (`flakeos capture screenshot --help`)

### เปิดเมนูจากเทอร์มินัล

เมนู FlakeOS ก็เขียนสคริปต์ควบคุมได้เช่นกัน ซึ่งสะดวกมากสำหรับปุ่มลัดของคุณเอง `flakeos menu` จะเปิดเมนูที่ระดับราก และคุณสามารถกระโดดตรงไปยังจุดใดก็ได้ในโครงสร้างต้นไม้โดยระบุชื่อของจุดนั้น: `flakeos menu summon appearance.theme` จะพาคุณตรงไปยังตัวเลือกธีมทันที `flakeos menu toggle system` จะเปิดเมนูระบบ และปิดเมนูนั้นอีกครั้งหากเปิดอยู่แล้ว และ `flakeos menu close` จะปิดเมนูไป

### การวินิจฉัยปัญหา

รัน `flakeos debug --no-sudo --print` เพื่อพิมพ์ข้อมูลการวินิจฉัยและเขียนไปยัง `/tmp/flakeos-debug.log` โดยไม่ต้องมีข้อความแจ้งขอ sudo ดูเพิ่มเติมได้ที่ [การแก้ปัญหา](50-troubleshooting.md)
