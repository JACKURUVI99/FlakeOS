# Plugin Shell

Hampir semua yang kamu lihat di desktop FlakeOS adalah plugin: bar atas dan setiap widget di dalamnya, panel yang turun darinya, overlay layar penuh seperti pemilih emoji dan pengelola clipboard, menu FlakeOS itu sendiri, layar kunci, dan layanan latar yang mengawasi bateraimu dan menghangatkan layarmu di malam hari. Semuanya berjalan di dalam satu program berumur panjang bernama `flakeos-shell`, yang dibangun di atas Quickshell.

Itu penting bagimu karena artinya kamu bisa mematikan bagian-bagian desktop, menukarnya, menambahkan yang dibuat orang lain, atau menulis milikmu sendiri, tanpa menyentuh sebaris pun kode sumber FlakeOS.

Ada dua jenis:

- **Plugin bawaan** disertakan bersama FlakeOS dan berada di `$FLAKEOS_PATH/shell/plugins/`. Semua id-nya diawali dengan `flakeos.`, seperti `flakeos.clock`, `flakeos.network`, dan `flakeos.notifications`. Awalan itu dicadangkan, jadi plugin orang lain tidak bisa mengklaimnya.
- **Plugin pihak ketiga** adalah apa pun yang kamu tambahkan sendiri, eksperimenmu sendiri atau sesuatu yang kamu temukan online. Plugin ini berada di `~/.config/flakeos/plugins/`, dan mendapatkan pandangan yang lebih terbatas terhadap shell dibandingkan plugin bawaan.

## Melihat apa yang kamu miliki

```
flakeos plugin list
```

Perintah itu mencetak setiap plugin beserta id-nya, apakah aktif, apakah bawaan atau pihak ketiga, jenis-jenisnya, dan nama tampilannya. Tambahkan `--json` jika kamu menyalurkannya ke sesuatu yang lain.

## Mengaktifkan dan menonaktifkannya

Gunakan _Setup > Plugins_ di menu FlakeOS (`Super + Space`), yang memiliki Enable, Disable, Add, Clone, dan Remove, masing-masing dengan pemilih yang hanya menawarkan plugin yang masuk akal untuk tindakan tersebut. Atau dari terminal:

```
flakeos plugin enable flakeos.tailscale
flakeos plugin disable flakeos.weather
```

Bar itu sendiri adalah plugin tanpa status nonaktif. Selalu ada tepat satu bar, jadi kamu menggantinya dengan mengaktifkan yang lain. Di mana widget berada di bar dibahas dalam [bar atas](09-the-top-bar.md).

## Menambahkan plugin buatan orang lain

