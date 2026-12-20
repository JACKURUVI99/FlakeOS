# Uppfærslur

Einn valmyndaratriði heldur öllu uppfærðu: _Uppfæra > FlakeOS_ í FlakeOS-valmyndinni (`Super + Space`), eða `flakeos update` í skipanalínunni. Það uppfærir FlakeOS sjálft og hvern einasta pakka á kerfinu, og tekur [skyndimynd](48-system-snapshots.md) fyrst, svo slæm uppfærsla er aldrei lengra en ein endurræsing frá því að vera afturkölluð.

Þegar ný útgáfa er komin út birtist hringörvatákn hægra megin við klukkuna þína. Smelltu á það og uppfærsluferlið hefst.

![Uppfærslutáknið við hlið klukkunnar í efstu stikunni](images/update-available.webp)

### Hvað uppfærsla gerir

FlakeOS sjálft er sett upp sem venjulegir pacman-pakkar (pacman er pakkastjóri Arch) frá [FlakeOS Package Repository](https://github.com/omacom-io/flakeos-pkgs). Uppfærsla:

1. Tekur skyndimynd af kerfinu eins og það er.
2. Setur upp [nýjustu FlakeOS-útgáfuna](https://github.com/omacom/flakeos/releases) og uppfærir alla kerfispakka frá [FlakeOS Arch Mirror](https://github.com/omacom-io/flakeos-mirror).
3. Keyrir allar yfirvofandi færslur, litlu forritin sem færa núverandi uppsetningu þína í takt við nýju útgáfuna.
4. Uppfærir pakka frá [AUR](https://aur.archlinux.org/), ef þú hefur sett einhverja upp.

### Ekki uppfæra með pacman eða yay beint

Ef þú þekkir Arch nú þegar gætirðu freistast til að keyra bara `pacman -Syu` eða `yay -Syu` sjálfur. En þá myndirðu missa af skyndimyndinni, færslunum og stillingaruppfærslunum sem FlakeOS keyrir ásamt nýjum pökkum. Þess vegna stöðvar FlakeOS beina kerfisuppfærslu og beinir þér í staðinn að `flakeos update`. (Ef þú veist virkilega hvað þú ert að gera segir vörðurinn þér hvernig þú ferð framhjá honum fyrir eina færslu.)

### Að afturkalla slæmar uppfærslur

Ef þú lendir í vanda eftir uppfærslu skaltu færa kerfið aftur í skyndimyndina sem tekin var rétt á undan henni. Veldu _Kerfi > Skyndimyndir_ í FlakeOS-valmyndinni, eða haltu inni `Space` á meðan vélin ræsir sig, og veldu skyndimyndina frá því fyrir uppfærsluna. Á eldri uppsetningum sem ræsa með Limine skaltu ýta á einhvern lykil þegar Limine fer í gang og velja skyndimyndina þar. Sjá [skyndimyndir af kerfi](48-system-snapshots.md) fyrir alla aðferðina, þar með talið hvað á að gera þegar vélin ræsir sig alls ekki.

Ef það eru stillingarskrárnar þínar sem eru bilaðar frekar en uppfærslan, sjá [endurstilla í sjálfgefin gildi](44-dotfiles.md#resetting-to-the-defaults).

### Fastbúnaðaruppfærslur

Pakkar þínir eru ekki það eina sem úreldist. Margar fartölvur og jaðartæki senda út BIOS-, SSD- og dokkufastbúnað í gegnum Linux Vendor Firmware Service, og _Uppfæra > Fastbúnaður_ í FlakeOS-valmyndinni sækir og setur upp það sem vélbúnaðurinn þinn á í bið. Það setur upp `fwupd` í fyrsta skipti sem þú keyrir það. Margan fastbúnað er aðeins hægt að skrifa við endurræsingu, svo ekki láta þér bregða þótt þú verðir beðinn um eina slíka.

Þegar þú þarft að breyta stillingu í BIOS-inu sjálfu skaltu halda inni `Alt` í kerfisvalmyndinni (`Super + Escape`) og _Endurræsa_ breytist í _Endurræsa í BIOS_, sem endurræsir beint inn í uppsetningu fastbúnaðarins án þess að þurfa að ná rétta lyklinum við ræsingu. Frá skipanalínunni er það `flakeos system firmware`.

### Fjórar uppfærslurásir

Uppfærslurás ákveður hversu ferskar uppfærslurnar þínar eru. Flestir ættu að halda sig við stable.

| Rás | Það sem þú færð | Fyrir hverja |
| --- | --- | --- |
| stable | [Opinberu útgáfurnar](https://github.com/omacom/flakeos/releases/), auk [stable FlakeOS Arch mirror](https://github.com/omacom-io/flakeos-mirror), sem er einum mánuði á eftir nýjustu Arch-pökkunum svo nýr ósamrýmanleiki uppgötvist áður en hann veldur þér vandræðum | Alla. Nýjar uppsetningar byrja hér (edge á Apple Silicon, þar sem þú getur valið stable undir _Uppfæra > Rás_). |
| RC | Útgáfutilnefning næstu stórútgáfu, til lokaprófunar | Alla sem vilja hjálpa til við lokafráganginn. Komdu og spjallaðu í #flakeos-release-candidates á Discord. |
| edge | Nýjustu þróunarútgáfur FlakeOS og nýjustu Arch-pakkarnir um leið og þeir verða tiltækir | Fólk með reynslu af Linux sem veit hvernig á að bjarga kerfi sem lendir í vandræðum og vill hjálpa til við að koma auga á vandamál snemma. |
| dev | FlakeOS tengt beint við git-úttekt á frumkóðanum í `~/flakeos`, ásamt edge-pökkunum | Reynda Linux-notendur sem vinna beint í FlakeOS og eru tilbúnir að þola bilanir. |

Skiptu á milli uppfærslurása með _Uppfæra > Rás_ í FlakeOS-valmyndinni, eða `flakeos channel set <stable|rc|edge|dev>` í skipanalínunni, með `flakeos channel current` til að sjá hvar þú ert.

### Að skipta um kjarna

Kjarninn er kjarni Linux, hlutinn sem talar við vélbúnaðinn þinn. FlakeOS ræsir sinn eigin `linux-flakeos` kjarna, en þú getur haft aðra uppsetta við hlið hans, eins og venjulega Arch `linux` kjarnann eða tilraunaútgáfu sem þú ert að prófa.

Þegar þeir eru fleiri en einn listar _Uppfæra > Kjarni_ í FlakeOS-valmyndinni þá upp með hak við þann sem ræsir sjálfgefið. Veldu annan, sláðu inn lykilorðið þitt einu sinni, og hann ræsir eftir næstu endurræsingu. Hinir kjarnarnir verða áfram í rævivalmyndinni, svo þú getur samt valið einn handvirkt ef nýja sjálfgefna valið veldur þér vandræðum.

Í skipanalínunni:

- `flakeos kernel` sýnir núverandi sjálfgefna kjarnann.
- `flakeos kernel list` sýnir það sem er uppsett.
- `flakeos kernel set <kernel>` skiptir.
