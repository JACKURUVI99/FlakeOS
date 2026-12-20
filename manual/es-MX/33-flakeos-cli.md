# El comando flakeos

FlakeOS normalmente se controla con los atajos de teclado y el menú de FlakeOS (`Super + Space`). Pero todo lo que ellos hacen también es un comando que puedes escribir en la terminal: `flakeos`, la CLI (interfaz de línea de comandos) de FlakeOS. Esto es especialmente útil para scripts, para tus propios atajos de teclado y cuando tienes a un agente de IA trabajando contigo en personalización o configuración.

Puedes ver todo lo que está disponible ejecutando `flakeos` en la terminal.

Se ve más o menos así:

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

Y puedes profundizar en cada grupo:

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

La salida real también enumera las opciones que acepta cada comando.

Todos los comandos también aceptan `--help`, ya sea que preguntes por un grupo completo (`flakeos capture --help`) o por un solo comando (`flakeos capture screenshot --help`).

### Abrir el menú desde la terminal

El menú de FlakeOS también se puede controlar mediante scripts, lo que viene muy bien para tus propios atajos de teclado. `flakeos menu` lo abre en la raíz, y puedes saltar directo a cualquier punto del árbol nombrándolo: `flakeos menu summon appearance.theme` va directo al selector de temas, `flakeos menu toggle system` abre el menú del sistema y lo vuelve a cerrar si ya está abierto, y `flakeos menu close` lo oculta.

### Diagnósticos

Ejecuta `flakeos debug --no-sudo --print` para imprimir la información de diagnóstico y escribir `/tmp/flakeos-debug.log` sin pedir sudo. Consulta [solución de problemas](50-troubleshooting.md) para más información.