Mulailah di [plugins.flakeos.org](https://plugins.flakeos.org), marketplace untuk plugin shell FlakeOS. Plugin pihak ketiga hanyalah repo git dengan `manifest.json` di akarnya, jadi kamu menambahkan satu dengan URL-nya, dari _Setup > Plugins > Add Plugin_ atau terminal:

```
flakeos plugin add https://github.com/acme/flakeos-weather.git --enable
```

Sebelum melakukan apa pun, ia menunjukkan URL kepadamu dan meminta konfirmasi. Anggap itu serius: plugin adalah kode tanpa sandbox yang berjalan di dalam desktopmu, dengan semua yang bisa dijangkau akun penggunamu. FlakeOS menjaga layanan autentikasinya di luar jangkauan plugin pihak ketiga, tetapi hanya itu dindingnya. Hanya tambahkan repo yang bersedia kamu jalankan, dan baca dulu sebelum mengaktifkannya.

Menambahkan plugin hanya menyalin file. Ia mengunduh repo, memeriksa apakah itu plugin yang valid, menolak jika plugin lain sudah mengklaim id yang sama, dan memindahkannya ke `~/.config/flakeos/plugins/<id>/`. Ia tidak pernah menjalankan apa pun dari plugin, tidak pernah mengeksekusi hook instalasi, dan tidak pernah meminta sudo. Tanpa `--enable` ia bertanya apakah kamu ingin mengaktifkannya sekarang, dan kamu bisa mengatakan tidak dan pergi membaca kodenya terlebih dahulu.

Untuk menentukan di mana widget bar ditempatkan, berikan penempatan: `--section tray`, `--index 2`, atau `--before`/`--after` widget lain. Itu mengaktifkannya tepat di sana, tanpa bertanya.

### Memperbarui

```
flakeos plugin update acme.weather
flakeos plugin update
```

Tanpa id, ia memperbarui setiap plugin yang kamu tambahkan dari git. Ia menunjukkan diff sebelum menerapkannya, menolak memperbarui jika kamu memiliki perubahan lokal yang tidak bisa ia fast-forward melewatinya, dan melakukan rollback jika versi baru gagal validasi.

### Menghapus

```
flakeos plugin remove acme.weather
```

Penghapusan menonaktifkan plugin terlebih dahulu, lalu menghapusnya jika berasal dari git (repo-nya masih online), atau melepas tautannya jika itu symlink. Folder plugin buatan tangan tanpa repo git dipindahkan ke cadangan bertanda waktu di dalam direktori plugin alih-alih dihapus langsung.

## Mengkloning plugin bawaan untuk memodifikasinya

Ini bagian favoritku. Jika kamu ingin mengubah cara widget bawaan berperilaku, jangan edit file di bawah `$FLAKEOS_PATH`. File-file itu milik paket dan pembaruan berikutnya akan menimpanya. Kloning saja sebagai gantinya:

```
flakeos plugin clone flakeos.clock
```

Itu menyalin seluruh plugin ke `~/.config/flakeos/plugins/dhh.clock` (nama penggunamu, bukan milikku), mengganti namanya menjadi "My Clock", mengaktifkannya, dan mengalihkan shell dari plugin bawaan ke salinanmu, mempertahankan posisi dan pengaturan widget bar yang sudah ada. Tambahkan `--edit` untuk membuka direktori baru di `$EDITOR`-mu segera, yang merupakan hal yang dilakukan menu _Setup > Plugins > Clone Plugin_ untukmu.

Awalan nama pengguna membuat id kloningmu tetap milikmu, jadi membagikannya tidak bertabrakan dengan milik orang lain. Apa pun yang merujuk ke `flakeos.clock` diarahkan ke kloningmu, jadi tidak ada hal lain yang perlu diperbarui. Dan jika kamu mengacaukannya, `flakeos plugin remove dhh.clock` mengembalikan plugin bawaan.

Menyimpan file di mana pun di bawah `~/.config/flakeos/plugins/` memuat ulang plugin secara otomatis, jadi kamu bisa membiarkan editor tetap terbuka dan menyaksikan perubahanmu diterapkan.

## Menulis pluginmu sendiri

Plugin adalah direktori dengan `manifest.json` dan beberapa QML, bahasa yang digunakan untuk menulis antarmuka Quickshell. Manifest menyatakan `schemaVersion: 1`, sebuah `id`, `name`, `version`, satu atau lebih `kinds`, dan objek `entryPoints` yang menunjuk ke file QML untuk setiap jenis:

| Jenis | Apa itu |
|------|------------|
| `bar-widget` | Komponen yang bisa dimasukkan bar aktif ke dalam sebuah bagian |
| `panel` | Jendela melayang yang persisten atau dipanggil |
| `overlay` | Overlay layar penuh |
| `menu` | Permukaan menu yang dipanggil |
| `service` | Singleton headless tanpa UI |
| `bar` | Bar penuh yang menggantikan bar bawaan |

Plugin dapat menyatakan beberapa jenis sekaligus: plugin media adalah `service` sekaligus `bar-widget`. Widget bar mendapatkan blok `barWidget` tambahan dengan nama tampilan, kategori, `defaultSection` opsional, dan `allowMultiple`, yang menyatakan apakah masuk akal memiliki lebih dari satu di bar. Kebanyakan widget mengaturnya ke `false`; spacer dan indikator mengaturnya ke `true`.

Sebelum kamu menerbitkan apa pun, periksa dulu:

```
flakeos plugin validate ./my-plugin
```

Itu menjalankan pemeriksaan yang sama yang dilakukan shell saat memuat: versi skema, bidang yang diperlukan, id yang tidak dicadangkan, titik masuk yang merupakan jalur relatif yang aman dan benar-benar ada, titik masuk untuk setiap jenis yang kamu klaim, dan tidak ada symlink di mana pun di dalam folder.

Untuk pengembangan plugin, lihat [referensi shell](https://github.com/omacom/flakeos/blob/quattro/docs/flakeos-shell.md) dan [katalog plugin pihak pertama](https://github.com/omacom/flakeos/blob/quattro/shell/plugins/README.md).

### Apa yang bisa dan tidak bisa dilakukan plugin pihak ketiga

- Plugin pihak ketiga mendapatkan antarmuka yang dicakupkan ke layanan dan siklus hidupnya sendiri, tanpa akses langsung ke layanan autentikasi. Plugin visual tetap berbagi scene QML shell, dan semua kode plugin berjalan dengan semua yang bisa dijangkau akun penggunamu.
- Kloning plugin bawaan hanya mempertahankan konfigurasi dan panggilan UI yang dibutuhkan aslinya.
- Bar pengganti bisa menampilkan widget yang terpasang, tetapi widget pihak ketiga yang bergantung pada layanan latarnya sendiri mungkin memiliki fungsionalitas berkurang di sana, karena bar tidak diizinkan meminta layanan aktif plugin lain. Kembalilah ke `flakeos.bar` bawaan jika widget semacam itu membutuhkan layanan pendampingnya.

### Bagaimana status aktif disimpan

Status aktif berada di `~/.config/flakeos/shell.json`. Plugin pihak ketiga aktif tepat ketika id-nya muncul di suatu tempat dalam file itu: sebagai entri tata letak bar, sebagai entri dalam `plugins[]`, atau sebagai `bar.id`. Plugin bawaan yang bukan widget bar adalah sebaliknya: mereka aktif secara default dan hanya mati dengan dicantumkan dalam `disabledPlugins[]`.

## Membagikan milikmu ke dunia

Setelah kamu membuat sesuatu yang kamu sukai, taruh di repo git publik. Itulah seluruh mekanisme distribusinya: siapa pun kemudian bisa menjalankan `flakeos plugin add` terhadap URL-mu dan menjalankannya dalam hitungan detik.

Untuk membantu orang benar-benar menemukannya, daftarkan di [plugins.flakeos.org](https://plugins.flakeos.org). Itu juga tempat pertama yang dilihat ketika kamu bertanya-tanya apakah seseorang sudah membuat widget yang akan kamu tulis. Telusuri dulu sebelum kamu mulai!
