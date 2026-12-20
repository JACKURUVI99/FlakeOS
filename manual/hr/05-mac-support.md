# Podrška za Mac

FlakeOS radi na objema vrstama Maca, ali te dvije instalacije imaju malo toga zajedničkog:

- **[Apple Silicon Macovi](#flakeos-for-apple-silicon)** (M1, M2, M3 i MacBook Neo) instaliraju se iz macOS-a, a FlakeOS živi uz macOS.
- **[Intel Macovi](#intel-macs)** instaliraju se s USB sticka kao na PC-ju, a FlakeOS zamjenjuje macOS.

Dobili ste obavijest o FlakeOS Macu? Idite na [Dolazite s FlakeOS Maca](#coming-from-flakeos-mac).

## FlakeOS za Apple Silicon

FlakeOS za Apple Silicon službeno je Omacom rješenje. Instalira se uz macOS, a između njih dvaju birate kad se Mac pokrene.

Radi na ovim Macovima:

| Mac | Čipovi |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Macovi M4 i noviji još nisu podržani. Podrška za M4 testira se na edge kanalu i stiže sljedeća. Instalacijski program provjerava vaš Mac prije nego što išta promijeni.

Na bilo kojem Apple Silicon Macu, uključujući M4 i novije, FlakeOS možete pokrenuti u virtualnom stroju s pomoću [Try FlakeOS](https://github.com/omacom/try-flakeos).

### Što vam je potrebno

- macOS 15 Sequoia ili noviji i administratorski račun
- Slobodan prostor na disku za FlakeOS. Instalacijski program predlaže veličinu i omogućuje vam da je promijenite.
- Sigurnosna kopija vašeg Maca, napajanje i internetska veza. Instalacija preuzima nekoliko gigabajta.

### Instalacija

Instalirate iz macOS-a. macOS ostaje na disku i USB pogon nije potreban.

1. Nabavite FlakeOS Installer. Ili ga instalirajte s pomoću [Homebrewa](https://brew.sh):

   ```sh
   brew install omacom/mac/flakeos
   ```

   Ili ga preuzmite s [flakeos.org](https://flakeos.org/#install) i otvorite ga.

2. Pokrenite instalacijski program. Provjerava vaš Mac, pokazuje vam plan i oslobađa prostor za FlakeOS smanjivanjem particije macOS-a.
3. Kad prva faza završi, dovršite postavljanje u macOS Recoveryju, kako vas instalacijski program vodi kroz postupak: isključite računalo, držite tipku za uključivanje dok se ne pojavi "Loading startup options", odaberite FlakeOS i slijedite korake.
4. Pri prvom pokretanju odaberite lozinku kojom se šifrira FlakeOSjev disk. Ključa za oporavak nema: ako zaboravite lozinku, vaše FlakeOS datoteke ne mogu se oporaviti.

### Prebacivanje između FlakeOSja i macOS-a

Isključite računalo, zatim držite tipku za uključivanje dok se ne pojave mogućnosti pokretanja i odaberite jednu.

### Dobro je znati

- Na MacBookovima M1 i M2 probudite računalo iz mirovanja otvaranjem poklopca ili pritiskom na tipku za uključivanje.
- Nove instalacije započinju na edge [kanalu](47-updates.md#four-channels). Postoji stabilan kanal kao na svakom drugom FlakeOS računalu: prebacite se pod _Update > Channel_ u izborniku FlakeOSja.
- Hibernacija i Secure Boot nisu dostupni na Apple Silicon Macovima.
- Pitanja ili problemi: pitajte na [Discordu](https://discord.gg/tXFUdasqhY).

[README instalacijskog programa](https://github.com/omacom/flakeos-mac-installer#readme) pokriva kanale izdanja, ažuriranje instalacijskog programa i uklanjanje FlakeOSja.

## Intel Macovi

U jednostavnom testu MacBook Pro iz 2019. samo je instaliranjem FlakeOSja ostvario 36 % veće performanse.

![Isti paket testova koji završava za 396 sekundi na macOS-u i za 253 sekunde na FlakeOSju](images/macbook-flakeos.webp)

Na Intel Macu FlakeOS mora biti **jedini** instalirani OS. Tijekom instalacije pogon se briše i macOS se više neće moći pokrenuti. Ako želite, macOS i dalje možete kasnije vratiti putem Internet Recoveryja.

### Instalacija na Intel Macu

Najprije pročitajte [Instalacija FlakeOSja](02-getting-started.md) i pripremite USB stick s x86 ISO-om. Zatim postoje dvije stvari specifične za Mac: dopuštanje Macu da se pokrene s USB-a i pokretanje sa sticka.

#### 1. Onemogućite Secure Boot

Appleov Secure Boot mora biti isključen kako bi se mogli pokrenuti i USB stick i sam FlakeOS:

1. Isključite Mac.
2. Uključite ga i _odmah_ pritisnite i držite `Cmd + R` dok se ne pojavi zaslon učitavanja.
3. Odaberite svog korisnika i unesite lozinku ako se to od vas zatraži.
4. Kad se nađete na zaslonu za oporavak, na traci izbornika odaberite _Utilities > Startup Security Utility_.
5. Unesite lozinku kad se to od vas zatraži radi autentifikacije.
6. Među mogućnostima za Secure Boot odaberite **No Security**.
7. Među mogućnostima za External Boot odaberite **Allow booting from external or removable media**.

#### 2. Pokrenite instalaciju

1. Umetnite USB stick.
2. Ponovno pokrenite Mac i _odmah_ pritisnite i držite `Option` dok ne vidite zaslon s uređajima za pokretanje.
3. Odaberite narančasti uređaj EFI Boot.
4. Nastavite s [instalacijom kao i obično](02-getting-started.md).

Instalacijski program prepoznaje Mac hardver i automatski primjenjuje potrebne ispravke:

- Upravljački programi i firmver za Broadcom Wi-Fi.
- Upravljački program za kameru FaceTime HD na računalima s Broadcomom 1570. Njegov firmver preuzima se od Applea čim Mac dođe na mrežu, budući da instalacijski program radi izvan mreže.
- Upravljački program SPI tipkovnice na modelima MacBooka kojima je potreban i ispravak za obustavu NVMe-a za te iste modele.

### Koji Intel Macovi rade i koliko dobro

Što radi ovisi uglavnom o tome koji Appleov sigurnosni čip Mac ima.

| Mac | Model | Čip | Što očekivati |
| --- | --- | --- | --- |
| MacBook Pro 13-inčni (2016, dva priključka Thunderbolt 3) | A1706 | T1 | Touch Bar i zvuk ne rade |
| MacBook Pro 13-inčni (2016, četiri priključka Thunderbolt 3) | A1708 | T1 | Touch Bar i zvuk ne rade |
| MacBook Pro 15-inčni (2016) | A1707 | T1 | Touch Bar i zvuk ne rade |
| iMac (Retina 5K, 27-inčni, 2017) | A1419 | Nijedan | Pogledajte [u nastavku](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Postavlja se automatski |
| MacBook Pro 13-inčni (2018, četiri priključka Thunderbolt 3) | A1989 | T2 | Postavlja se automatski |
| MacBook Pro 15-inčni (2018) | A1990 | T2 | Postavlja se automatski |
| MacBook Air (Retina, 13-inčni, 2018) | A1932 | T2 | Postavlja se automatski |
| Mac mini (2018) | A1998 | T2 | Postavlja se automatski |
| MacBook Pro 13-inčni (2019, dva priključka Thunderbolt 3) | A2159 | T2 | Postavlja se automatski |
| MacBook Pro 13-inčni (2019, četiri priključka Thunderbolt 3) | A2178 | T2 | Postavlja se automatski |
| MacBook Pro 15-inčni (2019) | A1990 | T2 | Postavlja se automatski |
| iMac (Retina 5K, 27-inčni, 2020) | A2115 (iMac20,1 i iMac20,2) | T2 | Postavlja se automatski |
| MacBook Pro 13-inčni (2020, dva priključka Thunderbolt 3) | A2265 | T2 | Postavlja se automatski |
| MacBook Pro 15-inčni (2020) | A1990 | T2 | Postavlja se automatski |

Čip T1 upotrebljavao se samo u prvoj generaciji modela MacBook Pro s Touch Barom, od kraja 2016. Čip T2 uslijedio je 2017. i trajao je do prelaska na Apple Silicon 2020.

Na modelima s T2 instalacijski program automatski postavlja zakrpani kernel `linux-t2`, konfiguraciju zvuka za T2, Appleov firmver za Broadcom Wi-Fi/Bluetooth i kontrolu ventilatora putem `t2fanrd`. Touch Bar radi na ugrađenoj podršci kernela u stilu Boot Campa.

Zajednica stalno radi na preostalim nedostacima, pa ako vam neki od njih predstavlja problem, pridružite se kanalu #flakeos-on-other na [Discordu](https://discord.gg/tXFUdasqhY) i provjerite postoji li ažuran ispravak.

#### iMac Retina 5K (2017)

27-inčni iMac iz 2017. nema čip T2, pa ga instalacijski program postavlja kao i ostale Intel Macove. Ima sljedeće poznate probleme:

- Zaslon ne radi na svojoj izvornoj razlučivosti 5120×2880: ploča se sastoji od dviju pločica, a standardni upravljački program osvjetljava samo jednu.
- Zvuk ne radi.
- Kontrola svjetline nema učinka.
- Mirovanje zamrzava računalo, a oporavlja ga samo isključivanje i ponovno uključivanje.

Zakrpa zajednice za ovaj model ispravlja zaslon, zvuk i svjetlinu: [flakeos-imac18-3](https://github.com/ahmadtv/flakeos-imac18-3).

### Kamera FaceTime HD

Dvije stvari koje treba znati o ugrađenoj kameri na Intel Macovima:

**Radi tek nakon što Mac bude na mreži.** Firmver kamere preuzima se od Applea. Preuzimanje započinje pri pokretanju i ponavlja se svakih 15 minuta dok je problem mreža; ako se Appleova datoteka promijenila, zaustavlja se i čeka ažuriranje FlakeOSja. Ako se kamera ne pojavi:

| Naredba | Što radi |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Govori zašto preuzimanje nije uspjelo |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Ponovno pokušava preuzimanje |

Ako je preuzimanje završilo, ali kamere i dalje nema, ponovno pokrenite računalo kako bi se upravljački program učitao.

**Zatvorite aplikacije kamere prije hibernacije.** Upravljački program kamere zamrzava računalo ako je učitan kad Mac hibernira, pa ga FlakeOS najprije uklanja, a ne može ga ukloniti dok neka aplikacija drži kameru otvorenom. U tom se slučaju hibernacija otkazuje obaviješću u kojoj se imenuje aplikacija: zatvorite je i ponovno hibernirajte. To uključuje automatsko hiberniranje pri kritično niskoj bateriji i obustavu pa hibernaciju, koja se odbija prije nego što se obustavi. Običnu obustavu sam upravljački program odbija dok je kamera otvorena, bez obavijesti.

## Dolazite s FlakeOS Maca

FlakeOS Mac, raniji FlakeOS za Apple Silicon Macove, sada je dio FlakeOSja za Apple Silicon i svaki Mac koji ga je pokretao je podržan. Vaša trenutna instalacija nastavlja raditi, a njezini se sistemski paketi i dalje ažuriraju, ali više ne dobiva ažuriranja FlakeOSja.

Nema roka ni nadogradnje na licu mjesta: napravite sigurnosnu kopiju, uklonite staru instalaciju, instalirate iznova i vratite podatke. Koraci od 2 do 5 odvijaju se u macOS-u, pa otvorite ovu stranicu na telefonu prije ponovnog pokretanja.

1. **Napravite sigurnosnu kopiju iz FlakeOSja, izvan Maca.** Uklanjanje stare instalacije briše je, a macOS ne može čitati FlakeOSjev disk. Kopirajte svoju početnu mapu na vanjski pogon ili drugo računalo, uključujući SSH i GPG ključeve, profile preglednika i rad koji još niste poslali. Spremite popis paketa naredbom `pacman -Qqe > ~/packages.txt`. Napravite i sigurnosnu kopiju macOS-a, budući da i uklanjanje i instalacija mijenjaju veličinu njegova diska.
2. **Pokrenite Mac u macOS-u.** Isključite ga, držite tipku za uključivanje dok se ne pojave mogućnosti pokretanja i odaberite macOS.
3. **Instalirajte FlakeOS Installer** kako je prikazano u [Instalaciji](#installing).
4. **Uklonite staru instalaciju.** Otvorite FlakeOS Installer i odaberite _Installation > Remove FlakeOS_. Pokazuje što će izbrisati i vraća prostor macOS-u. Ako ne prepozna vašu instalaciju, zaustavlja se bez promjena na disku. Zatražite pomoć na [Discordu](https://discord.gg/tXFUdasqhY) umjesto da particije brišete ručno, čime biste mogli izbrisati macOS.
5. **Instalirajte FlakeOS za Apple Silicon** instalacijskim programom.
6. **Vratite svoje datoteke.** Vraćajte postavke dio po dio umjesto da kopirate cijeli `~/.config` preko novih zadanih postavki, budući da stare postavke mogu nadjačati nove.
