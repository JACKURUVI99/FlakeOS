# Suport pentru Mac

FlakeOS rulează pe ambele tipuri de Mac, dar cele două instalări au puține lucruri în comun:

- **[Mac-uri cu Apple Silicon](#flakeos-for-apple-silicon)** (M1, M2, M3 și MacBook Neo) se instalează din macOS, iar FlakeOS trăiește alături de macOS.
- **[Mac-uri Intel](#intel-macs)** se instalează de pe un stick USB ca un PC, iar FlakeOS înlocuiește macOS.

Ai primit o notificare despre FlakeOS Mac? Mergi la [Dacă vii de la FlakeOS Mac](#coming-from-flakeos-mac).

## FlakeOS pentru Apple Silicon

FlakeOS pentru Apple Silicon este o soluție oficială Omacom. Se instalează alături de macOS, iar tu alegi între cele două când pornește Mac-ul tău.

Rulează pe aceste Mac-uri:

| Mac | Cipuri |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Mac-urile M4 și mai noi nu sunt încă acceptate. Asistența pentru M4 este în testare pe canalul edge și urmează. Programul de instalare îți verifică Mac-ul înainte să schimbe ceva.

Pe orice Mac cu Apple Silicon, inclusiv M4 și mai noi, poți rula FlakeOS într-o mașină virtuală cu [Try FlakeOS](https://github.com/omacom/try-flakeos).

### De ce ai nevoie

- macOS 15 Sequoia sau mai nou, și un cont de administrator
- Spațiu liber pe disc pentru FlakeOS. Programul de instalare sugerează o dimensiune și te lasă să o schimbi.
- O copie de rezervă a Mac-ului tău, alimentare și o conexiune la internet. Instalarea descarcă mai mulți gigabiți.

### Instalarea

Instalezi din macOS. macOS rămâne pe disc și nu ai nevoie de o unitate USB.

1. Obține programul de instalare FlakeOS. Fie îl instalezi cu [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/flakeos
   ```

   Fie îl descarci de pe [flakeos.org](https://flakeos.org/#install) și îl deschizi.

2. Rulează programul de instalare. Îți verifică Mac-ul, îți arată planul și face loc pentru FlakeOS micșorând partiția macOS.
3. Când prima etapă s-a terminat, încheie configurarea în macOS Recovery, așa cum te ghidează programul de instalare: oprește computerul, ține apăsat butonul de pornire până apare "Loading startup options", alege FlakeOS și urmează pașii.
4. La prima pornire, alege parola care criptează discul FlakeOS. Nu există cheie de recuperare: dacă uiți parola, fișierele tale din FlakeOS nu pot fi recuperate.

### Comutarea între FlakeOS și macOS

Oprește computerul, apoi ține apăsat butonul de pornire până apar opțiunile de pornire și alege una.

### Bine de știut

- Pe MacBook-urile M1 și M2, trezește computerul din repaus deschizând capacul sau apăsând butonul de pornire.
- Instalările noi pornesc pe [canalul](47-updates.md#four-channels) edge. Există un canal stabil ca pe orice alt computer cu FlakeOS: comută din _Update > Channel_ în meniul FlakeOS.
- Hibernarea și Secure Boot nu sunt disponibile pe Mac-urile cu Apple Silicon.
- Întrebări sau probleme: întreabă pe [Discord](https://discord.gg/tXFUdasqhY).

[README-ul programului de instalare](https://github.com/omacom/flakeos-mac-installer#readme) acoperă canalele de lansare, actualizarea programului de instalare și eliminarea FlakeOS.

## Mac-uri Intel

Într-un test simplu, un MacBook Pro din 2019 a câștigat 36% la performanță doar instalând FlakeOS.

![Același set de teste terminându-se în 396 de secunde pe macOS și 253 de secunde pe FlakeOS](images/macbook-flakeos.webp)

Pe un Mac Intel, FlakeOS trebuie să fie **singurul** sistem de operare instalat. În timpul instalării, unitatea este ștearsă și macOS nu va mai putea fi pornit. Poți totuși restaura macOS mai târziu prin Internet Recovery, dacă vrei.

### Instalarea pe un Mac Intel

Citește mai întâi [Instalarea FlakeOS](02-getting-started.md) și pregătește stickul USB cu ISO-ul x86. Apoi urmează două părți specifice Mac-ului: să permiți Mac-ului să pornească de pe USB și pornirea de pe stick.

#### 1. Dezactivează Secure Boot

Secure Boot de la Apple trebuie să fie dezactivat pentru a porni atât stickul USB, cât și FlakeOS în sine:

1. Oprește Mac-ul.
2. Pornește-l și apasă _imediat_ și ține apăsat `Cmd + R` până vezi ecranul de încărcare.
3. Selectează utilizatorul tău și introdu parola dacă ți se cere.
4. Odată ajuns pe ecranul de recuperare, alege _Utilities > Startup Security Utility_ din bara de meniu.
5. Introdu parola când ți se cere să te autentifici.
6. Alege **No Security** dintre opțiunile Secure Boot.
7. Alege **Allow booting from external or removable media** dintre opțiunile External Boot.

#### 2. Pornește instalarea

1. Introdu stickul USB.
2. Repornește Mac-ul și apasă _imediat_ și ține apăsat `Option` până vezi un ecran cu dispozitive de pornire.
3. Selectează dispozitivul portocaliu EFI Boot.
4. Continuă cu [instalarea ca de obicei](02-getting-started.md).

Programul de instalare detectează hardware-ul Mac și aplică automat corecțiile necesare:

- Drivere și firmware Wi-Fi Broadcom.
- Driverul pentru camera FaceTime HD pe computerele cu un Broadcom 1570. Firmware-ul său este descărcat de la Apple odată ce Mac-ul este online, deoarece programul de instalare funcționează offline.
- Driverul pentru tastatura SPI pe modelele MacBook care au nevoie de el și o corecție pentru suspendarea NVMe pentru aceleași modele.

### Ce Mac-uri Intel funcționează și cât de bine

Ce funcționează depinde în mare parte de ce cip de securitate Apple are Mac-ul.

| Mac | Model | Cip | La ce să te aștepți |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar și sunetul nu funcționează |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar și sunetul nu funcționează |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar și sunetul nu funcționează |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | Vezi [mai jos](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Configurat automat |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Configurat automat |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Configurat automat |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Configurat automat |
| Mac mini (2018) | A1998 | T2 | Configurat automat |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Configurat automat |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Configurat automat |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Configurat automat |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 și iMac20,2) | T2 | Configurat automat |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Configurat automat |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Configurat automat |

Cipul T1 a fost folosit doar în modelele MacBook Pro de primă generație cu Touch Bar, de la sfârșitul anului 2016. Cipul T2 a urmat în 2017 și a rezistat până la trecerea la Apple Silicon în 2020.

Pe modelele T2, programul de instalare configurează automat kernelul `linux-t2` corectat, configurația audio T2, firmware-ul Wi-Fi/Bluetooth Broadcom de la Apple și controlul ventilatoarelor prin `t2fanrd`. Touch Bar rulează pe suportul în stil Boot Camp încorporat în kernel.

Comunitatea lucrează constant la lacunele rămase, așa că, dacă una dintre ele este o problemă pentru tine, vino în #flakeos-on-other pe [Discord](https://discord.gg/tXFUdasqhY) și vezi dacă există o corecție actualizată.

#### iMac Retina 5K (2017)

iMac-ul de 27 de inci din 2017 nu are cip T2, așa că programul de instalare îl configurează ca pe celelalte Mac-uri Intel. Are aceste probleme cunoscute:

- Ecranul nu rulează la rezoluția sa nativă de 5120×2880: panoul este format din două dale, iar driverul standard aprinde doar una.
- Sunetul nu funcționează.
- Controlul luminozității nu are niciun efect.
- Repausul blochează computerul și îl recuperezi doar oprindu-l și pornindu-l din nou.

Un program comunitar de corecție pentru acest model repară ecranul, sunetul și luminozitatea: [flakeos-imac18-3](https://github.com/ahmadtv/flakeos-imac18-3).

### Camera FaceTime HD

Două lucruri de știut despre camera încorporată pe Mac-urile Intel:

**Funcționează doar după ce Mac-ul a fost online.** Firmware-ul camerei este descărcat de la Apple. Descărcarea începe la pornire și este reîncercată la fiecare 15 minute cât timp problema este rețeaua; dacă fișierul de la Apple s-a schimbat, se oprește și așteaptă o actualizare FlakeOS. Dacă camera nu apare:

| Comandă | Ce face |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Spune de ce a eșuat descărcarea |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Încearcă din nou descărcarea |

Dacă descărcarea s-a terminat, dar camera tot nu este acolo, repornește pentru a încărca driverul.

**Închide aplicațiile care folosesc camera înainte să hibernezi.** Driverul camerei blochează computerul dacă este încărcat când Mac-ul hibernează, așa că FlakeOS îl descarcă mai întâi, iar el nu poate fi descărcat cât timp o aplicație ține camera deschisă. În acest caz, hibernarea este anulată cu o notificare care numește aplicația: închide-o și hibernează din nou. Asta include hibernarea automată la baterie critică și suspend-then-hibernate, care este refuzată înainte să intre în suspendare. Suspendarea obișnuită este refuzată chiar de driver cât timp camera este deschisă, fără notificare.

## Dacă vii de la FlakeOS Mac

FlakeOS Mac, versiunea anterioară a FlakeOS pentru Mac-urile cu Apple Silicon, face acum parte din FlakeOS pentru Apple Silicon, iar fiecare Mac care l-a rulat este acceptat. Instalarea ta actuală continuă să ruleze, iar pachetele sale de sistem se actualizează în continuare, dar nu mai primește actualizări FlakeOS.

Nu există termen-limită și nici actualizare pe loc: faci copie de rezervă, elimini instalarea veche, instalezi de la zero și restaurezi. Pașii de la 2 la 5 au loc în macOS, așa că deschide această pagină pe telefon înainte să repornești.

1. **Fă copie de rezervă din FlakeOS, în afara Mac-ului.** Eliminarea instalării vechi o șterge, iar macOS nu poate citi discul FlakeOS. Copiază folderul tău personal pe o unitate externă sau pe alt computer, inclusiv cheile SSH și GPG, profilurile de browser și lucrările pentru care nu ai făcut încă push. Salvează lista de pachete cu `pacman -Qqe > ~/packages.txt`. Fă copie de rezervă și pentru macOS, deoarece atât eliminarea, cât și instalarea îi redimensionează discul.
2. **Pornește Mac-ul în macOS.** Oprește-l, ține apăsat butonul de pornire până apar opțiunile de pornire și alege macOS.
3. **Instalează programul de instalare FlakeOS** așa cum se arată în [Instalarea](#installing).
4. **Elimină instalarea veche.** Deschide programul de instalare FlakeOS și alege _Installation > Remove FlakeOS_. Îți arată ce va șterge și returnează spațiul către macOS. Dacă nu îți recunoaște instalarea, se oprește fără să schimbe discul. Cere ajutor pe [Discord](https://discord.gg/tXFUdasqhY) în loc să ștergi partiții manual, lucru care poate șterge macOS.
5. **Instalează FlakeOS pentru Apple Silicon** cu programul de instalare.
6. **Restaurează-ți fișierele.** Readu-ți setările bucată cu bucată, în loc să copiezi tot `~/.config` peste valorile implicite noi, deoarece setările vechi le pot suprascrie.
