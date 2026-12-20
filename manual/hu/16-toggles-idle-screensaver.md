# Kapcsolók, tétlenség és a képernyővédő

Sok minden, amit nap mint nap átállítasz, valójában nem beállítás. Csak egy mód, amit egy órára bekapcsolsz, aztán megint ki: éjszakai fény, amikor későig dolgozol, ne zavarjanak, amikor előadsz, ébren maradás, amikor nézel valamit. Az FlakeOS ezeket kapcsolóknak hívja, és mindegyik ugyanúgy működik: egy gyorsbillentyű, egy menüpont és egy parancs, mind ugyanazt a kapcsolót nyomja meg.

Ez a fejezet azt is leírja, mi történik, amikor elmész a gép mellől: a képernyővédőt, a tétlenségi zárolást és a zárolási képernyőt.

### A kapcsolómenü

A `Super + Ctrl + O` közvetlenül megnyitja az _Indító > Kapcsoló_ menüt, vagy az FlakeOS menüből (`Super + Space`) is eljuthatsz oda. Mellette, a _Megjelenés_ alatt vannak azok a kapcsolók, amelyek az asztal kinézetét szabályozzák.

Terminálból ugyanezek a kapcsolók az `flakeos toggle <thing>` formában érhetők el. Futtasd önmagában az `flakeos toggle` parancsot, és látni fogod az egész csoportot.

