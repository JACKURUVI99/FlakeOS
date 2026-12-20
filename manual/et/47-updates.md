# Värskendused

Üks menüüpunkt hoiab kõike ajakohasena: _Update > FlakeOS_ FlakeOS menüüs (`Super + Space`) või `flakeos update` terminalis. See värskendab FlakeOSt ennast ja kõiki süsteemi pakette ning teeb kõigepealt [hetktõmmise](48-system-snapshots.md), nii et halva värskenduse tagasivõtmisest ei lahuta sind kunagi rohkem kui üks taaskäivitus.

Kui uus väljalase on saadaval, ilmub sinu kellast paremale ringnoole ikoon. Klõpsa seda ja värskendusprotsess käivitub.

![Värskenduse ikoon kella kõrval ülemisel ribal](images/update-available.webp)

### Mida värskendus teeb

FlakeOS ise on paigaldatud tavaliste pacman pakettidena (pacman on Archi paketihaldur) [FlakeOS Package Repository](https://github.com/omacom-io/flakeos-pkgs) hoidlast. Värskendus:

1. Teeb süsteemist hetktõmmise selle praeguses olekus.
2. Paigaldab [uusima FlakeOS väljalaske](https://github.com/omacom/flakeos/releases) ja värskendab kõik süsteemi paketid [FlakeOS Arch Mirror](https://github.com/omacom-io/flakeos-mirror) peeglist.
3. Käivitab kõik ootel migreerimised, väikesed skriptid, mis viivad sinu olemasoleva seadistuse uue väljalaskega vastavusse.
4. Värskendab [AUR](https://aur.archlinux.org/) paketid, kui oled neid paigaldanud.

### Ära värskenda otse pacmaniga või yayga

Kui tunned Archi juba, võib sul tekkida kiusatus käivitada ise lihtsalt `pacman -Syu` või `yay -Syu`. Aga siis jääksid ilma hetktõmmisest, migreerimistest ja konfiguratsioonivärskendustest, mida FlakeOS koos uute pakettidega käivitab. Seetõttu peatab FlakeOS otsese süsteemiuuenduse ja suunab sind hoopis käsu `flakeos update` juurde. (Kui tead tõesti, mida teed, ütleb kaitse sulle, kuidas sellest ühe tehingu puhul mööda minna.)

### Halbade värskenduste tagasivõtmine

Kui sul tekib pärast värskendust probleem, võta süsteem tagasi vahetult enne seda tehtud hetktõmmisele. Vali FlakeOS menüüst _System > Snapshots_ või hoia masina käivitumisel all klahvi `Space` ja vali värskenduse-eelne hetktõmmis. Vanematel Limine'iga käivituvatel paigaldustel vajuta Limine käivitumisel suvalist klahvi ja vali hetktõmmis sealt. Täieliku protseduuri leiad [süsteemi hetktõmmistest](48-system-snapshots.md), sealhulgas selle, mida teha, kui masin üldse ei käivitu.

Kui katki on sinu konfiguratsioonifailid, mitte värskendus ise, vaata [vaikeseadetele lähtestamist](44-dotfiles.md#resetting-to-the-defaults).

### Püsivara värskendused

Sinu paketid pole ainus asi, mis aegub. Paljud sülearvutid ja välisseadmed saavad BIOS-i, SSD ja doki püsivara Linux Vendor Firmware Service kaudu ning FlakeOS menüü _Update > Firmware_ toob ja paigaldab kõik, mis sinu riistvarale ootel on. Esimesel käivitamisel paigaldab see `fwupd`. Suurt osa püsivarast saab kirjutada ainult taaskäivituse ajal, nii et ära imesta, kui seda sinult palutakse.

Kui pead BIOS-is endas mõnd seadet muutma, hoia süsteemimenüüs (`Super + Escape`) all klahvi `Alt` ja _Reboot_ muutub valikuks _Reboot to BIOS_, mis taaskäivitab masina otse püsivara seadistusse, ilma et peaksid alglaadimisel õiget klahvi püüdma. Terminalist on see `flakeos system firmware`.

### Neli kanalit

Kanal määrab, kui värsked sinu värskendused on. Enamik inimesi peaks jääma stable kanalile.

| Kanal | Mida saad | Kellele see on mõeldud |
| --- | --- | --- |
| stable | [Ametlikud väljalasked](https://github.com/omacom/flakeos/releases/) ja [stabiilne FlakeOS Arch mirror](https://github.com/omacom-io/flakeos-mirror), mis jääb uusimatest Archi pakettidest ühe kuu maha, et uued ühildumatused tabataks enne, kui need sulle probleeme põhjustavad | Kõigile. Uued paigaldused alustavad siit (Apple Siliconil edge, kus saad stable valida menüüst _Update > Channel_). |
| RC | Järgmise suure väljalaske väljalaskekandidaat lõplikuks valideerimiseks | Kõigile, kes tahavad lõplikul viimistlemisel aidata. Tule veeda aega Discordis kanalis #flakeos-release-candidates. |
| edge | Uusimad FlakeOS arendusehitised ja uusimad Archi paketid kohe, kui need saadaval on | Inimestele, kellel on Linuxiga kogemusi, kes teavad, kuidas probleemidega süsteemi taastada, ja kes tahavad aidata probleeme varakult märgata. |
| dev | FlakeOS otse ühendatud lähtekoodi git checkout'iga kaustas `~/flakeos`, kombineerituna edge pakettidega | Kogenud Linuxi kasutajatele, kes töötavad otse FlakeOSga ja on valmis taluma katkiminemist. |

Kanalite vahel saad vahetada FlakeOS menüüst _Update > Channel_ või terminalis käsuga `flakeos channel set <stable|rc|edge|dev>`, käsuga `flakeos channel current` näed, kus sa parasjagu oled.

### Kernelite vahetamine

Kernel on Linuxi tuum, osa, mis suhtleb sinu riistvaraga. FlakeOS käivitub oma `linux-flakeos` kerneliga, kuid sa saad hoida teisi selle kõrvale paigaldatuna, näiteks Archi tavalise `linux` kerneli või katsetatava eksperimentaalse ehitise.

Kui neid on rohkem kui üks, loetleb FlakeOS menüü _Update > Kernel_ need linnukesega selle kõrval, mis käivitub vaikimisi. Vali teine, sisesta üks kord oma parool ja see käivitub pärast järgmist taaskäivitust. Teised kernelid jäävad alglaadimismenüüsse, nii et saad ikka käsitsi ühe valida, kui uus vaikevalik sulle probleeme teeb.

Terminalis:

- `flakeos kernel` näitab praegust vaikevalikut.
- `flakeos kernel list` näitab, mis on paigaldatud.
- `flakeos kernel set <kernel>` vahetab seda.
