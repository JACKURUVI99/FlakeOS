# Rangkaian

Untuk menyambung ke Wi-Fi, klik ikon rangkaian di [bar atas](09-the-top-bar.md) atau tekan `Super + Ctrl + N`. Panel itu mengimbas rangkaian Wi-Fi, menunjukkan kekuatan isyarat, dan membuat sambungan. Ethernet tidak memerlukan apa-apa langsung: cucuk sahaja dan ia terus berfungsi.

Jika anda lebih suka kekal di terminal, `nmtui` memberikan kawalan yang sama kepada anda, dan terdapat juga kumpulan perintah `flakeos network`, yang diterangkan [di bawah](#networking-from-the-terminal). Di sebalik semua ini ialah NetworkManager, perkhidmatan rangkaian Linux yang standard.

## Log masuk ke Wi-Fi hotel dan lapangan terbang

Hotel, lapangan terbang, dan kedai kopi selalunya membenarkan anda menyertai Wi-Fi mereka tetapi menyekat internet sehingga anda log masuk atau menerima syarat mereka di halaman web. FlakeOS menyedari apabila rangkaian melakukan perkara ini.

1. Sambung ke rangkaian seperti biasa daripada panel rangkaian (`Super + Ctrl + N`).
2. Rangkaian ditandakan _Log masuk diperlukan_, dan panel menunjukkan butang _Log masuk ke rangkaian_. Klik butang itu.
3. Halaman log masuk rangkaian dibuka dalam tetingkap terapung kecil. Log masuk atau terima syaratnya.
4. Tetingkap tertutup dengan sendirinya sebaik sahaja anda dalam talian.

Jika anda menggunakan nod keluar [Tailscale](#tailscale), FlakeOS menjedanya semasa anda log masuk, kerana halaman log masuk tidak boleh dicapai melalui terowong itu, dan menghidupkan semula nod keluar yang sama sebaik sahaja anda dalam talian. Pemberitahuan memberitahu anda apabila ia melakukan kedua-duanya.

Jika panel sebaliknya memaparkan _Akses internet terhad_, rangkaian tidak mempunyai halaman log masuk untuk ditawarkan. Ia bersambung, tetapi internet di sebaliknya tidak menjawab.

## Berkongsi Wi-Fi anda

Daripada membacakan kata laluan yang panjang dengan kuat, jalankan _Persediaan > Rangkaian > Kod QR_ dalam menu FlakeOS (`Super + Space`) semasa anda menggunakan Wi-Fi. Itu memaparkan kod QR pada skrin yang boleh diimbas oleh mana-mana kamera telefon untuk menyertai rangkaian. Ia salah satu perkara yang akan anda gunakan lebih kerap daripada yang anda sangka sebaik sahaja anda tahu ia ada di situ.

Jika anda benar-benar memerlukan kata laluan itu sendiri, `flakeos network password <interface>` mencetaknya.

## Wi-Fi tempat kerja dan universiti

Untuk eduroam atau Wi-Fi tempat kerja, ikut arahan persediaan Linux institusi anda. Gunakan profil sambungan yang disediakannya, atau konfigurasikan kaedah pengesahan, sijil dipercayai, dan nama pelayan yang ditetapkannya dalam NetworkManager.

Panel rangkaian FlakeOS dan perintah Wi-Fi-nya boleh mencipta profil PEAP/MSCHAPv2 daripada nama pengguna dan frasa laluan. Kedua-duanya membiarkan tetapan sijil pelayan kosong, jadi komputer anda tidak boleh mengesahkan rangkaian itu milik institusi anda.

## Rangkaian tersembunyi

Rangkaian yang tidak menyiarkan namanya tidak akan muncul dalam senarai, jadi anda menyertainya mengikut nama daripada terminal:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jika diminta, masukkan kata laluan Wi-Fi. NetworkManager menyimpan sambungan itu untuk kali seterusnya.

## IP statik pada Ethernet

Ethernet mendapatkan alamatnya secara automatik. Jika anda memerlukan alamat tetap, misalnya untuk pelayan atau rangkaian tanpa DHCP, tetapkan alamat itu daripada terminal:

```
flakeos network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`flakeos network ethernet dhcp` mengembalikan pengalamatan automatik, dan `flakeos network ethernet status` menunjukkan kelajuan pautan dan alamat semasa. Jika anda menetapkan DNS dengan `--dns`, profil berwayar mengekalkan tetapan itu. Untuk mengembalikan DNS automatik merentas sistem, pilih _Persediaan > Rangkaian > DNS > DHCP_.

## Rangkaian daripada terminal

Semua yang dilakukan oleh panel rangkaian mempunyai perintah, yang juga digunakan oleh ejen anda:

| Perintah | Fungsinya |
| --- | --- |
| `flakeos network wifi status` | Radio, sambungan, isyarat, jalur, dan IP |
| `flakeos network wifi list --rescan` | Rangkaian berdekatan (`--known` untuk rangkaian yang disimpan) |
| `flakeos network wifi connect <ssid>` | Sertai rangkaian |
| `flakeos network wifi disconnect` | Tinggalkan rangkaian semasa |
| `flakeos network wifi forget <ssid>` | Padam rangkaian yang disimpan |
| `flakeos network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `flakeos network ethernet status` | Antara muka berwayar, kelajuan pautan, dan IP |
| `flakeos network ethernet static`, `dhcp` | Alamat tetap atau automatik |

Tambahkan `--json` pada kebanyakan perintah itu untuk output yang boleh dibaca oleh skrip.

## DNS

FlakeOS menggunakan apa sahaja DNS yang diberikan oleh rangkaian anda melalui DHCP. Anda boleh menggantikannya untuk seluruh mesin di bawah _Persediaan > Rangkaian > DNS_, di mana Cloudflare dan Google hanya sejauh satu klik. Pilih _Tersuai_ untuk menaip pelayan anda sendiri.

Daripada terminal, `flakeos dns` mencetak pembekal semasa dan `flakeos dns Cloudflare` menetapkan satu pembekal.

## Menetapkan jalur Wi-Fi

Jika penghala anda meletakkan 2.4GHz, 5GHz, dan 6GHz pada nama rangkaian yang sama, komputer riba anda kadangkala akan berpegang pada jalur yang perlahan. `flakeos network band` menunjukkan jalur yang sedang anda gunakan, dan `flakeos network band 5` menetapkannya. Gunakan `auto` untuk membiarkannya memilih semula.

Ini menetapkan jalur dan bukannya titik akses tertentu, jadi anda terus merayau antara AP seperti biasa.

## Seberapa pantaskah ia?

_Pencetus > Ujian Kelajuan > Ujian Kelajuan Rangkaian_ mengukur kelajuan naik dan turun sebenar anda dengan sepasang dail. Daripada terminal, perintahnya ialah `flakeos network speedtest down` atau `up`. Ia mengukur menggunakan perkhidmatan FlakeOS sendiri dan hanya mengira pemindahan ujiannya sendiri, jadi muat turun lain yang berjalan pada masa yang sama boleh memperlahankan keputusannya tetapi tidak ditambah kepadanya. (Terdapat ujian kelajuan cakera di sebelahnya dalam menu itu, jika anda menanda aras kesesakan yang satu lagi.)

## Menamakan semula komputer anda

Nama komputer anda ialah nama yang dilihat oleh mesin lain pada rangkaian dan dalam Tailscale. Anda memilihnya semasa persediaan, dan anda menukarnya dengan _Persediaan > Rangkaian > Nama Hos_ dalam menu FlakeOS, atau `flakeos setup hostname workshop` dalam terminal.

Nama boleh menggunakan huruf, nombor, dan tanda sempang, sehingga 63 aksara, dan tidak boleh bermula atau berakhir dengan tanda sempang.

## Tembok api

Tembok api hidup secara lalai dan menyekat semua trafik masuk, dengan satu pengecualian: port 53317, supaya perkongsian fail LocalSend (lihat [GUIs](20-guis.md)) berfungsi terus tanpa persediaan tambahan.

SSH, untuk log masuk ke mesin ini dari jauh, dimatikan sehingga anda menghidupkannya dengan _Persediaan > Keselamatan > SSH > Benarkan Log Masuk SSH_, yang memulakan perkhidmatan itu, membuka port 22 dengan had kadar terhadap brute force, dan membenarkan satu kunci. Docker juga dikunci, supaya kontena tidak boleh mendedahkan diri mereka kepada dunia secara tidak sengaja. Lihat [keselamatan](49-security.md#the-firewall) untuk cerita penuhnya.

## Tailscale

[Tailscale](https://tailscale.com/) ialah VPN mesh yang memudahkan dan mengamankan capaian kepada semua komputer dan pelayan anda melalui internet. Pasangkannya dengan _Pasang > Perkhidmatan > Tailscale_.

Itu memberikan anda panel Tailscale di bar atas, yang menyambung dan memutuskan tailnet anda (nama Tailscale untuk rangkaian peribadi mesin anda), menukar akaun, dan memilih nod keluar. Mesin anda sendiri dan wilayah Mullvad kedua-duanya muncul dalam senarai itu.

Panel itu juga melayari mesin anda, dan di situlah Taildrop, penghantaran fail Tailscale, berada:

| Kekunci | Pada mesin yang dipilih |
| --- | --- |
| `s` | Hantar fail kepadanya |
| `c` | Salin IP-nya |
| `n` | Salin namanya |
| `d` | Salin nama DNS penuhnya |

Persamaan terminalnya ialah `flakeos tailscale send <machine> [file...]`. Fail yang dihantar kepada anda masuk ke `~/Downloads` secara automatik, dan pemberitahuan yang mengumumkan ketibaannya menunggu sehingga anda mengkliknya untuk membuka atau menutupnya, jadi fail yang muncul semasa anda tiada masih ada apabila anda kembali.

Memasangnya juga menambah aplikasi web untuk konsol pentadbir Tailscale.

### Mencapai tailnet lain

Tailscale berada pada satu tailnet pada satu masa, jadi mencapai mesin kerja daripada tailnet rumah anda bermakna bertukar berulang-alik. Jambatan menyelamatkan anda daripada perkara itu. Pilih sambungan lain dalam panel Tailscale dan tekan `b` (atau butang jambatannya), log masuk kepadanya dalam pelayar, dan mesinnya menjawab melalui ssh di `<machine>.<tailnet>.local` semasa Tailscale kekal di tempatnya:

```
ssh server.example.com.local
```

Itu merangkumi semua yang melalui ssh, seperti git, rsync, scp, dan terminal jauh. Remote Git seperti `https://server.example.com/app.git` juga berfungsi, pada port standard. Laman webnya dibuka dalam Chromium, Chrome, dan Brave dengan nama mereka sendiri, seperti `https://server.example.com` atau nama `ts.net` mesin itu, sebaik sahaja pelayar dimulakan semula selepas jambatan diwujudkan, yang FlakeOS tawarkan untuk lakukan untuk anda. Semasa jambatan tidak aktif, laman itu bersambung terus, jadi laman itu masih dibuka apabila Tailscale sendiri berada pada tailnet itu. Jambatan itu muncul dalam tailnet lain sebagai mesin tersendiri, dinamakan sempena mesin ini dengan `-bridge` di hujungnya, dan ia bermula semula pada setiap log masuk sehingga anda menekan `b` sekali lagi. Itu mengeluarkannya, yang meninggalkannya dalam senarai mesin tailnet lain sebagai luar talian sehingga seseorang mengalih keluarnya dalam konsol pentadbir. Mesinnya juga muncul di bawah Mesin dalam panel, mengikut nama yang digunakan oleh ssh untuk mencapainya, dan Taildrop berfungsi dengan peranti anda sendiri di situ dalam kedua-dua arah: hantar fail kepada mereka daripada panel, dan apa yang mereka hantar kepada jambatan masuk ke `~/Downloads` seperti yang lain. Persamaan terminalnya ialah `flakeos tailscale bridge add|remove|list`.

## VPN lain

Tailscale dan NordVPN mempunyai pemasang di bawah _Pasang > Perkhidmatan_ (lihat [aplikasi dan perkhidmatan komersial](22-commercial-apps-services.md)). Untuk VPN yang diberikan oleh majikan atau pembekal anda sebagai fail konfigurasi, anda menggunakan NetworkManager terus daripada terminal. Panel rangkaian tidak menyenaraikan sambungan VPN, jadi menghidupkan dan mematikannya juga dilakukan di situ.

**WireGuard** tidak memerlukan apa-apa dipasang. Dengan fail `.conf` yang diberikan kepada anda:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Sambungan dinamakan sempena fail itu. NetworkManager mendayakan sambungan automatik untuk terowong yang diimport. Untuk sambungan yang anda mahu mulakan secara manual, jalankan `nmcli connection modify work connection.autoconnect no`. Simpan fail konfigurasi asal secara peribadi kerana ia mengandungi kunci peribadi anda.

**OpenVPN** memerlukan pemalam NetworkManager terlebih dahulu, yang tidak diprapasang:

```
flakeos pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` meminta nama pengguna dan kata laluan jika VPN memerlukannya. `nmtui` juga boleh menghidupkan dan mematikan kedua-dua jenis itu, di bawah _Aktifkan sambungan_.

## Apabila ia berhenti berfungsi

Sebelum but semula, cuba mulakan semula bahagian yang bermasalah itu sahaja: _Kemas Kini > Perkakasan > Wi-Fi_ dalam menu FlakeOS. Lihat [penyelesaian masalah](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Untuk menyemak sama ada perkakasan Wi-Fi dan Bluetooth berfungsi langsung, jalankan `flakeos rollcall`. Lihat [adakah semua perkakasan saya berfungsi?](50-troubleshooting.md#is-all-my-hardware-working).
