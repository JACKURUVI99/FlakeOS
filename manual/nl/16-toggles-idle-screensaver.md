# Schakelaars, inactiviteit & de schermbeveiliging

Veel van wat je dagelijks verandert, is eigenlijk geen instelling. Het is een modus die je een uur aanzet en daarna weer uitzet: nachtlicht als je laat doorwerkt, niet storen als je presenteert, wakker blijven als je iets kijkt. FlakeOS noemt die dingen schakelaars, en ze werken allemaal op dezelfde manier: een sneltoets, een menu-item en een opdracht, die allemaal dezelfde schakelaar omzetten.

Dit hoofdstuk behandelt ook wat er gebeurt als je wegloopt: de schermbeveiliging, de vergrendeling bij inactiviteit en het vergrendelscherm.

### Het schakelaarmenu

`Super + Ctrl + O` opent _Trigger > Schakelaar_ rechtstreeks, of je loopt ernaartoe vanuit het FlakeOS-menu (`Super + Space`). Schakelaars voor hoe het bureaublad eruitziet, staan ernaast, onder _Uiterlijk_.

Vanuit de terminal zijn dezelfde schakelaars `flakeos toggle <thing>`. Voer `flakeos toggle` op zichzelf uit om de hele groep te zien.

| Schakelaar | Sneltoets | Opdracht |
| ------ | ------ | ------- |
| Nachtlicht | — | `flakeos toggle nightlight` |
| Meldingen stilzetten | `Super + Ctrl + Alt + ,` | `flakeos toggle notification silencing` |
| Wakker blijven (geen vergrendeling bij inactiviteit) | `Super + Ctrl + I` | `flakeos toggle idle` |
| Crashvastlegging | — | `flakeos toggle crash-capture` |
| Schermbeveiliging | — | `flakeos toggle screensaver` |
| [Herdr](https://herdr.dev) themasynchronisatie | — | `flakeos toggle theme sync` |
| Bovenbalk | `Super + Shift + Space` | `flakeos toggle bar` |
| Bureaublad op volledig scherm (geen balk, geen tussenruimtes) | `Super + Ctrl + Alt + F` | `flakeos toggle fullscreen desktop` |
| Animaties, vervaging en schaduwen | — | `flakeos toggle animations` |
| Touchpad | `Touchpad Toggle`-toets | `flakeos device touchpad` |
| Touchscreen | — | `flakeos device touchscreen` |
| Slaapstand | — | `flakeos toggle suspend` |
| Hybride GPU | — | `flakeos device gpu hybrid` |

De schakelaars voor touchpad, touchscreen en hybride GPU staan onder _Trigger > Hardware_ (`Super + Ctrl + H`) in plaats van onder Schakelaar, omdat ze alleen verschijnen als je die hardware ook echt hebt. Een touchpad of touchscreen dat je uitzet, blijft uit na een herstart.

_Uiterlijk_ bevat de bovenbalk (onder _Menubalk_) en animaties, plus een paar dingen die geen `flakeos toggle`-opdrachten zijn maar zich hetzelfde gedragen: het batterijpercentage in de bovenbalk, de standaardindeling van werkruimtes en, onder _Vensters_, de tussenruimte tussen vensters (`Super + Shift + Backspace`) en de vierkante beeldverhouding met 1 venster (`Super + Ctrl + Backspace`).

Als het bureaublad geen GPU heeft om mee te tekenen en in plaats daarvan op de CPU moet tekenen, zoals op Macs waarvan de GPU nog niet wordt ondersteund, in de meeste virtuele machines, of als een grafisch stuurprogramma niet laadt, schakelt FlakeOS animaties, vervaging en schaduwen voor die sessie uit en meldt je dat één keer met een melding. _Uiterlijk > Animaties aan_ brengt ze terug, en FlakeOS onthoudt dat ook voor latere sessies.

Om een schakelaar vanuit een script te controleren, gebruik je `flakeos toggle enabled`, dat antwoordt met zijn afsluitcode:

```bash
flakeos toggle enabled screensaver-off && echo "screensaver is off"
```

De meeste schakelaars zijn een vlagbestand onder `~/.local/state/flakeos/toggles/`. De vlaggen zijn genoemd naar de uit-stand (`screensaver-off`, `suspend-off`, `bar-off`), dus hun aanwezigheid betekent dat de functie is uitgeschakeld.

### Indicatoren in de bovenbalk

Als een modus aanstaat, krijg je een klein teken in het midden van de bovenbalk naast de klok. Klik erop om de modus weer uit te zetten. Zie [indicatoren](09-the-top-bar.md#indicators) voor wat elk teken betekent en hoe je ze altijd zichtbaar houdt.

### Nachtlicht

Nachtlicht verwarmt het scherm naar 4000K, en als je het opnieuw schakelt, gaat het terug naar 6500K. Zet het om vanuit het schakelaarmenu (`Super + Ctrl + O`) of met `flakeos toggle nightlight`. Het wordt aangestuurd door een programma genaamd hyprsunset, dat de schakelaar voor je start als het nog niet draait.

Standaard blijft het scherm onaangeroerd totdat je om warmte vraagt. Als je liever hebt dat het op de klok schakelt, open je _Instellingen > Configuratie > Hyprsunset_ en vervang je het profiel door een tijdprofiel:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Start vervolgens hyprsunset bij het inloggen door `o.launch_on_start("hyprsunset")` toe te voegen aan `~/.config/hypr/autostart.lua`. Het paar 4000K/6500K dat de schakelaar gebruikt, ligt vast, dus _Instellingen > Configuratie > Hyprsunset_ is ook waar je moet zijn als je een andere temperatuur wilt.

### Niet storen

`Super + Ctrl + Alt + ,` zet meldingen stil, en de indicator met de doorgestreepte bel staat in de bovenbalk zolang het aanstaat. Er gaat niets verloren: stilgezette meldingen worden tegengehouden, en `Super + Shift + Alt + ,` zet de laatste paar weer op het scherm. Zie [meldingen stilzetten](12-notices.md#silencing-notifications) voor wat er nog wel doorkomt.

### Inactiviteit

Als je de machine niet meer gebruikt, start de schermbeveiliging na tweeënhalve minuut en vergrendelt het scherm na vijf minuten. De timings zijn een `idle`-blok op het hoogste niveau in `~/.config/flakeos/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Beide getallen zijn seconden, geteld vanaf het moment dat je inactief werd, niet vanaf elkaar. Dus met de standaardwaarden neemt het vergrendelscherm het na vijf minuten over, of de schermbeveiliging nu heeft gedraaid of niet. Sla het bestand op en de shell neemt de nieuwe timings meteen over.

Als je de schermbeveiliging wegklikt voordat de vergrendelingsdeadline is bereikt, telt dat als activiteit en wordt de geplande vergrendeling geannuleerd. Je wordt niet buitengesloten omdat je even naar je machine kijkt.

Om vergrendeling bij inactiviteit helemaal te stoppen, zet `Super + Ctrl + I` (of `flakeos toggle idle`) wakker blijven aan, en verschijnt de indicator met het koffiekopje in de bovenbalk. Dat is degene die je moet indrukken voor een lange presentatie of een build die je wilt volgen. Druk er opnieuw op om terug te gaan naar normaal. `flakeos toggle idle status` drukt de huidige status af als JSON als je die vanuit een script nodig hebt.

Dit gaat over vergrendeling en de schermbeveiliging, niet over stroom. Slaapstand en sluimerstand hebben hun eigen instellingen in [systeemslaapstand](37-system-sleep.md).

### De schermbeveiliging

De schermbeveiliging van FlakeOS is ASCII-kunst die door willekeurige teksteffecten loopt, één instantie per monitor. Elke toets, klik, scroll of muisbeweging sluit hem.

Je kunt hem op verzoek starten vanuit _Systeem > Schermbeveiliging_ (`Super + Esc` opent het Systeem-menu), wat hem geforceerd toont, zelfs als je de schermbeveiliging bij inactiviteit hebt uitgezet. Hij heeft standaard geen eigen sneltoets.

`flakeos toggle screensaver` is wat de variant bij inactiviteit uitzet, als je liever rechtstreeks van werken naar vergrendeld gaat.

Het logo dat hij tekent, kun je zelf veranderen, onder _Uiterlijk > Branding > Schermbeveiliging_. Upload een png of svg en FlakeOS zet het om naar ASCII. Zie [huisstijl](42-branding.md).

### Het vergrendelscherm

`Super + Ctrl + L` vergrendelt de machine. Dat voert het vergrendelscherm uit vanuit de FlakeOS-shell, maakt het scherm zwart, zet je toetsenbordindeling terug naar de eerste, zodat je je wachtwoord niet in het verkeerde alfabet typt, en vergrendelt onderweg ook 1Password, als dat draait.

Het vergrendelscherm accepteert een wachtwoord, en het accepteert ook een vingerafdruk zodra je er een hebt ingesteld. Dat, en de andere manieren om te authenticeren, worden behandeld in [hardware-authenticatie](38-hardware-authentication.md).
