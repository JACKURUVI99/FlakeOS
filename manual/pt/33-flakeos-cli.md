# O comando flakeos

O FlakeOS é normalmente controlado através dos atalhos de teclado e do menu do FlakeOS (`Super + Space`). Mas tudo o que estes fazem também é um comando que pode escrever no terminal: `flakeos`, a CLI (interface de linha de comandos) do FlakeOS. Isto é particularmente útil para scripts, para os seus próprios atalhos de teclado e quando tem um agente de IA a trabalhar consigo na personalização ou na configuração.

Pode ver tudo o que está disponível ao executar `flakeos` no terminal.

Tem um aspeto semelhante a este:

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

E pode explorar cada grupo em maior detalhe:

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

O resultado real também lista as opções que cada comando aceita.

Todos os comandos também aceitam `--help`, quer pergunte por um grupo inteiro (`flakeos capture --help`) quer por um único comando (`flakeos capture screenshot --help`).

### Abrir o menu a partir do terminal

O menu do FlakeOS também pode ser controlado por script, o que é prático para os seus próprios atalhos de teclado. `flakeos menu` abre-o na raiz, e pode saltar diretamente para qualquer ponto da árvore ao nomeá-lo: `flakeos menu summon appearance.theme` vai diretamente para o seletor de temas, `flakeos menu toggle system` abre o menu do sistema e volta a fechá-lo se já estiver aberto, e `flakeos menu close` fecha-o.

### Diagnósticos

Execute `flakeos debug --no-sudo --print` para imprimir os diagnósticos e escrever `/tmp/flakeos-debug.log` sem um pedido de sudo. Consulte [resolução de problemas](50-troubleshooting.md) para mais informações.
