# Perkakasan yang Disokong & Mesin Maya

Pada PC dengan pemproses Intel atau AMD, anda memasang FlakeOS dengan ISO x86 seperti yang diterangkan dalam [Memasang FlakeOS](02-getting-started.md). Bab ini merangkumi segala yang lain: mesin ARM dan Mac yang disokong oleh FlakeOS, cara mencubanya dalam mesin maya, dan projek komuniti yang membawanya lebih jauh.

## Mesin yang disokong

| Mesin | Cara memasang | Nota |
| --- | --- | --- |
| Mac Apple Silicon (M1, M2, M3, dan MacBook Neo) | Daripada macOS, bersebelahan dengan macOS | Lihat [FlakeOS untuk Apple Silicon](05-mac-support.md#flakeos-for-apple-silicon) |
| Mac Intel | ISO x86 | Menggantikan macOS. Lihat [Mac Intel](05-mac-support.md#intel-macs) |
| Komputer riba NVIDIA RTX Spark | ISO ARM | Lihat [di bawah](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Lihat [di bawah](#nvidia-dgx-spark) |
| Komputer riba Snapdragon | ISO Snapdragon | Lihat [di bawah](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth dan paparan sehingga 1440p |

### Komputer riba NVIDIA RTX Spark

ASUS ProArt P14 dan Dell XPS 16 Creator Edition disokong sepenuhnya. Pasang dengan ISO ARM, seperti dalam [Memasang FlakeOS](02-getting-started.md).

Kemas kini perisian tegar komputer riba terlebih dahulu: pada perisian tegar pra-keluaran, GPU NVIDIA tidak dapat dimulakan, dan desktop dilukis oleh pemproses sebaliknya.

### NVIDIA DGX Spark

DGX Spark menjalankan desktop FlakeOS penuh, jadi ia boleh menjadi komputer harian anda serta mesin untuk [model tempatan](32-ai.md#local-models). Pasang dengan ISO ARM. Tangguh dan hibernasi dimatikan pada mesin ini, lihat [kuasa, tidur dan hibernasi](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Komputer riba Snapdragon

Pasang dengan ISO Snapdragon. FlakeOS memasang perisian tegar bunyi, bateri, dan grafik untuk model anda, jadi ia berfungsi walaupun pada mesin yang tidak pernah mempunyai Windows padanya.

| Tahap sokongan | Model |
| --- | --- |
| Paling disokong | ASUS Zenbook A14 dan Zenbook A16 |
| Hampir menyusul | Lenovo Yoga Slim 7x |
| Turut berfungsi | ASUS Zenbook 14, Vivobook S 15 dan S 16, dan ProArt PZ13; Lenovo IdeaPad Slim 5x dan IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, dan Surface Pro 11; HP OmniBook X 14 dan OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Lihat [Are We ARM Yet?](https://arewearmyet.com/) untuk maklumat lanjut.

### Raspberry Pi 4

Raspberry Pi 4 Model B menjalankan FlakeOS daripada ISO ARM, dengan Bluetooth dan paparan sehingga 1440p.

## Mesin maya

Mesin maya (VM) membolehkan anda mencuba FlakeOS di dalam sistem pengendalian yang anda sudah gunakan, tanpa memasang apa-apa pada cakera anda.

| Di mana | Cara |
| --- | --- |
| Mac Apple Silicon | [Try FlakeOS](https://github.com/omacom/try-flakeos) menjalankan FlakeOS dalam mesin maya pada mana-mana Mac Apple Silicon dengan macOS 15 atau lebih baharu, tanpa perlu membahagikan partition atau memasang apa-apa bersebelahan dengan macOS |
| VirtualBox | [Anda juga boleh menjalankan FlakeOS di dalamnya](https://github.com/omacom/flakeos/discussions/176), tetapi prestasinya mungkin tidak begitu bagus |
| VMware Workstation pada Windows 11 | [FlakeOS juga telah disediakan di dalamnya](https://github.com/omacom/flakeos/discussions/572) |

Anda juga boleh mencuba FlakeOS pada PC sebenar tanpa memasangnya: tekan `Space` pada skrin alu-aluan pemasang, seperti yang diterangkan dalam [Memasang FlakeOS](02-getting-started.md).

## Projek komuniti

Ini dibuat oleh ahli komuniti, bukan oleh FlakeOS sendiri.

### Steam Deck

Steam Deck berjalan pada Arch, yang bermakna anda boleh menjalankan FlakeOS pada Steam Deck anda. Altynbek Orumbayev mempunyai [skrip persediaan penuh dan penjelasan tentang cara melakukannya](https://github.com/aorumbayev/deckarchy). Hebat, bukan!

### NixOS

FlakeOS sebenarnya ialah Arch + Hyprland, tetapi Henry Sipp telah [memindahkan intipati persediaan ini ke NixOS](https://github.com/henrysipp/flakeos-nix). Jadi jika anda sudah kena nix-pilled, inilah titik permulaan yang baik. Ia mungkin kekal terkini dengan perubahan FlakeOS terbaru, atau mungkin tidak, tetapi ia tetap agak hebat walaupun begitu!

## Sesuatu yang lain!

Jika anda cuba menjalankan FlakeOS pada konfigurasi yang tidak diliputi di sini, sertai saluran #flakeos-on-other di [Discord komuniti](https://discord.gg/tXFUdasqhY).
