# Atjauninājumi

Viens izvēlnes ieraksts uztur visu aktuālu: _Update > FlakeOS_ FlakeOS izvēlnē (`Super + Space`) vai `flakeos update` terminālī. Tas atjaunina pašu FlakeOS un katru sistēmas pakotni un pirms tam izveido [momentuzņēmumu](48-system-snapshots.md), tāpēc slikts atjauninājums nekad nav tālāk par vienu restartēšanu no atcelšanas.

Kad ir iznācis jauns laidiens, pa labi no tava pulksteņa parādās apļveida bultiņas ikona. Noklikšķini uz tās, un atjaunināšanas process sāksies.

![Atjauninājuma ikona blakus pulkstenim augšējā joslā](images/update-available.webp)

### Ko dara atjauninājums

Pats FlakeOS ir instalēts kā parastas pacman pakotnes (pacman ir Arch pakotņu pārvaldnieks) no [FlakeOS pakotņu repozitorija](https://github.com/omacom-io/flakeos-pkgs). Atjauninājums:

1. Izveido sistēmas momentuzņēmumu tādu, kāda tā ir.
2. Instalē [jaunāko FlakeOS laidienu](https://github.com/omacom/flakeos/releases) un atjaunina visas sistēmas pakotnes no [FlakeOS Arch spoguļa](https://github.com/omacom-io/flakeos-mirror).
3. Palaiž visas gaidošās migrācijas — mazos skriptus, kas savelk tavu esošo iestatījumu atbilstoši jaunajam laidienam.
4. Atjaunina pakotnes no [AUR](https://aur.archlinux.org/), ja esi kādas instalējis.

### Neatjaunini tieši ar pacman vai yay

Ja tu jau pārzini Arch, tev varētu rasties kārdinājums vienkārši pašam palaist `pacman -Syu` vai `yay -Syu`. Bet tad tu palaidīsi garām momentuzņēmumu, migrācijas un konfigurācijas atjauninājumus, ko FlakeOS palaiž kopā ar jaunajām pakotnēm. Tāpēc FlakeOS aptur tiešu sistēmas jaunināšanu un tā vietā norāda tev uz `flakeos update`. (Ja tu tiešām zini, ko dari, aizsargs tev pateiks, kā to apiet vienai transakcijai.)

### Sliktu atjauninājumu atcelšana

Ja pēc atjauninājuma tev rodas problēma, atgriez sistēmu pie momentuzņēmuma, kas izveidots tieši pirms tā. Izvēlies _System > Snapshots_ FlakeOS izvēlnē vai turi nospiestu `Space`, kamēr dators startējas, un izvēlies momentuzņēmumu no laika pirms atjauninājuma. Vecākās instalācijās, kas startējas ar Limine, nospied jebkuru taustiņu, kad Limine startējas, un izvēlies momentuzņēmumu tur. Skati [sistēmas momentuzņēmumus](48-system-snapshots.md), lai uzzinātu pilnu procedūru, tostarp ko darīt, kad dators vispār nestartējas.

Ja bojāti ir tavi konfigurācijas faili, nevis atjauninājums, skati [atiestatīšanu uz noklusējuma vērtībām](44-dotfiles.md#resetting-to-the-defaults).

### Aparātprogrammatūras atjauninājumi

Tavas pakotnes nav vienīgais, kas noveco. Daudzi klēpjdatori un perifērijas ierīces piegādā BIOS, SSD un dokstaciju aparātprogrammatūru caur Linux Vendor Firmware Service, un _Update > Firmware_ FlakeOS izvēlnē ielādēs un instalēs visu, kas tavai aparatūrai gaida. Tas instalē `fwupd` pirmajā reizē, kad tu to palaiž. Lielu daļu aparātprogrammatūras var ierakstīt tikai restartēšanas laikā, tāpēc nebrīnies, ja tev paprasīs restartēt.

Kad tev pašā BIOS jāmaina kāds iestatījums, turi nospiestu `Alt` sistēmas izvēlnē (`Super + Escape`), un _Reboot_ pārvēršas par _Reboot to BIOS_, kas restartē tieši aparātprogrammatūras iestatījumos, bez vajadzības startēšanas laikā noķert pareizo taustiņu. No termināļa tas ir `flakeos system firmware`.

### Četri kanāli

Kanāls nosaka, cik svaigi ir tavi atjauninājumi. Lielākajai daļai cilvēku vajadzētu palikt pie stable.

| Kanāls | Ko tu saņem | Kam tas paredzēts |
| --- | --- | --- |
| stable | [Oficiālos laidienus](https://github.com/omacom/flakeos/releases/), kā arī [stabilo FlakeOS Arch spoguli](https://github.com/omacom-io/flakeos-mirror), kas atpaliek par vienu mēnesi no jaunākajām Arch pakotnēm, lai jaunās nesaderības tiktu pamanītas, pirms tās tev sagādā problēmas | Ikvienam. Jaunas instalācijas sākas šeit (edge uz Apple Silicon, kur tu vari izvēlēties stable sadaļā _Update > Channel_). |
| RC | Nākamā lielā laidiena kandidātlaidienu galīgajai pārbaudei | Ikvienam, kurš vēlas palīdzēt ar pēdējo pulēšanu. Nāc pabūt #flakeos-release-candidates kanālā Discord. |
| edge | Jaunākos FlakeOS izstrādes būvējumus un jaunākās Arch pakotnes, tiklīdz tās ir pieejamas | Pieredzējušiem Linux lietotājiem, kuri zina, kā atjaunot sistēmu, kurai ir problēmas, un vēlas palīdzēt laikus pamanīt problēmas. |
| dev | FlakeOS, kas tieši saistīts ar avota koda git kopiju mapē `~/flakeos`, apvienojumā ar edge pakotnēm | Pieredzējušiem Linux lietotājiem, kuri darbojas tieši pie FlakeOS un ir gatavi paciest, ka kaut kas salūst. |

Pārslēdzies starp kanāliem, izmantojot _Update > Channel_ FlakeOS izvēlnē vai `flakeos channel set <stable|rc|edge|dev>` terminālī, ar `flakeos channel current`, lai redzētu, kur tu atrodies.

### Kodolu pārslēgšana

Kodols ir Linux sirds, tā daļa, kas runā ar tavu aparatūru. FlakeOS startējas ar savu `linux-flakeos` kodolu, bet tu vari turēt blakus instalētus citus, piemēram, standarta Arch `linux` kodolu vai eksperimentālu būvējumu, ko tu testē.

Kad ir vairāk nekā viens, _Update > Kernel_ FlakeOS izvēlnē tos uzskaita ar atzīmi blakus tam, kurš startējas pēc noklusējuma. Izvēlies citu, vienreiz ievadi savu paroli, un tas startēsies pēc nākamās restartēšanas. Pārējie kodoli paliek sāknēšanas izvēlnē, tāpēc tu joprojām vari izvēlēties kādu manuāli, ja jaunais noklusējums tev sagādā problēmas.

Terminālī:

- `flakeos kernel` parāda pašreizējo noklusējumu.
- `flakeos kernel list` parāda, kas ir instalēts.
- `flakeos kernel set <kernel>` pārslēdz.
