# Määritystiedostot (Dotfiles)

Melkein kaikki FlakeOSssa asetetaan pelkissä tekstitiedostoissa, ja oman kokoonpanosi muuttaminen tarkoittaa jonkin niistä muokkaamista. Linuxissa niitä kutsutaan dotfile-tiedostoiksi, koska ne sijaitsevat piilotetuissa kansioissa, joiden nimet alkavat pisteellä. Sinun pitää tuntea kaksi paikkaa:

- `~/.config` sisältää omat tiedostosi sinun muutoksiasi varten. Päivitykset jättävät ne rauhaan, paitsi siinä harvinaisessa tapauksessa, että päivityksen täytyy palauttaa jokin määritys alkuperäiseksi, ja silloin oma versiosi säilytetään sen vieressä `.bak.<timestamp>`-tiedostona.
- `/usr/share/flakeos` sisältää FlakeOSn omat oletukset. Älä muokkaa näitä: ne kuuluvat FlakeOS-pakettiin, joten muutoksesi yksinkertaisesti korvataan seuraavassa päivityksessä. Jos haluat muuttaa oletusta, ohita sen arvo sen sijaan kohteessa `~/.config`.

Helpoin tie sisään on FlakeOS-valikko (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ ja _Setup > Config > [file]_ avaavat tärkeimmät määritykset editorissasi (Plain uusissa asennuksissa, Neovim koneilla, jotka on asennettu ennen versiota 4.6; vaihda se kohdasta _Setup > Defaults > Editor_). Kun muokkaat tiedostoa tällä tavalla, kaikki uudelleenkäynnistystä tarvitseva käynnistetään puolestasi uudelleen, kun suljet editorin.

### Keskeiset tiedostot

| Tiedosto | Tarkoitus |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Pääasiallinen Hyprland-määritys. Lataa FlakeOSn oletukset sekä alla olevat omat ohitustiedostosi. [Lue lisää Hyprland-määrityksistä](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Omat pikanäppäimesi ja oletusten ohitukset. |
| `~/.config/hypr/monitors.lua` | Näyttöasetukset, joita näyttöpaneeli ei kata, kuten kierto, ylimääräiset tilat tai näytön pitäminen pois päältä. |
| `~/.config/hypr/input.lua` | Hallitsee näppäimistöasetteluaasi, hiirtäsi ja kosketuslevyn asetuksiasi. |
| `~/.config/hypr/looknfeel.lua` | Hallitsee rakoja, reunuksia, animaatioita ja muuta ulkoasua. |
| `~/.config/hypr/autostart.lua` | Hallitsee istunnon mukana käynnistettäviä ylimääräisiä prosesseja. |
| `~/.config/flakeos/shell.json` | Hallitsee FlakeOS-shelliä: palkin sijaintia, asettelua ja pienoisohjelmia sekä näytönsäästäjän, lukituksen ja joutilaana olemisen ajoituksia. |
| `~/.config/foot/foot.ini` | Hallitsee päätettäsi (foot on oletus). |
| `~/.XCompose` | Määrittää nopean emojien käytön sekä nimen ja sähköpostin automaattisen täydennyksen. Muista ajaa `flakeos restart xcompose` muutosten tekemisen jälkeen. |

Jos päädyt tekemään paljon muutoksia oman kokoonpanosi virittämiseksi, on hyvä idea varmuuskopioida kaikki nämä dotfile-tiedostot. [Stow on loistava tapa tehdä se](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Oletusten palauttaminen

Jos sotket määrityksesi, peruutustasoja on kolme, lievästä rajuaan:

| Mitä | Miten | Mitä se tekee |
| --- | --- | --- |
| Yksi määritys | _Update > Config_ FlakeOS-valikossa | Palauttaa valitsemasi määrityksen FlakeOSn oletukseksi |
| Kaikki määritykset | `flakeos reinstall configs` | Palauttaa jokaisen määrityksen oletukseksi |
| Määritykset ja paketit | `flakeos reinstall` | Asentaa kaikki oletusarvoiset FlakeOS-paketit uudelleen, siirtää sinut stable-kanavalle (edge Apple Siliconilla), alentaa liian uusien pakettien versiota ja palauttaa kaikki määritystiedostot |

Kaikki kolme korvaavat omat muutoksesi määrityksiin, jotka ne palauttavat, joten kopioi ensin talteen kaikki, minkä haluat säilyttää.

Jos ongelma tuli päivityksestä eikä omista muokkauksistasi, [palaa sen sijaan tilannekuvaan](48-system-snapshots.md).

### Pikanäppäimen muuttaminen

Voit muuttaa melkein jokaisen oletuksen kohteesta `~/.config`, kuten oletuspikanäppäimet. Muokkaa tiedostoa `~/.config/hypr/bindings.lua`, jos haluat esimerkiksi korvata sovelluksen [Obsidian](https://obsidian.md/) sovelluksella [Joplin](https://joplinapp.org/) (asenna komennolla `flakeos pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` poistaa olemassa olevan sidonnan ennen korvaavan lisäämistä. Se ottaa samat argumentit kuin `o.bind`, mukaan lukien käynnistysapuohjelmat ja sidonta-asetukset. Käytä sidonnan lisäämiseen toimintoa `o.bind` tai poista sidonta korvaamatta sitä toiminnolla `hl.unbind`.

### Omien sovellusten käynnistäminen istunnon mukana

Jos haluat jonkin pyörivän joka kerta kirjautuessasi sisään, kuten synkronointipalvelun, chat-sovelluksen tai oman skriptisi, laita se tiedostoon `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Se käynnistää komennon osana istuntoa, joten se siivotaan kunnolla pois, kun kirjaudut taas ulos.

### Omien shell-vientien, -funktioiden ja -aliasten lisääminen

FlakeOSn mukana tulee joukko ergonomisia aliaksia ja hyödyllisiä funktioita, mutta on hyvin yleistä haluta lisätä omia. Lisää aliaksia, funktioita ja vientejä tiedostoon `~/.bashrc`. Tätä tiedostoa ei korvata päivityksissä. Jos haluat muuttaa jotakin FlakeOSn oletusta, voit myös tehdä sen turvallisesti täällä.

### Ympäristömuuttujien asettaminen työpöydälle

Muuttujat, jotka koko työpöydän pitää nähdä, graafiset sovellukset mukaan lukien, kuuluvat kohteen `~/.config/uwsm/env.d/` alla oleviin tiedostoihin. FlakeOSn istuntoapuri lukee nämä Bash-tiedostot ennen Hyprlandin käynnistämistä. Pidä toimiva pääte auki niitä muokatessasi. Poista ohitus käytöstä siirtämällä se pois hakemistosta `env.d`. Katso [sisäänkirjautumisen palautus](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jos muutos estää sisäänkirjautumisen.

### Omien valikkorivien lisääminen

FlakeOS-valikkoa (`Super + Space`) voi laajentaa omilla riveilläsi muokkaamalla tiedostoa `~/.config/flakeos/extensions/flakeos-menu.jsonc`. Rivit avataan pisteellisellä tunnisteella, ja juuri tunniste sijoittaa ne puuhun, joten `personal` näkyy juurivalikossa ja `personal.notes` näkyy sen sisällä:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"flakeos-launch-editor ~/notes"},
```

Käytä olemassa olevaa tunnistetta uudelleen, niin ohitat kyseisen rivin sen sijaan, että lisäisit uuden. Tiedoston mukana tulevat kaikki käytettävissä olevat kentät kommentteina dokumentoituina.

### Skriptien ajaminen järjestelmätapahtumissa

FlakeOS laukaisee koukkutoimintoja muutamassa hetkessä, ja voit ripustaa omat skriptisi niihin. Ne asuvat kohteessa `~/.config/flakeos/hooks/<event>.d/`, yksi hakemisto tapahtumaa kohden, ja jokainen siellä oleva tiedosto, joka ei pääty merkintään `.sample`, ajetaan bashilla omana käyttäjänäsi, kun tapahtuma sattuu:

| Tapahtuma | Milloin se ajetaan |
| ----- | ------------ |
| `post-boot` | Heti työpöydän käynnistymisen jälkeen |
| `post-update` | Lähellä komennon `flakeos update` loppua, pakettien, migraatioiden ja palveluiden uudelleenkäynnistysten jälkeen, ennen kuin mise-työkalut päivitetään |
| `pre-refresh-pacman` | Kun `flakeos refresh pacman` on synkronoinut pakettimäärityksen uudelleen, ennen kuin se päivittää paketteja; kanavan vaihto ajaa sen saman päivitysvaiheen aikana |
| `theme-set` | Teeman vaihtamisen jälkeen (teeman nimi kohteessa `$1`) |
| `font-set` | Fontin vaihtamisen jälkeen (fontin nimi kohteessa `$1`) |
| `battery-low` | Kun akku käy vähiin (prosenttiosuus kohteessa `$1`) |

Kussakin noista hakemistoista on jo `.sample`-tiedosto, joka näyttää koukun muodon. Pudota `.sample` nimestä pois ottaaksesi sen käyttöön. Asenna muualle kirjoittamasi skripti komennolla `flakeos hook install post-boot ~/my-hook`, joka kopioi sen paikalleen ja tekee siitä suoritettavan.

Kaksi huomiota pakettikoukuista:

- `pre-refresh-pacman` on paikka, johon mukautetut ohjelmistolähteet tai `IgnorePkg`-rivit kuuluvat, koska se ajetaan ennen pakettitapahtumaa.
- Koukku, joka käyttää komentoa `sudo`, ei kysy salasanaasi uudelleen: `post-update` ajetaan, kun komennon `flakeos update` sudo-valtuutus on vielä voimassa, ja `pre-refresh-pacman` ajetaan heti sen jälkeen, kun `flakeos refresh pacman` on itse käyttänyt sudoa.

### FlakeOSn itsensä hakkeroiminen

Kuule, tämä on sinun tietokoneesi. Voit tehdä sillä ihan mitä haluat. Mutta jos sinä unbedingt vaadit FlakeOSn sisäisten tiedostojen muuttamista, älä muokkaa kohdetta `/usr/share/flakeos`. Vaihda sen sijaan dev-kanavalle kohdasta _Update > Channel > Dev_. Se linkittää FlakeOSn lähdekoodin git-kopioon kohteessa `~/flakeos`, jota saat muuttaa sydämesi kyllyydestä. Ei täällä kukaan ole sinua käskemässä!
