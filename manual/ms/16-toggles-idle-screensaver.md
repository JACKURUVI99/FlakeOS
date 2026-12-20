# Togol, Melahu & Penyelamat Skrin

Banyak perkara yang anda ubah setiap hari sebenarnya bukan tetapan. Ia mod yang anda hidupkan selama sejam dan matikan semula: cahaya malam semasa anda bekerja lewat, jangan ganggu semasa anda membuat pembentangan, kekal berjaga semasa anda menonton sesuatu. FlakeOS memanggilnya togol, dan semuanya berfungsi dengan cara yang sama: kekunci panas, entri menu, dan perintah, semuanya mengenai suis yang sama.

Bab ini juga meliputi perkara yang berlaku apabila anda beredar: penyelamat skrin, kunci melahu, dan skrin kunci.

### Menu togol

`Super + Ctrl + O` membuka _Trigger > Toggle_ secara terus, atau anda boleh pergi ke sana daripada menu FlakeOS (`Super + Space`). Suis untuk rupa desktop terletak di sebelahnya, di bawah _Appearance_.

Daripada terminal, suis yang sama ialah `flakeos toggle <thing>`. Jalankan `flakeos toggle` dengan sendirinya untuk melihat keseluruhan kumpulan itu.

| Togol | Kekunci Panas | Perintah |
| ------ | ------ | ------- |
| Cahaya malam | — | `flakeos toggle nightlight` |
| Senyapkan pemberitahuan | `Super + Ctrl + Alt + ,` | `flakeos toggle notification silencing` |
| Kekal berjaga (tiada kunci melahu) | `Super + Ctrl + I` | `flakeos toggle idle` |
| Tangkap ranap | — | `flakeos toggle crash-capture` |
| Penyelamat skrin | — | `flakeos toggle screensaver` |
| [Herdr](https://herdr.dev) penyegerakan tema | — | `flakeos toggle theme sync` |
| Bar atas | `Super + Shift + Space` | `flakeos toggle bar` |
| Desktop skrin penuh (tiada bar, tiada jurang) | `Super + Ctrl + Alt + F` | `flakeos toggle fullscreen desktop` |
| Animasi, kabur dan bayang | — | `flakeos toggle animations` |
| Pad sentuh | kekunci `Touchpad Toggle` | `flakeos device touchpad` |
| Skrin sentuh | — | `flakeos device touchscreen` |
| Tangguh | — | `flakeos toggle suspend` |
| GPU hibrid | — | `flakeos device gpu hybrid` |

Suis pad sentuh, skrin sentuh, dan GPU hibrid terletak di bawah _Trigger > Hardware_ (`Super + Ctrl + H`) dan bukan di bawah Toggle, kerana ia hanya muncul apabila anda benar-benar mempunyai perkakasan itu. Pad sentuh atau skrin sentuh yang anda matikan akan kekal mati selepas dimulakan semula.

_Appearance_ mengandungi bar atas (di bawah _Menu Bar_) dan animasi, serta beberapa perkara yang bukan perintah `flakeos toggle` tetapi berkelakuan sama: peratusan bateri di bar atas, susun atur ruang kerja lalai, dan di bawah _Windows_, jurang tetingkap (`Super + Shift + Backspace`) dan aspek segi empat sama 1 tetingkap (`Super + Ctrl + Backspace`).

Apabila desktop tiada GPU untuk melukis dan terpaksa melukis pada CPU, seperti pada Mac yang GPU-nya belum disokong, dalam kebanyakan mesin maya, atau apabila pemacu grafik gagal dimuatkan, FlakeOS mematikan animasi, kabur dan bayang untuk sesi itu dan memberitahu anda sekali melalui pemberitahuan. _Appearance > Animations On_ menghidupkannya semula, dan FlakeOS mengingati itu untuk sesi kemudian juga.

Untuk menyemak togol daripada skrip, gunakan `flakeos toggle enabled`, yang menjawab dengan kod keluarnya:

```bash
flakeos toggle enabled screensaver-off && echo "screensaver is off"
```

Kebanyakan togol ialah fail bendera di bawah `~/.local/state/flakeos/toggles/`. Bendera itu dinamakan untuk keadaan mati (`screensaver-off`, `suspend-off`, `bar-off`), jadi kehadirannya bermakna ciri itu dilumpuhkan.

### Penunjuk di bar atas

Apabila sesuatu mod hidup, anda mendapat glif kecil di tengah bar atas di sebelah jam. Klik glif itu untuk mematikan mod semula. Lihat [penunjuk](09-the-top-bar.md#indicators) untuk maksud setiap satu dan cara mengekalkannya sentiasa kelihatan.

### Cahaya malam

Cahaya malam menghangatkan skrin kepada 4000K, dan menogolnya sekali lagi mengembalikannya kepada 6500K. Hidupkannya daripada menu togol (`Super + Ctrl + O`) atau dengan `flakeos toggle nightlight`. Ia dipacu oleh program bernama hyprsunset, yang togol itu akan mulakan untuk anda jika ia belum berjalan.

Secara lalai, skrin kekal tidak disentuh sehingga anda meminta kehangatan. Jika anda lebih suka ia bertukar mengikut jam, buka _Setup > Config > Hyprsunset_ dan gantikan profil itu dengan profil masa:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Kemudian mulakan hyprsunset semasa log masuk dengan menambahkan `o.launch_on_start("hyprsunset")` pada `~/.config/hypr/autostart.lua`. Pasangan 4000K/6500K yang digunakan oleh togol itu adalah tetap, jadi _Setup > Config > Hyprsunset_ juga tempat anda pergi jika anda mahukan suhu yang berbeza.

### Jangan ganggu

`Super + Ctrl + Alt + ,` menyenyapkan pemberitahuan, dan penunjuk loceng yang dipangkah terletak di bar atas semasa ia hidup. Tiada apa yang hilang: pemberitahuan yang disenyapkan ditahan, dan `Super + Shift + Alt + ,` meletakkan beberapa yang terakhir kembali pada skrin. Lihat [menyenyapkan pemberitahuan](12-notices.md#silencing-notifications) untuk perkara yang masih dapat menembusinya.

### Melahu

Apabila anda berhenti menggunakan mesin, penyelamat skrin bermula selepas dua setengah minit dan skrin dikunci selepas lima minit. Masa itu ialah blok `idle` peringkat atas dalam `~/.config/flakeos/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Kedua-dua nombor itu ialah saat yang dikira dari saat anda menjadi melahu, bukan antara satu sama lain. Jadi dengan lalai, skrin kunci mengambil alih pada lima minit, sama ada penyelamat skrin berjalan atau tidak. Simpan fail itu dan shell akan mengambil masa baharu itu serta-merta.

Jika anda menutup penyelamat skrin sebelum tempoh akhir kunci, itu dikira sebagai aktiviti dan kunci yang menunggu dibatalkan. Anda tidak dikunci keluar hanya kerana menjenguk mesin anda.

Untuk berhenti mengunci semasa melahu sepenuhnya, `Super + Ctrl + I` (atau `flakeos toggle idle`) menghidupkan kekal berjaga, dan penunjuk cawan kopi muncul di bar atas. Itulah yang perlu ditekan sebelum pembentangan panjang atau binaan yang anda mahu tonton. Tekan sekali lagi untuk kembali seperti biasa. `flakeos toggle idle status` mencetak keadaan semasa sebagai JSON jika anda memerlukannya daripada skrip.

Ini tentang penguncian dan penyelamat skrin, bukan kuasa. Tangguh dan hibernasi mempunyai persediaan tersendiri dalam [tidur sistem](37-system-sleep.md).

### Penyelamat skrin

Penyelamat skrin FlakeOS ialah seni ASCII yang berjalan melalui kesan teks rawak, satu contoh bagi setiap monitor. Sebarang kekunci, klik, tatal atau gerakan tetikus menutupnya.

Anda boleh memulakannya atas permintaan daripada _System > Screensaver_ (`Super + Esc` membuka menu System), yang memaksanya muncul walaupun anda telah mematikan penyelamat skrin melahu. Ia tiada kekunci panas tersendiri secara lalai.

`flakeos toggle screensaver` ialah yang mematikan yang melahu itu, jika anda lebih suka pergi terus daripada bekerja kepada dikunci.

Logo yang dilukisnya boleh anda ubah, di bawah _Appearance > Branding > Screensaver_. Muat naik png atau svg dan FlakeOS menukarnya kepada ASCII. Lihat [penjenamaan](42-branding.md).

### Skrin kunci

`Super + Ctrl + L` mengunci mesin. Itu menjalankan skrin kunci daripada shell FlakeOS, mengosongkan paparan, menetapkan semula susun atur papan kekunci anda kepada yang pertama supaya anda tidak menaip kata laluan dalam abjad yang salah, dan, jika anda menjalankannya, mengunci 1Password semasa keluar.

Skrin kunci menerima kata laluan, dan ia juga akan menerima cap jari sebaik sahaja anda menyediakannya. Itu, dan cara lain untuk mengesahkan, diliputi dalam [pengesahan perkakasan](38-hardware-authentication.md).
