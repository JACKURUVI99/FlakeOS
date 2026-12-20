# Shell-plugins

Bijna alles wat je op het FlakeOS-bureaublad ziet, is een plugin: de bovenbalk en elke widget daarop, de panelen die eruit omlaag klappen, de overlays over het volledige scherm zoals de emoji-kiezer en de klembordbeheerder, het FlakeOS-menu zelf, het vergrendelscherm en de achtergronddiensten die je batterij in de gaten houden en je scherm 's nachts opwarmen. Ze draaien allemaal in één langlevend programma met de naam `flakeos-shell`, gebouwd op Quickshell.

Dat is voor jou belangrijk, omdat je daardoor stukken van het bureaublad kunt uitschakelen, ze kunt vervangen, plugins kunt toevoegen die anderen hebben gemaakt, of je eigen plugins kunt schrijven, zonder één regel van de broncode van FlakeOS aan te raken.

Er zijn twee soorten:

- **Ingebouwde plugins** worden meegeleverd met FlakeOS en staan in `$FLAKEOS_PATH/shell/plugins/`. Hun id's beginnen allemaal met `flakeos.`, zoals `flakeos.clock`, `flakeos.network` en `flakeos.notifications`. Dat voorvoegsel is gereserveerd, dus geen enkele plugin van iemand anders kan het claimen.
- **Plugins van derden** zijn alles wat je zelf toevoegt, je eigen experimenten of iets wat je online hebt gevonden. Ze staan in `~/.config/flakeos/plugins/` en krijgen een beperkter beeld van de shell dan de ingebouwde plugins.

## Zien wat je hebt

```
flakeos plugin list
```

Dat toont elke plugin met zijn id, of hij is ingeschakeld, of hij ingebouwd is of van derden is, zijn soorten en zijn weergavenaam. Voeg `--json` toe als je de uitvoer aan iets anders voert.

## Ze in- en uitschakelen

Gebruik _Setup > Plugins_ in het FlakeOS-menu (`Super + Space`), dat Enable, Disable, Add, Clone en Remove heeft, elk met een kiezer die alleen de plugins aanbiedt die voor die actie zinvol zijn. Of vanuit de terminal:

```
flakeos plugin enable flakeos.tailscale
flakeos plugin disable flakeos.weather
```

De balk zelf is een plugin zonder uit-stand. Er is altijd precies één balk, dus je vervangt hem door een andere in te schakelen. Waar widgets op de balk zitten, wordt behandeld in [de bovenbalk](09-the-top-bar.md).

## Een plugin toevoegen die iemand anders heeft gemaakt

