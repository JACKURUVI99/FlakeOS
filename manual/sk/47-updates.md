# Aktualizácie

Jedna položka v menu udržiava všetko aktuálne: _Update > FlakeOS_ v menu FlakeOS (`Super + Space`) alebo `flakeos update` v termináli. Aktualizuje samotný FlakeOS aj každý balík v systéme a najprv vytvorí [snímku](48-system-snapshots.md), takže zlá aktualizácia nikdy nie je ďalej než jeden reštart od vrátenia späť.

Keď je vonku nové vydanie, napravo od vašich hodín sa objaví ikona kruhovej šípky. Kliknite na ňu a proces aktualizácie sa spustí.

![Ikona aktualizácie vedľa hodín v hornom paneli](images/update-available.webp)

### Čo robí aktualizácia

Samotný FlakeOS je nainštalovaný ako bežné balíky pacman (pacman je správca balíkov Archu) z [repozitára balíkov FlakeOS](https://github.com/omacom-io/flakeos-pkgs). Aktualizácia:

1. Vytvorí snímku systému v jeho aktuálnom stave.
2. Nainštaluje [najnovšie vydanie FlakeOS](https://github.com/omacom/flakeos/releases) a aktualizuje všetky systémové balíky z [FlakeOS Arch Mirror](https://github.com/omacom-io/flakeos-mirror).
3. Spustí všetky čakajúce migrácie, malé skripty, ktoré privedú vaše existujúce nastavenie do súladu s novým vydaním.
4. Aktualizuje balíky z [AUR](https://aur.archlinux.org/), ak ste si nejaké nainštalovali.

### Neaktualizujte priamo cez pacman alebo yay

Ak už Arch poznáte, možno vás láka jednoducho spustiť `pacman -Syu` alebo `yay -Syu` sami. Lenže potom by ste prišli o snímku, migrácie a aktualizácie konfigurácie, ktoré FlakeOS spúšťa spolu s novými balíkmi. Preto FlakeOS priamu aktualizáciu systému zastaví a namiesto toho vás nasmeruje na `flakeos update`. (Ak naozaj viete, čo robíte, ochrana vám povie, ako ju pre jednu transakciu obísť.)

### Vrátenie zlých aktualizácií späť

Ak máte po aktualizácii problém, vráťte systém späť na snímku vytvorenú tesne pred ňou. Vyberte _System > Snapshots_ v menu FlakeOS alebo podržte `Space` počas štartu počítača a vyberte snímku spred aktualizácie. Na starších inštaláciách, ktoré štartujú s Limine, stlačte počas spúšťania Limine ľubovoľnú klávesu a vyberte snímku tam. Úplný postup vrátane toho, čo robiť, keď sa počítač vôbec nespustí, nájdete v [systémových snímkach](48-system-snapshots.md).

Ak sú pokazené vaše konfiguračné súbory, a nie aktualizácia, pozrite si [obnovenie predvolených nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Aktualizácie firmvéru

Vaše balíky nie sú to jediné, čo zastaráva. Mnohé notebooky a periférie dodávajú firmvér pre BIOS, SSD a doky cez Linux Vendor Firmware Service a _Update > Firmware_ v menu FlakeOS stiahne a nainštaluje všetko, čo má váš hardvér pripravené. Pri prvom spustení nainštaluje `fwupd`. Veľa firmvéru sa dá zapísať len počas reštartu, takže sa nečudujte, ak vás oň požiada.

Keď potrebujete zmeniť nastavenie v samotnom BIOSe, podržte `Alt` v systémovom menu (`Super + Escape`) a _Reboot_ sa zmení na _Reboot to BIOS_, čo reštartuje priamo do nastavenia firmvéru bez toho, aby ste museli pri štarte trafiť správnu klávesu. Z terminálu je to `flakeos system firmware`.

### Štyri kanály

Kanál rozhoduje o tom, aké čerstvé sú vaše aktualizácie. Väčšina ľudí by mala zostať na stable.

| Kanál | Čo dostanete | Pre koho je určený |
| --- | --- | --- |
| stable | [Oficiálne vydania](https://github.com/omacom/flakeos/releases/) plus [stabilný FlakeOS Arch Mirror](https://github.com/omacom-io/flakeos-mirror), ktorý beží jeden mesiac za najnovšími balíkmi Archu, takže nové nekompatibility sa zachytia skôr, než vám spôsobia problémy | Pre každého. Nové inštalácie začínajú tu (na Apple Silicon edge, kde si môžete vybrať stable pod _Update > Channel_). |
| RC | Kandidát na vydanie ďalšej veľkej verzie na finálne overenie | Pre každého, kto chce pomôcť s finálnym ladením. Príďte pokecať do #flakeos-release-candidates na Discorde. |
| edge | Najnovšie vývojové zostavenia FlakeOS a najnovšie balíky Archu, hneď ako sú k dispozícii | Pre ľudí skúsených s Linuxom, ktorí vedia obnoviť systém s problémami a chcú pomôcť včas odhaliť problémy. |
| dev | FlakeOS prepojený priamo s git checkoutom zdrojového kódu v `~/flakeos` v kombinácii s balíkmi edge | Pre skúsených používateľov Linuxu, ktorí pracujú priamo na FlakeOS a sú ochotní tolerovať rozbitie. |

Medzi kanálmi prepínajte pomocou _Update > Channel_ z menu FlakeOS alebo `flakeos channel set <stable|rc|edge|dev>` v termináli, pričom `flakeos channel current` vám ukáže, kde ste.

### Prepínanie jadier

Jadro je srdcom Linuxu, časťou, ktorá komunikuje s vaším hardvérom. FlakeOS štartuje vlastné jadro `linux-flakeos`, ale môžete mať vedľa neho nainštalované aj iné, napríklad štandardné jadro Archu `linux` alebo experimentálne zostavenie, ktoré testujete.

Keď ich je viac než jedno, _Update > Kernel_ v menu FlakeOS ich vypíše s fajkou vedľa toho, ktoré sa štartuje predvolene. Vyberte iné, raz zadajte heslo a po ďalšom reštarte sa naštartuje ono. Ostatné jadrá zostanú v boot menu, takže si nejaké stále môžete vybrať ručne, ak vám nové predvolené spôsobí problémy.

V termináli:

- `flakeos kernel` zobrazí aktuálne predvolené jadro.
- `flakeos kernel list` zobrazí, čo je nainštalované.
- `flakeos kernel set <kernel>` prepne jadro.
