# Membuat Tema Sendiri

Tema adalah sebuah folder di `~/.config/flakeos/themes`. Jantungnya adalah satu file berisi warna, `colors.toml`, yang diubah FlakeOS menjadi config yang cocok untuk setiap aplikasi yang diberi tema olehnya. Selama tema kamu berada di dalam folder itu, tema tersebut masuk ke dalam menu pemilihan tema.

Ada dua cara untuk membuatnya:

- **Secara manual.** Salin salah satu tema yang sudah ada sebagai dasar (lihat di `/usr/share/flakeos/themes`), lalu ubah sesuka hatimu.
- **Dengan Aether.** Aplikasi Aether yang disertakan memungkinkan kamu membuat tema baru menggunakan GUI yang indah untuk bermain-main dengan warna dan mencari latar belakang. Jalankan dari grid aplikasi dengan `Super + Alt + Space`.

### Yang diberi tema oleh colors.toml

File utama yang harus kamu ubah adalah `colors.toml`. File itu menentukan set warna yang digunakan untuk menghasilkan konfigurasi untuk:

- Seluruh shell FlakeOS (bar atas, menu, notifikasi, OSD, dan layar kunci) dan Hyprland
- Terminal (Foot/Alacritty/Ghostty/Kitty) dan btop
- Chrome dan browser Chromium lainnya
- Neovim, Helix, VSCode, dan Obsidian
- Aplikasi Qt, ikon aplikasi, metode input, dan pemilih berbagi layar
- Lampu latar keyboard
- Beberapa alat AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode terang

Jika kamu membuat tema mode terang, atur `mode = "light"` di bagian atas `colors.toml` kamu. Lalu tema itu akan otomatis dipasangkan dengan mode terang untuk semua aplikasi. (Menaruh file kosong bernama `light.mode` di root tema kamu juga bisa.)

### Layar boot dan login

Layar yang meminta kata sandi drive saat boot, dan layar login, menggambar logo FlakeOS dengan warna `accent` tema kamu di atas `background`-nya, dengan kolom kata sandi dalam `foreground`-nya dan `red` untuk kata sandi yang salah. Tidak ada tambahan apa pun yang perlu kamu sertakan untuk keduanya, dan `unlock.png` atau `preview-unlock.png` milik tema tidak digunakan. Di Mac Apple Silicon, layar kata sandi drive tetap memakai tampilan default FlakeOS apa pun temanya.

### Memberi tema pada aplikasi yang tidak dicakup FlakeOS

Jika kamu memakai aplikasi yang tidak ada dalam daftar di atas, kamu bisa mengajari FlakeOS untuk memberi tema padanya sendiri dengan sebuah template. Taruh file di `~/.config/flakeos/themed/` dengan nama sesuai config yang dihasilkannya ditambah ekstensi `.tpl`, dan tulis config-nya dengan `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` sampai `{{ color15 }}`, dan sisa paletnya sebagai placeholder. Setiap kali kamu berganti tema, file itu dibuat ulang dengan warna tema tersebut.

Ada `alacritty.toml.tpl.sample` yang diberi komentar lengkap di folder itu untuk kamu salin. File itu mencantumkan setiap variabel yang bisa kamu gunakan, ditambah pengubah `_strip` dan `_rgb` untuk aplikasi yang menginginkan warnanya tanpa `#` atau sebagai RGB desimal. Template kamu diutamakan di atas milik FlakeOS sendiri, jadi kamu juga bisa menggunakannya untuk menimpa cara aplikasi bawaan diberi tema.

### Mendistribusikan tema kamu

Untuk membagikan tema kamu, taruh di server git publik, seperti GitHub. Kemudian orang-orang bisa menginstalnya menggunakan _Install > Style > Theme_ di menu FlakeOS (`Super + Space`) dengan URL tersebut.

Beri nama repo `flakeos-[themename]-theme`, dan tema itu akan tampil dengan benar hanya sebagai `[themename]` di menu pemilihan tema setelah instalasi. `[themename]` itu menjadi nama direktori tema, jadi ada aturan untuknya:

- Harus diawali dengan huruf, digit, atau garis bawah.
- Sisanya boleh berisi huruf, digit, `.`, `_`, `+`, dan `-`.
- Huruf kapital akan diubah menjadi huruf kecil untukmu.
- Apa pun selain itu, seperti spasi, tanda kutip, atau karakter non-Inggris, ditolak pada saat instalasi.

Jadi `flakeos-tokyo-night-theme`, `flakeos-flexoki_light-theme`, dan `flakeos-c++-theme` semuanya bisa diinstal tanpa masalah.

Kamu bisa menambahkan tema kamu ke [halaman tema ekstra](https://flakeos.org/themes/) dengan mengirimkan pull request ke [repo flakeos-site](https://github.com/omacom-io/flakeos-site).

### Apa saja yang boleh terkandung dalam tema yang terinstal

Menginstal tema milik orang lain seharusnya mengubah tampilan desktop kamu, bukan apa yang dijalankannya. Jadi FlakeOS memperlakukan kedua jenis tema itu secara berbeda:

- **Tema yang kamu tulis sendiri** di `~/.config/flakeos/themes` boleh berisi apa pun yang kamu suka. Ini mesin kamu dan file kamu, dan FlakeOS menerapkan semuanya.
- **Tema yang diinstal dari repo orang lain** dengan `flakeos theme install` mempertahankan semua yang berupa warna, dan membuang segelintir file yang akan menjalankan kode di mesin kamu.

Apa saja yang dibuang dari tema yang terinstal, dan mengapa:

| File | Mengapa dibuang |
| --- | --- |
| File `.lua` apa pun | `hyprland.lua` milik tema adalah Lua yang dijalankan compositor kamu saat login |
| Config terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Config terminal menyebutkan program yang dijalankan terminal kamu |
| `vscode.json` | File itu menyebutkan ekstensi VSCode yang akan diinstal |

Segala hal lain tetap bekerja persis seperti yang ditulis penulis tema: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, latar belakang dan pratinjaunya semuanya dipertahankan. Hanya yang dibuang saja yang dibuat ulang dari `colors.toml` di mesin kamu. Jadi jika kamu mendistribusikan sebuah tema, jangan bangun tema itu di sekitar file-file tersebut.

FlakeOS membedakan kedua jenis itu dari apakah tema tersebut memiliki repo git-nya sendiri di dalamnya, yang merupakan apa yang ditinggalkan `flakeos theme install` saat melakukan clone.