Begin op [plugins.flakeos.org](https://plugins.flakeos.org), de marktplaats voor FlakeOS-shell-plugins. Een plugin van derden is gewoon een git-repo met een `manifest.json` in de hoofdmap, dus je voegt er een toe met zijn URL, vanuit _Setup > Plugins > Add Plugin_ of de terminal:

```
flakeos plugin add https://github.com/acme/flakeos-weather.git --enable
```

Voordat hij iets doet, toont hij je de URL en vraagt hij je om te bevestigen. Neem dat serieus: een plugin is code zonder sandbox die in je bureaublad draait, met alles wat je gebruikersaccount kan bereiken. FlakeOS houdt zijn authenticatiediensten buiten het bereik van een plugin van derden, maar dat is de enige muur. Voeg alleen repo's toe die je bereid bent uit te voeren, en lees ze voordat je ze inschakelt.

Een plugin toevoegen kopieert alleen bestanden. Hij downloadt de repo, controleert of het een geldige plugin is, weigert als een andere plugin al dezelfde id claimt, en verplaatst hem naar `~/.config/flakeos/plugins/<id>/`. Hij voert nooit iets uit de plugin uit, voert nooit een installatiehook uit en vraagt nooit om sudo. Zonder `--enable` vraagt hij of je hem nu wilt inschakelen, en je kunt nee zeggen en eerst de code gaan lezen.

Om te zeggen waar een balkwidget moet komen, geef je hem een plaatsing mee: `--section tray`, `--index 2`, of `--before`/`--after` een andere widget. Daarmee schakel je hem direct daar in, zonder te vragen.

### Bijwerken

```
flakeos plugin update acme.weather
flakeos plugin update
```

Zonder id werkt hij elke plugin bij die je vanuit git hebt toegevoegd. Hij toont je de diff voordat hij hem toepast, weigert bij te werken als je lokale wijzigingen hebt waar hij niet voorbij kan fast-forwarden, en draait alles terug als de nieuwe versie de validatie niet doorstaat.

### Verwijderen

```
flakeos plugin remove acme.weather
```

Verwijderen schakelt de plugin eerst uit en verwijdert hem daarna als hij uit git kwam (de repo staat nog steeds online), of ontkoppelt hem als het een symlink is. Een handgemaakte pluginmap zonder git-repo wordt verplaatst naar een back-up met tijdstempel in de pluginmap in plaats van direct te worden verwijderd.

## Een ingebouwde plugin klonen om hem aan te passen

Dit is mijn favoriete deel. Als je wilt veranderen hoe een ingebouwde widget zich gedraagt, bewerk dan niet de bestanden onder `$FLAKEOS_PATH`. Die horen bij het pakket en de volgende update overschrijft ze. Kloon hem in plaats daarvan:

```
flakeos plugin clone flakeos.clock
```

Dat kopieert de hele plugin naar `~/.config/flakeos/plugins/dhh.clock` (jouw gebruikersnaam, niet de mijne), hernoemt hem naar "My Clock", schakelt hem in en schakelt de shell over van de ingebouwde plugin naar jouw kopie, met behoud van de positie en instellingen van een bestaande balkwidget. Voeg `--edit` toe om de nieuwe map direct in je `$EDITOR` te openen, wat het menu-item _Setup > Plugins > Clone Plugin_ voor je doet.

Het voorvoegsel met de gebruikersnaam zorgt ervoor dat de id van je kloon van jou blijft, dus delen ervan botst niet met die van iemand anders. Alles wat naar `flakeos.clock` verwees, wordt naar je kloon geleid, dus verder hoeft er niets te worden bijgewerkt. En als je er een rommeltje van maakt, zet `flakeos plugin remove dhh.clock` de ingebouwde plugin terug.

Een bestand opslaan ergens onder `~/.config/flakeos/plugins/` herlaadt de plugin automatisch, dus je kunt de editor open laten staan en je wijzigingen zien landen.

## Je eigen plugin schrijven

Een plugin is een map met een `manifest.json` en wat QML, de taal waarin Quickshell-interfaces worden geschreven. Het manifest declareert `schemaVersion: 1`, een `id`, `name`, `version`, een of meer `kinds`, en een `entryPoints`-object dat voor elke soort naar het QML-bestand wijst:

| Soort | Wat het is |
|------|------------|
| `bar-widget` | Een component die de actieve balk in een sectie kan plaatsen |
| `panel` | Een blijvend of opgeroepen zwevend venster |
| `overlay` | Een overlay over het volledige scherm |
| `menu` | Een opgeroepen menuoppervlak |
| `service` | Een headless singleton zonder UI |
| `bar` | Een volledige balk die de ingebouwde balk vervangt |

Een plugin kan meerdere soorten tegelijk declareren: de mediaplugin is zowel een `service` als een `bar-widget`. Balkwidgets krijgen een extra `barWidget`-blok met een weergavenaam, een categorie, een optionele `defaultSection` en `allowMultiple`, wat zegt of het zinvol is om er meer dan één op de balk te hebben. De meeste widgets zetten dit op `false`; spacers en indicatoren zetten het op `true`.

Controleer hem voordat je iets publiceert:

```
flakeos plugin validate ./my-plugin
```

Dat voert dezelfde controles uit als de shell bij het laden: de schemaversie, de verplichte velden, een id die niet gereserveerd is, ingangspunten die veilige relatieve paden zijn en daadwerkelijk bestaan, een ingangspunt voor elke soort die je hebt geclaimd, en geen symlinks ergens in de map.

Zie voor pluginontwikkeling de [shell-referentie](https://github.com/omacom/flakeos/blob/quattro/docs/flakeos-shell.md) en de [catalogus van first-party plugins](https://github.com/omacom/flakeos/blob/quattro/shell/plugins/README.md).

### Wat plugins van derden wel en niet kunnen

- Een plugin van derden krijgt een interface die is afgebakend tot zijn eigen service en levenscyclus, zonder directe toegang tot authenticatiediensten. Visuele plugins delen nog steeds de QML-scene van de shell, en alle plugincode draait met alles wat je gebruikersaccount kan bereiken.
- Een kloon van een ingebouwde plugin behoudt alleen de configuratie- en UI-aanroepen die het origineel nodig had.
- Een vervangende balk kan geïnstalleerde widgets tonen, maar een widget van derden die afhankelijk is van zijn eigen achtergronddienst kan daar beperkte functionaliteit hebben, omdat de balk de live service van een andere plugin niet mag opvragen. Schakel terug naar de ingebouwde `flakeos.bar` als zo'n widget zijn bijbehorende service nodig heeft.

### Hoe de ingeschakelde status wordt opgeslagen

De ingeschakelde status staat in `~/.config/flakeos/shell.json`. Een plugin van derden is precies dan ingeschakeld wanneer zijn id ergens in dat bestand voorkomt: als een item in de balkindeling, als een item in `plugins[]`, of als `bar.id`. Bij ingebouwde plugins die geen balkwidgets zijn, is het andersom: ze staan standaard aan en worden alleen uitgeschakeld door te worden vermeld in `disabledPlugins[]`.

## De jouwe met de wereld delen

Zodra je iets hebt gemaakt dat je bevalt, zet je het in een openbare git-repo. Dat is het hele distributiemechanisme: iedereen kan dan `flakeos plugin add` uitvoeren tegen jouw URL en het binnen enkele seconden draaiend hebben.

Om mensen te helpen het daadwerkelijk te vinden, vermeld je het op [plugins.flakeos.org](https://plugins.flakeos.org). Het is ook de eerste plek om te kijken wanneer je je afvraagt of iemand de widget die je op het punt staat te schrijven al heeft gebouwd. Blader erdoor voordat je begint!
