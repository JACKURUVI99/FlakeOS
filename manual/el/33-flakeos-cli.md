# Η εντολή flakeos

Το FlakeOS ελέγχεται συνήθως μέσω των πλήκτρων συντόμευσης και του μενού FlakeOS (`Super + Space`). Αλλά ό,τι κάνουν είναι επίσης μια εντολή που μπορείτε να πληκτρολογήσετε στο τερματικό: `flakeos`, το CLI (command-line interface) του FlakeOS. Αυτό είναι ιδιαίτερα χρήσιμο για scripts, για τις δικές σας συντομεύσεις πληκτρολογίου και όταν έχετε έναν AI agent να συνεργάζεται μαζί σας για προσαρμογή ή διαμόρφωση.

Μπορείτε να δείτε όλα όσα είναι διαθέσιμα εκτελώντας το `flakeos` στο τερματικό.

Μοιάζει κάπως έτσι:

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

Και μπορείτε να εμβαθύνετε σε κάθε ομάδα:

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

Η πραγματική έξοδος παραθέτει επίσης τις επιλογές που δέχεται κάθε εντολή.

Κάθε εντολή δέχεται επίσης το `--help`, είτε ρωτάτε ολόκληρη ομάδα (`flakeos capture --help`) είτε μία μεμονωμένη εντολή (`flakeos capture screenshot --help`).

### Άνοιγμα του μενού από το τερματικό

Το μενού FlakeOS είναι επίσης scriptable, πράγμα βολικό για τις δικές σας συντομεύσεις πληκτρολογίου. Το `flakeos menu` το ανοίγει στη ρίζα και μπορείτε να μεταβείτε απευθείας σε οποιοδήποτε σημείο του δέντρου ονομάζοντάς το: το `flakeos menu summon appearance.theme` πηγαίνει κατευθείαν στον επιλογέα θέματος, το `flakeos menu toggle system` ανοίγει το μενού συστήματος και το κλείνει ξανά αν είναι ήδη ανοιχτό και το `flakeos menu close` το κλείνει.

### Διαγνωστικά

Εκτελέστε το `flakeos debug --no-sudo --print` για να εκτυπώσετε διαγνωστικά και να γράψετε το `/tmp/flakeos-debug.log` χωρίς προτροπή sudo. Δείτε την [αντιμετώπιση προβλημάτων](50-troubleshooting.md) για περισσότερα.
