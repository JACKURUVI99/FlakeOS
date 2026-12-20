# Mac palaikymas

FlakeOS veikia abiejų tipų Mac kompiuteriuose, tačiau abu diegimo būdai turi mažai ką bendro:

- **[Apple Silicon Mac kompiuteriai](#flakeos-for-apple-silicon)** (M1, M2, M3 ir MacBook Neo) diegiami iš macOS, o FlakeOS gyvena šalia macOS.
- **[Intel Mac kompiuteriai](#intel-macs)** diegiami iš USB atmintinės kaip PC, o FlakeOS pakeičia macOS.

Gavote pranešimą apie FlakeOS Mac? Eikite į [Perėjimas nuo FlakeOS Mac](#coming-from-flakeos-mac).

## FlakeOS, skirta Apple Silicon

FlakeOS, skirta Apple Silicon, yra oficialus Omacom sprendimas. Ji įdiegiama šalia macOS, o paleidžiant Mac pasirenkate vieną iš dviejų.

Ji veikia šiuose Mac kompiuteriuose:

| Mac | Lustai |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 ir naujesni Mac kol kas nepalaikomi. M4 palaikymas testuojamas edge kanale ir bus kitas. Diegimo programa patikrina jūsų Mac prieš ką nors keisdama.

Bet kuriame Apple Silicon Mac, įskaitant M4 ir naujesnius, galite paleisti FlakeOS virtualioje mašinoje naudodami [Try FlakeOS](https://github.com/omacom/try-flakeos).

### Ko jums reikia

- macOS 15 Sequoia arba naujesnės versijos ir administratoriaus paskyros
- Laisvos vietos diske FlakeOS. Diegimo programa pasiūlo dydį ir leidžia jį pakeisti.
- Mac atsarginės kopijos, maitinimo ir interneto ryšio. Diegimo metu atsisiunčiami keli gigabaitai.

### Diegimas

Diegiate iš macOS. macOS lieka diske ir USB atmintinės nereikia.

1. Gaukite FlakeOS Installer. Arba įdiekite ją naudodami [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/flakeos
   ```

   Arba atsisiųskite ją iš [flakeos.org](https://flakeos.org/#install) ir atidarykite.

2. Paleiskite diegimo programą. Ji patikrina jūsų Mac, parodo planą ir padaro vietos FlakeOS sumažindama macOS skaidinį.
3. Kai pirmasis etapas baigtas, užbaikite sąranką macOS Recovery aplinkoje, kaip nurodo diegimo programa: išjunkite, laikykite nuspaudę maitinimo mygtuką, kol pasirodys "Loading startup options", pasirinkite FlakeOS ir atlikite veiksmus.
4. Pirmą kartą paleidę, pasirinkite slaptažodį, kuriuo šifruojamas FlakeOS diskas. Atkūrimo rakto nėra: jei pamiršite slaptažodį, jūsų FlakeOS failų atkurti nepavyks.

### Perjungimas tarp FlakeOS ir macOS

Išjunkite, tada laikykite nuspaudę maitinimo mygtuką, kol pasirodys paleidimo parinktys, ir pasirinkite vieną.

### Verta žinoti

- M1 ir M2 MacBook kompiuteriuose pažadinkite iš miego atidarę dangtį arba paspaudę maitinimo mygtuką.
- Nauji diegimai prasideda edge [kanale](47-updates.md#four-channels). Yra stabilus kanalas, kaip ir kiekviename kitame FlakeOS kompiuteryje: perjunkite FlakeOS meniu skiltyje _Update > Channel_.
- Užmigdymas ir Secure Boot Apple Silicon Mac kompiuteriuose negalimi.
- Klausimai ar problemos: klauskite [Discord](https://discord.gg/tXFUdasqhY).

[Diegimo programos README](https://github.com/omacom/flakeos-mac-installer#readme) aprašomi leidimų kanalai, diegimo programos atnaujinimas ir FlakeOS pašalinimas.

## Intel Mac kompiuteriai

Atlikus paprastą testą, 2019 m. MacBook Pro našumas vien įdiegus FlakeOS išaugo 36%.

![Tas pats testų rinkinys baigiasi per 396 sekundes macOS ir per 253 sekundes FlakeOS](images/macbook-flakeos.webp)

Intel Mac kompiuteryje FlakeOS turi būti **vienintelė** įdiegta OS. Diegimo metu diskas ištrinamas ir macOS nebebus galima paleisti. Jei norėsite, vėliau vis tiek galėsite atkurti macOS naudodami Internet Recovery.

### Diegimas Intel Mac kompiuteryje

Pirmiausia perskaitykite [FlakeOS diegimas](02-getting-started.md) ir paruoškite USB atmintinę su x86 ISO. Tada yra dvi Mac būdingos dalys: leisti Mac paleisti iš USB ir paleisti iš atmintinės.

#### 1. Išjunkite Secure Boot

Apple Secure Boot turi būti išjungtas, kad būtų galima paleisti ir USB atmintinę, ir pačią FlakeOS:

1. Išjunkite Mac.
2. Įjunkite jį ir _nedelsdami_ paspauskite ir laikykite `Cmd + R`, kol pamatysite įkėlimo ekraną.
3. Pasirinkite savo naudotoją ir, jei prašoma, įveskite slaptažodį.
4. Patekę į atkūrimo ekraną, meniu juostoje pasirinkite _Utilities > Startup Security Utility_.
5. Kai būsite paprašyti patvirtinti tapatybę, įveskite slaptažodį.
6. Secure Boot parinktyse pasirinkite **No Security**.
7. External Boot parinktyse pasirinkite **Allow booting from external or removable media**.

#### 2. Pradėkite diegimą

1. Įkiškite USB atmintinę.
2. Paleiskite Mac iš naujo ir _nedelsdami_ paspauskite ir laikykite `Option`, kol pamatysite paleidimo įrenginių ekraną.
3. Pasirinkite oranžinį EFI Boot įrenginį.
4. Tęskite [diegimą kaip įprasta](02-getting-started.md).

Diegimo programa aptinka Mac aparatinę įrangą ir automatiškai pritaiko reikiamus pataisymus:

- Broadcom Wi-Fi tvarkyklės ir programinė aparatinė įranga.
- FaceTime HD kameros tvarkyklė kompiuteriuose su Broadcom 1570. Jos programinė aparatinė įranga atsisiunčiama iš Apple, kai Mac prisijungia prie interneto, nes diegimo programa veikia neprisijungusi.
- SPI klaviatūros tvarkyklė MacBook modeliuose, kuriems jos reikia, ir NVMe pristabdymo pataisymas tiems patiems modeliams.

### Kurie Intel Mac veikia ir kaip gerai

Tai, kas veikia, daugiausia priklauso nuo to, kokį Apple saugos lustą turi Mac.

| Mac | Modelis | Lustas | Ko tikėtis |
| --- | --- | --- | --- |
| MacBook Pro 13 colių (2016, du Thunderbolt 3 prievadai) | A1706 | T1 | Touch Bar ir garsas neveikia |
| MacBook Pro 13 colių (2016, keturi Thunderbolt 3 prievadai) | A1708 | T1 | Touch Bar ir garsas neveikia |
| MacBook Pro 15 colių (2016) | A1707 | T1 | Touch Bar ir garsas neveikia |
| iMac (Retina 5K, 27 colių, 2017) | A1419 | Nėra | Žr. [toliau](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Nustatoma automatiškai |
| MacBook Pro 13 colių (2018, keturi Thunderbolt 3 prievadai) | A1989 | T2 | Nustatoma automatiškai |
| MacBook Pro 15 colių (2018) | A1990 | T2 | Nustatoma automatiškai |
| MacBook Air (Retina, 13 colių, 2018) | A1932 | T2 | Nustatoma automatiškai |
| Mac mini (2018) | A1998 | T2 | Nustatoma automatiškai |
| MacBook Pro 13 colių (2019, du Thunderbolt 3 prievadai) | A2159 | T2 | Nustatoma automatiškai |
| MacBook Pro 13 colių (2019, keturi Thunderbolt 3 prievadai) | A2178 | T2 | Nustatoma automatiškai |
| MacBook Pro 15 colių (2019) | A1990 | T2 | Nustatoma automatiškai |
| iMac (Retina 5K, 27 colių, 2020) | A2115 (iMac20,1 ir iMac20,2) | T2 | Nustatoma automatiškai |
| MacBook Pro 13 colių (2020, du Thunderbolt 3 prievadai) | A2265 | T2 | Nustatoma automatiškai |
| MacBook Pro 15 colių (2020) | A1990 | T2 | Nustatoma automatiškai |

T1 lustas buvo naudojamas tik pirmosios kartos MacBook Pro modeliuose su Touch Bar, nuo 2016 m. pabaigos. T2 lustas pasirodė 2017 m. ir buvo naudojamas iki perėjimo prie Apple Silicon 2020 m.

T2 modeliuose diegimo programa automatiškai nustato pataisytą `linux-t2` branduolį, T2 garso konfigūraciją, Apple Broadcom Wi-Fi/Bluetooth programinę aparatinę įrangą ir ventiliatorių valdymą per `t2fanrd`. Touch Bar veikia naudodama branduolyje integruotą Boot Camp stiliaus palaikymą.

Bendruomenė nuolat dirba ties likusiais trūkumais, todėl jei kuris nors jums kelia problemų, prisijunkite prie #flakeos-on-other [Discord](https://discord.gg/tXFUdasqhY) ir pažiūrėkite, ar yra naujausias pataisymas.

#### iMac Retina 5K (2017)

2017 m. 27 colių iMac neturi T2 lusto, todėl diegimo programa jį nustato kaip kitus Intel Mac. Jis turi šias žinomas problemas:

- Ekranas neveikia savo natūralia 5120×2880 raiška: skydelis sudarytas iš dviejų plytelių, o standartinė tvarkyklė apšviečia tik vieną.
- Garsas neveikia.
- Ryškumo valdymas neturi jokio poveikio.
- Užmigdžius kompiuteris pakimba, ir jį atkuria tik maitinimo išjungimas ir įjungimas.

Bendruomenės pataisymų programa šiam modeliui pataiso ekraną, garsą ir ryškumą: [flakeos-imac18-3](https://github.com/ahmadtv/flakeos-imac18-3).

### FaceTime HD kamera

Du dalykai, kuriuos reikia žinoti apie integruotą kamerą Intel Mac kompiuteriuose:

**Ji veikia tik po to, kai Mac buvo prisijungęs prie interneto.** Kameros programinė aparatinė įranga atsisiunčiama iš Apple. Atsisiuntimas prasideda paleidimo metu ir kartojamas kas 15 minučių, kol problema yra tinklas; jei Apple failas pasikeitė, jis sustoja ir laukia FlakeOS atnaujinimo. Jei kamera nepasirodo:

| Komanda | Ką ji daro |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Pasako, kodėl atsisiuntimas nepavyko |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Bando atsisiųsti dar kartą |

Jei atsisiuntimas baigėsi, bet kameros vis tiek nėra, paleiskite iš naujo, kad būtų įkelta tvarkyklė.

**Prieš užmigdydami uždarykite kamerą naudojančias programas.** Kameros tvarkyklė pakabina kompiuterį, jei ji įkelta, kai Mac užmigdomas, todėl FlakeOS pirmiausia ją iškelia, o jos negalima iškelti, kol programa laiko kamerą atidarytą. Tokiu atveju užmigdymas atšaukiamas pranešimu, kuriame įvardijama programa: uždarykite ją ir užmigdykite dar kartą. Tai apima automatinį užmigdymą, kai akumuliatorius beveik išsekęs, ir suspend-then-hibernate, kuris atmetamas dar prieš pristabdymą. Įprastą pristabdymą atmeta pati tvarkyklė, kol kamera atidaryta, be pranešimo.

## Perėjimas nuo FlakeOS Mac

FlakeOS Mac, ankstesnė FlakeOS, skirta Apple Silicon Mac kompiuteriams, dabar yra FlakeOS, skirtos Apple Silicon, dalis, ir palaikomas kiekvienas Mac, kuriame ji veikė. Jūsų dabartinis diegimas toliau veikia, o jo sistemos paketai vis dar atnaujinami, tačiau FlakeOS atnaujinimų jis daugiau negaus.

Termino nėra ir nėra atnaujinimo vietoje: sukuriate atsarginę kopiją, pašalinate seną diegimą, įdiegiate iš naujo ir atkuriate. 2–5 veiksmai atliekami macOS, todėl prieš paleisdami iš naujo atidarykite šį puslapį telefone.

1. **Sukurkite atsarginę kopiją iš FlakeOS, ne Mac kompiuteryje.** Pašalinus seną diegimą, jis ištrinamas, o macOS negali nuskaityti FlakeOS disko. Nukopijuokite namų aplanką į išorinį diską arba kitą kompiuterį, įskaitant SSH ir GPG raktus, naršyklės profilius ir dar neperduotą darbą. Išsaugokite paketų sąrašą naudodami `pacman -Qqe > ~/packages.txt`. Sukurkite ir macOS atsarginę kopiją, nes tiek šalinant, tiek diegiant keičiamas jos disko dydis.
2. **Paleiskite Mac su macOS.** Išjunkite, laikykite nuspaudę maitinimo mygtuką, kol pasirodys paleidimo parinktys, ir pasirinkite macOS.
3. **Įdiekite FlakeOS Installer**, kaip parodyta [Diegimas](#installing).
4. **Pašalinkite seną diegimą.** Atidarykite FlakeOS Installer ir pasirinkite _Installation > Remove FlakeOS_. Ji parodo, ką ištrins, ir grąžina vietą macOS. Jei ji neatpažįsta jūsų diegimo, ji sustoja nekeisdama disko. Prašykite pagalbos [Discord](https://discord.gg/tXFUdasqhY), užuot trynę skaidinius rankiniu būdu – tai gali ištrinti macOS.
5. **Įdiekite FlakeOS, skirtą Apple Silicon**, naudodami diegimo programą.
6. **Atkurkite failus.** Grąžinkite nustatymus po dalį, o ne kopijuokite visą `~/.config` ant naujų numatytųjų nustatymų, nes seni nustatymai gali juos perrašyti.
