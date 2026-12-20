# FlakeOS কমান্ড

FlakeOS সাধারণত হটকি এবং FlakeOS মেনু (`Super + Space`) দিয়ে নিয়ন্ত্রণ করা হয়। কিন্তু এগুলো যা যা করে, তার প্রতিটিই এমন একটি কমান্ড যা আপনি টার্মিনালে লিখতে পারেন: `flakeos`, FlakeOS-এর CLI (command-line interface)। এটি বিশেষভাবে কাজে লাগে স্ক্রিপ্টের জন্য, আপনার নিজের হটকির জন্য, এবং যখন আপনি কাস্টমাইজেশন বা কনফিগারেশনে আপনার সঙ্গে কাজ করার জন্য একটি AI এজেন্টকে কাজে লাগান।

টার্মিনালে `flakeos` চালিয়ে আপনি উপলব্ধ সবকিছু দেখতে পারেন।

এটি দেখতে অনেকটা এরকম:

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

আর প্রতিটি গ্রুপে আপনি আরও গভীরে যেতে পারেন:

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

আসল আউটপুটে প্রতিটি কমান্ড কোন কোন অপশন নেয়, সেগুলোর তালিকাও থাকে।

প্রতিটি কমান্ড `--help`-ও নেয়, আপনি পুরো একটি গ্রুপের জন্য চান (`flakeos capture --help`) কিংবা একটি মাত্র কমান্ডের জন্য চান (`flakeos capture screenshot --help`), দুটোই চলে।

### টার্মিনাল থেকে মেনু খোলা

FlakeOS মেনুটিও স্ক্রিপ্ট করা যায়, যা আপনার নিজের হটকির জন্য সুবিধাজনক। `flakeos menu` এটিকে রুটে খোলে, আর নাম ধরে বললেই আপনি ট্রির যেকোনো জায়গায় সরাসরি চলে যেতে পারেন: `flakeos menu summon appearance.theme` সরাসরি থিম পিকারে নিয়ে যায়, `flakeos menu toggle system` সিস্টেম মেনু খোলে এবং ইতিমধ্যে খোলা থাকলে আবার বন্ধ করে দেয়, আর `flakeos menu close` এটিকে সরিয়ে ফেলে।

### ডায়াগনস্টিকস

`flakeos debug --no-sudo --print` চালালে sudo প্রম্পট ছাড়াই ডায়াগনস্টিকস প্রিন্ট হবে এবং `/tmp/flakeos-debug.log`-এ লেখা হবে। আরও জানতে [সমস্যা সমাধান](50-troubleshooting.md) দেখুন।
