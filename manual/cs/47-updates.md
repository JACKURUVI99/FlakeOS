# Aktualizace

Jedna položka v menu udrží vše aktuální: _Aktualizace > FlakeOS_ v menu FlakeOS (`Super + Space`), nebo `flakeos update` v terminálu. Aktualizuje samotné FlakeOS i každý balíček v systému a nejdřív pořídí [snímek](48-system-snapshots.md), takže špatnou aktualizaci vždycky zrušíte pouhým restartem.

Když je venku nové vydání, objeví se napravo od hodin ikona kruhové šipky. Klikněte na ni a proces aktualizace se spustí.

![Ikona aktualizace vedle hodin v horní liště](images/update-available.webp)

### Co aktualizace dělá

Samotné FlakeOS se instaluje jako běžné balíčky pacman (pacman je správce balíčků Archu) z [FlakeOS Package Repository](https://github.com/omacom-io/flakeos-pkgs). Aktualizace:

1. Pořídí snímek systému v jeho aktuálním stavu.
2. Nainstaluje [nejnovější vydání FlakeOS](https://github.com/omacom/flakeos/releases) a aktualizuje všechny systémové balíčky z [FlakeOS Arch Mirror](https://github.com/omacom-io/flakeos-mirror).
3. Spustí všechny čekající migrace, malé skripty, které uvedou vaše stávající nastavení do souladu s novým vydáním.
4. Aktualizuje balíčky z [AUR](https://aur.archlinux.org/), pokud jste si nějaké nainstalovali.

### Neaktualizujte přímo přes pacman nebo yay

Pokud už Arch znáte, možná vás láká prostě spustit `pacman -Syu` nebo `yay -Syu` sami. Jenže byste přišli o snímek, migrace a aktualizace konfigurace, které FlakeOS spouští spolu s novými balíčky. Proto FlakeOS přímou aktualizaci systému zastaví a místo toho vás odkáže na `flakeos update`. (Pokud opravdu víte, co děláte, ochrana vám řekne, jak ji pro jednu transakci obejít.)

### Vrácení špatných aktualizací

Pokud máte po aktualizaci problém, vraťte systém zpět ke snímku pořízenému těsně před ní. Vyberte _Systém > Snímky_ v menu FlakeOS, nebo podržte `Space`, zatímco se počítač spouští, a vyberte snímek z doby před aktualizací. Na starších instalacích, které se spouštějí přes Limine, stiskněte při startu Limine libovolnou klávesu a snímek vyberte tam. Úplný postup najdete v [systémových snímcích](48-system-snapshots.md), včetně toho, co dělat, když se počítač vůbec nespustí.

Pokud jsou rozbité vaše konfigurační soubory, a ne aktualizace, podívejte se na [resetování do výchozího nastavení](44-dotfiles.md#resetting-to-the-defaults).

### Aktualizace firmwaru

Nezastarávají jen vaše balíčky. Mnoho notebooků a periferií dodává firmware pro BIOS, SSD a dokovací stanice přes Linux Vendor Firmware Service a _Aktualizace > Firmware_ v menu FlakeOS stáhne a nainstaluje vše, co pro váš hardware čeká. Při prvním spuštění nainstaluje `fwupd`. Spoustu firmwaru lze zapsat jen během restartu, takže se nedivte, když o něj budete požádáni.

Když potřebujete změnit nastavení v samotném BIOSu, podržte `Alt` v systémovém menu (`Super + Escape`) a _Restartovat_ se změní na _Restartovat do BIOSu_, což restartuje přímo do nastavení firmwaru, aniž byste museli při spouštění trefit tu správnou klávesu. Z terminálu je to `flakeos system firmware`.

### Čtyři kanály

Kanál rozhoduje o tom, jak čerstvé budou vaše aktualizace. Většina lidí by měla zůstat na stable.

| Kanál | Co dostanete | Pro koho je |
| --- | --- | --- |
| stable | [Oficiální vydání](https://github.com/omacom/flakeos/releases/) plus [stabilní FlakeOS Arch Mirror](https://github.com/omacom-io/flakeos-mirror), který je o měsíc pozadu za nejnovějšími balíčky Archu, takže nové nekompatibility se zachytí dřív, než vám způsobí problémy | Všichni. Nové instalace začínají tady (na Apple Silicon edge, kde si můžete vybrat stable v _Aktualizace > Kanál_). |
| RC | Kandidát na vydání příštího hlavního vydání pro finální ověření | Každý, kdo chce pomoct s finálním doladěním. Přijďte si popovídat do #flakeos-release-candidates na Discordu. |
| edge | Nejnovější vývojová sestavení FlakeOS a nejnovější balíčky Archu, jakmile jsou k dispozici | Zkušení uživatelé Linuxu, kteří umějí obnovit systém, jenž má problémy, a chtějí pomoct zachytit problémy včas. |
| dev | FlakeOS napojené přímo na git checkout zdrojového kódu v `~/flakeos`, zkombinované s balíčky edge | Zkušení uživatelé Linuxu, kteří pracují přímo na FlakeOS a jsou ochotni snášet rozbití. |

Mezi kanály přepínejte pomocí _Aktualizace > Kanál_ z menu FlakeOS, nebo `flakeos channel set <stable|rc|edge|dev>` v terminálu, přičemž `flakeos channel current` vám ukáže, kde právě jste.

### Přepínání kernelů

Kernel je jádro Linuxu, část, která komunikuje s vaším hardwarem. FlakeOS spouští vlastní kernel `linux-flakeos`, ale vedle něj si můžete nechat nainstalované i další, například standardní kernel `linux` z Archu nebo experimentální sestavení, které testujete.

Když jich je víc než jeden, _Aktualizace > Kernel_ v menu FlakeOS je vypíše se zaškrtnutím u toho, který se spouští ve výchozím nastavení. Vyberte jiný, jednou zadejte heslo a po příštím restartu se spustí. Ostatní kernely zůstanou v bootovacím menu, takže si jeden stále můžete vybrat ručně, pokud vám nový výchozí bude dělat problémy.

V terminálu:

- `flakeos kernel` ukáže aktuální výchozí kernel.
- `flakeos kernel list` ukáže, co je nainstalované.
- `flakeos kernel set <kernel>` přepne.
