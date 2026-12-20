# An tOrdú flakeos

Rialaítear FlakeOS de ghnáth trí na haicearraí méarchláir agus trí roghchlár FlakeOS (`Super + Space`). Ach is ordú é gach rud a dhéanann siad freisin ar féidir leat a chlóscríobh sa teirminéal: `flakeos`, CLI FlakeOS (comhéadan líne ordaithe). Tá sé seo an-chabhrach le haghaidh scripteanna, le haghaidh d'aicearraí méarchláir féin, agus nuair a bhíonn gníomhaire AI ag obair leat ar shaincheapadh nó ar chumraíocht.

Is féidir leat gach rud atá ar fáil a fheiceáil trí `flakeos` a rith sa teirminéal.

Breathnaíonn sé mar seo a leanas:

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

Agus is féidir leat dul níos doimhne isteach i ngach grúpa:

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

Liostaíonn an t-aschur fíor na roghanna a ghlacann gach ordú freisin.

Glacann gach ordú le `--help` freisin, cé acu a iarrann tú grúpa iomlán (`flakeos capture --help`) nó ordú aonair (`flakeos capture screenshot --help`).

### An roghchlár a oscailt ón teirminéal

Is féidir roghchlár FlakeOS a scripteáil freisin, rud atá áisiúil do d'aicearraí méarchláir féin. Osclaíonn `flakeos menu` ag an bhfréamh é, agus is féidir leat léim go díreach chuig aon phointe sa chrann trína ainmniú: téann `flakeos menu summon appearance.theme` díreach chuig an roghnóir téama, osclaíonn `flakeos menu toggle system` roghchlár an chórais agus dúnann sé arís é má tá sé ar oscailt cheana, agus cuireann `flakeos menu close` ar shiúl é.

### Diagnóisic

Rith `flakeos debug --no-sudo --print` chun diagnóisic a phriontáil agus `/tmp/flakeos-debug.log` a scríobh gan leid sudo. Féach [fabhtcheartú](50-troubleshooting.md) le haghaidh tuilleadh eolais.
