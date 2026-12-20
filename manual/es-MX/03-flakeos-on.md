# Hardware compatible y máquinas virtuales

En una PC con un procesador Intel o AMD, instalas FlakeOS con la ISO x86 como se describe en [Instalar FlakeOS](02-getting-started.md). Este capítulo cubre todo lo demás: las máquinas ARM y las Mac compatibles con FlakeOS, cómo probarlo en una máquina virtual y los proyectos de la comunidad que lo llevan más lejos.

## Máquinas compatibles

| Máquina | Cómo instalar | Notas |
| --- | --- | --- |
| Macs con Apple Silicon (M1, M2, M3 y la MacBook Neo) | Desde macOS, junto a macOS | Consulta [FlakeOS para Apple Silicon](05-mac-support.md#flakeos-for-apple-silicon) |
| Macs con Intel | ISO x86 | Reemplaza macOS. Consulta [Macs con Intel](05-mac-support.md#intel-macs) |
| Laptops NVIDIA RTX Spark | ISO ARM | Consulta [más abajo](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Consulta [más abajo](#nvidia-dgx-spark) |
| Laptops Snapdragon | ISO Snapdragon | Consulta [más abajo](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth y pantallas hasta 1440p |

### Laptops NVIDIA RTX Spark

La ASUS ProArt P14 y la Dell XPS 16 Creator Edition son totalmente compatibles. Instálalo con la ISO ARM, como en [Instalar FlakeOS](02-getting-started.md).

Primero actualiza el firmware de la laptop: con el firmware preliminar, la GPU NVIDIA no puede iniciar y el escritorio lo dibuja el procesador en su lugar.

### NVIDIA DGX Spark

La DGX Spark ejecuta el escritorio completo de FlakeOS, así que puede ser tu computadora de todos los días y también una máquina para [modelos locales](32-ai.md#local-models). Instálalo con la ISO ARM. La suspensión y la hibernación están desactivadas en esta máquina; consulta [energía, suspensión e hibernación](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Laptops Snapdragon

Instálalo con la ISO Snapdragon. FlakeOS instala el firmware de sonido, batería y gráficos de tu modelo, así que funciona incluso en una máquina que nunca tuvo Windows.

| Qué tan bien | Modelos |
| --- | --- |
| Con mejor soporte | ASUS Zenbook A14 y Zenbook A16 |
| Justo detrás | Lenovo Yoga Slim 7x |
| También funcionan | ASUS Zenbook 14, Vivobook S 15 y S 16, y ProArt PZ13; Lenovo IdeaPad Slim 5x e IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 y Surface Pro 11; HP OmniBook X 14 y OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Consulta [Are We ARM Yet?](https://arewearmyet.com/) para obtener más información.

### Raspberry Pi 4

La Raspberry Pi 4 Model B ejecuta FlakeOS desde la ISO ARM, con Bluetooth y pantallas hasta 1440p.

## Máquinas virtuales

Una máquina virtual (VM) te permite probar FlakeOS dentro del sistema operativo que ya usas, sin instalar nada en tu disco.

| Dónde | Cómo |
| --- | --- |
| Mac con Apple Silicon | [Try FlakeOS](https://github.com/omacom/try-flakeos) ejecuta FlakeOS en una máquina virtual en cualquier Mac con Apple Silicon con macOS 15 o más reciente, sin nada que particionar ni instalar junto a macOS |
| VirtualBox | [También puedes ejecutar FlakeOS ahí dentro](https://github.com/omacom/flakeos/discussions/176), pero el rendimiento probablemente no será muy bueno |
| VMware Workstation en Windows 11 | [FlakeOS también se ha configurado ahí dentro](https://github.com/omacom/flakeos/discussions/572) |

También puedes probar FlakeOS en una PC real sin instalarlo: presiona `Space` en la pantalla de bienvenida del instalador, como se describe en [Instalar FlakeOS](02-getting-started.md).

## Proyectos de la comunidad

Estos los crean miembros de la comunidad, no FlakeOS mismo.

### Steam Deck

La Steam Deck funciona con Arch, lo que significa que puedes ejecutar FlakeOS en tu Steam Deck. Altynbek Orumbayev tiene [un script de configuración completo y una explicación de cómo hacerlo](https://github.com/aorumbayev/deckarchy). ¡Qué chido es eso!

### NixOS

FlakeOS en realidad es Arch + Hyprland, pero Henry Sipp ha [portado la esencia de la configuración a NixOS](https://github.com/henrysipp/flakeos-nix). Así que, si ya estás bien metido en Nix, este es un buen punto de partida. Puede o no mantenerse actualizado con los cambios más recientes de FlakeOS, ¡pero de todos modos está bastante chido!

## ¡Otra cosa!

Si estás tratando de hacer funcionar FlakeOS en una configuración que no se cubre aquí, únete al canal #flakeos-on-other en [el Discord de la comunidad](https://discord.gg/tXFUdasqhY).
