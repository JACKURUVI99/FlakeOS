# flakeos कमांड

FlakeOS को आमतौर पर hotkeys और FlakeOS menu (`Super + Space`) के ज़रिए नियंत्रित किया जाता है। लेकिन वे जो कुछ भी करते हैं, वह सब एक कमांड भी है जिसे आप terminal में type कर सकते हैं: `flakeos`, FlakeOS का CLI (command-line interface)। यह scripts, आपके अपने hotkeys, और तब खास तौर पर मददगार है जब आप किसी AI agent से customization या configuration पर अपने साथ काम करवा रहे हों।

terminal में `flakeos` चलाकर आप उपलब्ध हर चीज़ देख सकते हैं।

यह कुछ इस तरह दिखता है:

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

और आप हर group में और गहराई तक जा सकते हैं:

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

असली output में हर कमांड के options भी सूचीबद्ध होते हैं।

हर कमांड `--help` भी लेता है, चाहे आप किसी पूरे group से पूछें (`flakeos capture --help`) या किसी एक कमांड से (`flakeos capture screenshot --help`)।

### terminal से menu खोलना

FlakeOS menu भी scriptable है, जो आपके अपने hotkeys के लिए उपयोगी है। `flakeos menu` इसे root पर खोलता है, और आप इसका नाम बताकर सीधे tree के किसी भी बिंदु पर जा सकते हैं: `flakeos menu summon appearance.theme` सीधे theme picker पर जाता है, `flakeos menu toggle system` system menu खोलता है और अगर वह पहले से खुला हो तो उसे फिर से बंद कर देता है, और `flakeos menu close` इसे हटा देता है।

### निदान

sudo prompt के बिना diagnostics print करने और `/tmp/flakeos-debug.log` लिखने के लिए `flakeos debug --no-sudo --print` चलाएँ। अधिक जानकारी के लिए [समस्या निवारण](50-troubleshooting.md) देखें।