| Kapcsoló | Gyorsbillentyű | Parancs |
| ------ | ------ | ------- |
| Éjszakai fény | — | `flakeos toggle nightlight` |
| Értesítések némítása | `Super + Ctrl + Alt + ,` | `flakeos toggle notification silencing` |
| Ébren maradás (nincs tétlenségi zárolás) | `Super + Ctrl + I` | `flakeos toggle idle` |
| Összeomlásrögzítés | — | `flakeos toggle crash-capture` |
| Képernyővédő | — | `flakeos toggle screensaver` |
| [Herdr](https://herdr.dev) témaszinkron | — | `flakeos toggle theme sync` |
| Felső sáv | `Super + Shift + Space` | `flakeos toggle bar` |
| Teljes képernyős asztal (nincs sáv, nincsenek térközök) | `Super + Ctrl + Alt + F` | `flakeos toggle fullscreen desktop` |
| Animációk, elmosás és árnyékok | — | `flakeos toggle animations` |
| Érintőpad | `Touchpad Toggle` billentyű | `flakeos device touchpad` |
| Érintőképernyő | — | `flakeos device touchscreen` |
| Felfüggesztés | — | `flakeos toggle suspend` |
| Hibrid GPU | — | `flakeos device gpu hybrid` |

Az érintőpad, az érintőképernyő és a hibrid GPU kapcsolói nem a Kapcsoló, hanem az _Indító > Hardver_ (`Super + Ctrl + H`) alatt találhatók, mivel csak akkor jelennek meg, ha ténylegesen van ilyen hardvered. Ha kikapcsolsz egy érintőpadot vagy érintőképernyőt, az újraindítás után is kikapcsolva marad.

A _Megjelenés_ alatt van a felső sáv (a _Menüsáv_ alatt) és az animációk, plusz néhány dolog, amely nem `flakeos toggle` parancs, de ugyanúgy viselkedik: az akkumulátor százalékos kijelzése a felső sávban, az alapértelmezett munkaterület-elrendezés, valamint az _Ablakok_ alatt az ablakok közötti térköz (`Super + Shift + Backspace`) és az 1 ablakos négyzetes képarány (`Super + Ctrl + Backspace`).

Amikor az asztalnak nincs GPU-ja, amellyel rajzolhatna, és helyette a CPU-val kell rajzolnia, mint azokon a Maceken, amelyek GPU-ja még nem támogatott, a legtöbb virtuális gépben, vagy amikor egy grafikus illesztőprogram nem töltődik be, az FlakeOS arra a munkamenetre kikapcsolja az animációkat, az elmosást és az árnyékokat, és erről egyszer értesítést küld. A _Megjelenés > Animációk be_ visszahozza őket, és az FlakeOS ezt a későbbi munkamenetekre is megjegyzi.

Ha egy kapcsolót szkriptből akarsz ellenőrizni, használd az `flakeos toggle enabled` parancsot, amely a kilépési kódjával válaszol:

```bash
flakeos toggle enabled screensaver-off && echo "screensaver is off"
```

A legtöbb kapcsoló egy jelzőfájl a `~/.local/state/flakeos/toggles/` alatt. A jelzők a kikapcsolt állapotról kapták a nevüket (`screensaver-off`, `suspend-off`, `bar-off`), tehát a jelenlétük azt jelenti, hogy a funkció le van tiltva.

### Jelzők a felső sávban

Amikor egy mód be van kapcsolva, egy kis jel jelenik meg a felső sáv közepén, az óra mellett. Kattints rá, ha újra ki akarod kapcsolni a módot. Nézd meg a [jelzők](09-the-top-bar.md#indicators) részt, hogy megtudd, melyik mit jelent, és hogyan tarthatod őket mindig láthatóan.

### Éjszakai fény

Az éjszakai fény 4000K-re melegíti a képernyőt, újbóli átkapcsolással pedig visszaáll 6500K-re. A kapcsolómenüből (`Super + Ctrl + O`) vagy az `flakeos toggle nightlight` paranccsal kapcsolhatod át. Egy hyprsunset nevű program hajtja, amelyet a kapcsoló elindít helyetted, ha még nem fut.

Alapértelmezés szerint a képernyő érintetlen marad, amíg nem kérsz meleget. Ha inkább azt szeretnéd, hogy az óra szerint kapcsoljon, nyisd meg a _Beállítás > Konfiguráció > Hyprsunset_ részt, és cseréld le a profilt egy időprofilra:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ezután indítsd el a hyprsunsetet bejelentkezéskor úgy, hogy hozzáadod az `o.launch_on_start("hyprsunset")` sort a `~/.config/hypr/autostart.lua` fájlhoz. A kapcsoló által használt 4000K/6500K pár rögzített, tehát a _Beállítás > Konfiguráció > Hyprsunset_ az a hely is, ahová akkor érdemes menned, ha más hőmérsékletet szeretnél.

### Ne zavarjanak

A `Super + Ctrl + Alt + ,` elnémítja az értesítéseket, és amíg be van kapcsolva, az áthúzott harang jelzője ott ül a felső sávban. Semmi sem vész el: a némított értesítések visszatartódnak, a `Super + Shift + Alt + ,` pedig az utolsó néhányat visszateszi a képernyőre. Nézd meg az [értesítések némítása](12-notices.md#silencing-notifications) részt, hogy megtudd, mi jut át ennek ellenére is.

### Tétlenség

Amikor abbahagyod a gép használatát, a képernyővédő két és fél perc után elindul, a képernyő pedig öt perc után zárolódik. Az időzítések egy legfelső szintű `idle` blokkban vannak a `~/.config/flakeos/shell.json` fájlban:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Mindkét szám másodperc, attól a pillanattól számolva, amikor tétlenné váltál, nem egymástól. Tehát az alapértelmezésekkel a zárolási képernyő öt percnél átveszi a helyet, akár futott a képernyővédő, akár nem. Mentsd el a fájlt, és a shell azonnal átveszi az új időzítéseket.

Ha a zárolási határidő előtt bezárod a képernyővédőt, az aktivitásnak számít, és a függőben lévő zárolás törlődik. Nem zárod ki magad csak azért, mert ránéztél a gépedre.

Ha teljesen le akarod állítani a tétlenségi zárolást, a `Super + Ctrl + I` (vagy az `flakeos toggle idle`) bekapcsolja az ébren maradást, és a kávéscsésze jelzője megjelenik a felső sávban. Ezt érdemes megnyomni egy hosszú előadás vagy egy olyan build előtt, amelyet végig akarsz nézni. Nyomd meg újra, ha vissza akarsz térni a normál működéshez. Az `flakeos toggle idle status` az aktuális állapotot JSON formában írja ki, ha szkriptből van rá szükséged.

Ez a zárolásról és a képernyővédőről szól, nem az energiagazdálkodásról. A felfüggesztésnek és a hibernálásnak saját beállítása van a [rendszer alvása](37-system-sleep.md) részben.

### A képernyővédő

Az FlakeOS képernyővédője ASCII-művészet, amely véletlenszerű szövegeffekteken fut át, monitoronként egy példányban. Bármelyik billentyű, kattintás, görgetés vagy egérmozdulat bezárja.

Igény szerint a _Rendszer > Képernyővédő_ menüből indíthatod el (`Super + Esc` nyitja meg a Rendszer menüt), amely akkor is kikényszeríti, ha kikapcsoltad a tétlenségi képernyővédőt. Alapértelmezés szerint nincs saját gyorsbillentyűje.

Az `flakeos toggle screensaver` kapcsolja ki a tétlenségit, ha inkább egyenesen a munkából mennél át a zárolt állapotba.

Az általa rajzolt logót kedvedre megváltoztathatod a _Megjelenés > Arculat > Képernyővédő_ alatt. Tölts fel egy png-t vagy svg-t, és az FlakeOS ASCII-vé alakítja. Nézd meg az [arculat](42-branding.md) részt.

### A zárolási képernyő

A `Super + Ctrl + L` zárolja a gépet. Ez elindítja az FlakeOS shell zárolási képernyőjét, elsötétíti a kijelzőt, visszaállítja a billentyűzetkiosztást az elsőre, hogy ne rossz ábécével gépeld be a jelszavadat, és ha fut nálad, kifelé menet zárolja a 1Passwordot is.

A zárolási képernyő jelszót kér, és ujjlenyomatot is elfogad, ha már beállítottál egyet. Ezt és a többi hitelesítési módot a [hardveres hitelesítés](38-hardware-authentication.md) rész írja le.
