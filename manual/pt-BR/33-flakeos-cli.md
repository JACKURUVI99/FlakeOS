# O comando flakeos

Em geral, o FlakeOS é controlado pelas teclas de atalho e pelo menu do FlakeOS (`Super + Space`). Mas tudo o que eles fazem também é um comando que você pode digitar no terminal: `flakeos`, a CLI (interface de linha de comando) do FlakeOS. Isso é especialmente útil para scripts, para suas próprias teclas de atalho e quando você tem um agente de IA trabalhando com você em personalização ou configuração.

Você pode ver tudo o que está disponível executando `flakeos` no terminal.

É algo assim:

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

E você pode se aprofundar em cada grupo:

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

A saída real também lista as opções que cada comando aceita.

Todo comando também aceita `--help`, seja para um grupo inteiro (`flakeos capture --help`), seja para um único comando (`flakeos capture screenshot --help`).

### Abrindo o menu pelo terminal

O menu do FlakeOS também pode ser controlado por script, o que é prático para suas próprias teclas de atalho. `flakeos menu` o abre na raiz, e você pode ir direto para qualquer ponto da árvore nomeando-o: `flakeos menu summon appearance.theme` vai direto para o seletor de temas, `flakeos menu toggle system` abre o menu do sistema e o fecha de novo se ele já estiver aberto, e `flakeos menu close` o fecha.

### Diagnósticos

Execute `flakeos debug --no-sudo --print` para imprimir diagnósticos e gravar `/tmp/flakeos-debug.log` sem um prompt de sudo. Consulte [solução de problemas](50-troubleshooting.md) para saber mais.
