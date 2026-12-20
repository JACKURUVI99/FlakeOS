# FlakeOSn asentaminen

Apple Silicon -Macilla asennat sen sen sijaan macOS:stä, ilman ISOa tai USB-tikkua. Katso [FlakeOS Apple Siliconille](05-mac-support.md#flakeos-for-apple-silicon).

Muilla tuetuilla koneilla FlakeOS asentuu USB-tikulta alle minuutissa nopeimmilla moderneilla koneilla ja enintään 5 minuutissa vanhemmallakin tietokoneella. Asennus on aina täysin salattu, ja koko levyn asennus pyyhkii valitun aseman, joten muista ottaa varmuuskopio ennen kuin käytät olemassa olevaa asemaa!

1. [Lataa FlakeOS ISO](https://flakeos.org/) koneellesi (katso [mikä ISO](#which-iso) alta).
2. Pane se USB-tikulle. Käytä Windowsissa [Rufus](https://rufus.ie/), Macissa [balenaEtcher](https://etcher.balena.io/) tai Linuxissa [caligula](https://github.com/ifd3f/caligula).
3. Kytke **Secure Boot** pois päältä UEFI-asetuksistasi (laiteohjelmistonäyttö, jota vanhemmat PC:t kutsuvat BIOSiksi), mutta jätä **TPM 2.0** päälle. FlakeOS tukee Secure Bootia, mutta USB-tikku itse ei vielä voi käynnistyä sen ollessa päällä, joten [asetat sen käyttöön](49-security.md#secure-boot) kun FlakeOS on asennettu.
4. Käynnistä tikulta.
5. Vastaa määrityskysymyksiin ja vahvista ne näin:

![Asentajan yhteenvetotaulukko vastauksistasi, sen alla Kyllä ja "Ei, muuta sitä"](images/install-config.webp)

6. Valitse asema asennustasi varten, istu alas ja katso asennusesityksen etenemistä.

![Asentaja ilmoittaa, että FlakeOS asennettiin 2,51 sekunnissa, ja Reboot Now -painike](images/install-done.webp)

Nyt olet valmis FlakeOSyn!

Etkö ole valmis asentamaan? Paina `Space` asentajan tervetulonäytöllä kokeillaksesi täyttä FlakeOS-työpöytää koskematta levyihisi. Koneesi laitteisto ja ajurit määritetään istuntoa varten, joten voit testata Wi-Fiä, ääntä, teemoja ja sovelluksia oikeasti.

### Mikä ISO

ISOja on kolme, joten valitse koneellesi sopiva:

- **x86** PC:ille, joissa on Intel- tai AMD-prosessori.
- **ARM** NVIDIA DGX Sparkille, ASUSin ja Dellin RTX Spark -kannettaville ja Raspberry Pi 4:lle.
- **Snapdragon** kannettaville, joissa on Qualcomm Snapdragon -prosessori.

Manner-Kiinassa lataa sen sijaan Kiina-version ISOT osoitteesta [flakeos.cn](https://flakeos.cn/).

### Koko levy vai kaksoiskäynnistys

Asentaja tarjoaa kahdenlaisia asennuksia:

- **Koko levyn asennus** valtaa koko aseman ja pyyhkii sen.
- **Vapaan tilan asennus** sijoittaa FlakeOSn aseman varaamattomaan tilaan. Siten kaksoiskäynnistät Windowsin tai toisen käyttöjärjestelmän rinnalla. Sinun on ensin kytkettävä BitLocker pois päältä Windowsissa. Katso [kaksoiskäynnistysasennus](04-dual-boot-install.md).

### Käytä langallista tai 2.4ghz-näppäimistöä!

Koko levyn salaus ei anna sinun syöttää salasanaa Bluetooth-näppäimistöltä käynnistyksessä, aivan kuten et voi käyttää Bluetooth-näppäimistöä PC:n BIOSiin siirtymiseen. Tarvitset näppäimistön, joka käyttää joko 2.4ghz-donglea tai kaapelia (mikä on muutenkin paljon mukavampaa viiveen kannalta!). Itse rakastan [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) -näppäimistöä!

### Asentaminen toiselle omistajalle

Jos valmistelet konetta jollekin toiselle (perheenjäsenelle, uudelle työntekijälle, ostajalle), sinun ei pitäisi vastata henkilökohtaisiin kysymyksiin heidän puolestaan. Paina `Ctrl + C` asentajan aivan ensimmäisellä näytöllä (näppäimistön valinta), niin FlakeOS tarjoaa sen sijaan koneen valmistelemista toiselle omistajalle.

Järjestelmä asentuu heti, mutta kaikki henkilökohtainen määritys (näppäimistöasettelu, käyttäjätunnus, salasana) lykkääntyy, kunnes kone käynnistyy ensimmäisen kerran. Asema on silti salattu, ja salasanasta, jonka uusi omistaja valitsee tuolla ensimmäisellä käynnistyksellä, tulee myös salaussalasana.

Jo käyttämäsi kone voidaan luovuttaa myös ilman uudelleenasennusta. Katso [tietokoneen nollaaminen](49-security.md).

### Valvomattomat asennukset

ISO voi myös asentua täysin itsestään, ilman näppäimistöä ja ilman ohjattua toimintoa, kun sille annetaan määrityksensä toisella asemalla. Siten FlakeOSa käsitellään peruslevykuvana VM:ille ja konelaivueille. Katso [valvomattomat asennukset](06-unattended-installs.md).

### Salaus

Ilman salausta ei voi asentaa. Se on turvallinen ja vastuullinen valinta jokaiselle tietokoneelle, joka voi mahdollisesti kadota tai tulla varastetuksi. Et halua kenenkään, jolla on pääsy laitteistoosi, pääsevän käsiksi tietoihisi!

Koneelle, jonka on käynnistyttävä ilman, että kukaan on paikalla kirjoittamassa levysalasanaa, kuten etäkoneelle tai koneelle, jonka olet luovuttanut agentille, ota sen sijaan käyttöön [Salasanaton kirjautuminen](49-security.md#passwordless-login).

### Kieli

FlakeOS puhuu 50 kieltä, sama valikoima kuin flakeos.org, ja englanti on oletus. Vaihtaaksesi avaa FlakeOS-valikko ja siirry kohtaan _Setup > Region > Language_ tai aja terminaalissa `flakeos language <code>` (`flakeos language list` näyttää koodit). Valikko, työpöytä ja FlakeOSn omat ilmoitukset vaihtavat kielen heti, ja jokainen sen jälkeen avaamasi sovellus seuraa myös. Jo avoinna olleet sovellukset vaihtavat, kun käynnistät ne uudelleen.

![FlakeOS-valikko vaihtamassa englannin, katalaanin, kreikan, puolan ja sinhalan välillä](images/language-menu.webp)

Säilyttääksesi kielen mutta kirjoittaaksesi päivämäärät, ajat, numerot, rahat, yksiköt ja paperikoot kuten toisella alueella tehdään (sanotaan englanti eurooppalaisilla päivämäärillä ja 24 tunnin kellolla), valitse alue kohdasta _Setup > Region > Formats_, jossa jokaisen valinnan kohdalla näkyy esimerkki, tai aja `flakeos region formats <code>` (`flakeos region formats list` näyttää koodit). _Same as language_ palaa takaisin kielen omiin muotoihin. Kielen vaihdon tavoin se ulottuu sovelluksiin, jotka avaat sen jälkeen.

FlakeOSta on kahta versiota. Kiina-versiossa on FlakeOSn Kiina-peilit (palvelimet, joilta päivitykset ladataan) ja sovellukset, jotka toimivat Manner-Kiinassa estettyjen sovellusten sijaan, niiden pikanäppäimineen. Globaali versio on kaikki muu. Asentaja valitsee Kiina-version Manner-Kiinan aikavyöhykkeen perusteella.

Vaihtaaksesi valitse _China_ tai _Global_ kohdasta _Setup > Region > Edition_ tai aja `flakeos region set cn` tai `flakeos region set global`. Se lisää version sovellukset ja pikanäppäimet ja päivittää järjestelmän sen peileiltä heti; kehittäjätyökalut kuten npm, pip ja Go seuraavat seuraavan uudelleenkäynnistyksesi jälkeen.

### Apua, jos jäät jumiin

Jos jäät jumiin, löydät yleensä jonkun halukkaan auttamaan _#flakeos-help_-kanavalta [yhteisön Discordissa](https://flakeos.org/discord).
