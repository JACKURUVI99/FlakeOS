# Pārslēgi, dīkstāve un ekrānsaudzētājs

Liela daļa no tā, ko ikdienā maini, patiesībā nav iestatījums. Tas ir režīms, ko ieslēdz uz stundu un pēc tam atkal izslēdz: nakts gaisma, kad strādā vēlu, netraucēt, kad prezentē, palikt nomodā, kad kaut ko skaties. FlakeOS tos sauc par pārslēgiem, un tie visi darbojas vienādi: karstais taustiņš, izvēlnes ieraksts un komanda — visi trāpa vienam un tam pašam slēdzim.

Šajā nodaļā apskatīts arī tas, kas notiek, kad tu atkāpies no datora: ekrānsaudzētājs, dīkstāves bloķēšana un bloķēšanas ekrāns.

### Pārslēgu izvēlne

`Super + Ctrl + O` tieši atver _Trigger > Toggle_, vai arī vari tur nokļūt no FlakeOS izvēlnes (`Super + Space`). Slēdži tam, kā izskatās darbvirsma, atrodas tai blakus, sadaļā _Appearance_.

No termināļa tie paši slēdži ir `flakeos toggle <thing>`. Palaid `flakeos toggle` atsevišķi, lai redzētu visu grupu.

| Pārslēgs | Karstais taustiņš | Komanda |
| ------ | ------ | ------- |
| Nakts gaisma | — | `flakeos toggle nightlight` |
| Klusināt paziņojumus | `Super + Ctrl + Alt + ,` | `flakeos toggle notification silencing` |
| Palikt nomodā (bez dīkstāves bloķēšanas) | `Super + Ctrl + I` | `flakeos toggle idle` |
| Avārijas datu tveršana | — | `flakeos toggle crash-capture` |
| Ekrānsaudzētājs | — | `flakeos toggle screensaver` |
| [Herdr](https://herdr.dev) motīva sinhronizācija | — | `flakeos toggle theme sync` |
| Augšējā josla | `Super + Shift + Space` | `flakeos toggle bar` |
| Pilnekrāna darbvirsma (bez joslas, bez atstarpēm) | `Super + Ctrl + Alt + F` | `flakeos toggle fullscreen desktop` |
| Animācijas, izplūdums un ēnas | — | `flakeos toggle animations` |
| Skārienpanelis | `Touchpad Toggle` key | `flakeos device touchpad` |
| Skārienekrāns | — | `flakeos device touchscreen` |
| Apturēšana | — | `flakeos toggle suspend` |
| Hibrīdais GPU | — | `flakeos device gpu hybrid` |

Skārienpaneļa, skārienekrāna un hibrīdā GPU slēdži atrodas sadaļā _Trigger > Hardware_ (`Super + Ctrl + H`), nevis sadaļā Toggle, jo tie parādās tikai tad, kad tev tiešām ir attiecīgā aparatūra. Izslēgts skārienpanelis vai skārienekrāns paliek izslēgts arī pēc restartēšanas.

_Appearance_ sadaļā ir augšējā josla (sadaļā _Menu Bar_) un animācijas, kā arī dažas lietas, kas nav `flakeos toggle` komandas, bet uzvedas tāpat: akumulatora uzlādes līmenis procentos augšējā joslā, noklusējuma darbvietas izkārtojums un sadaļā _Windows_ — logu atstarpes (`Super + Shift + Backspace`) un 1 loga kvadrātiskā malu attiecība (`Super + Ctrl + Backspace`).

Kad darbvirsmai nav GPU, ar ko zīmēt, un tai tā vietā jāzīmē ar CPU, piemēram, Mac datoros, kuru GPU vēl netiek atbalstīts, lielākajā daļā virtuālo mašīnu vai kad neizdodas ielādēt grafikas draiveri, FlakeOS šai sesijai izslēdz animācijas, izplūdumu un ēnas un vienreiz par to paziņo ar paziņojumu. _Appearance > Animations On_ tos ieslēdz atpakaļ, un FlakeOS to atceras arī vēlākām sesijām.

Lai pārbaudītu pārslēgu no skripta, izmanto `flakeos toggle enabled`, kas atbild ar savu izejas kodu:

```bash
flakeos toggle enabled screensaver-off && echo "screensaver is off"
```

Lielākā daļa pārslēgu ir karodziņa fails mapē `~/.local/state/flakeos/toggles/`. Karodziņi ir nosaukti izslēgtā stāvokļa vārdā (`screensaver-off`, `suspend-off`, `bar-off`), tāpēc to klātbūtne nozīmē, ka funkcija ir atspējota.

### Indikatori augšējā joslā

Kad režīms ir ieslēgts, augšējās joslas vidū blakus pulkstenim parādās mazs glifs. Noklikšķini uz tā, lai režīmu atkal izslēgtu. Skaties [indikatorus](09-the-top-bar.md#indicators), ko katrs no tiem nozīmē un kā tos paturēt vienmēr redzamus.

### Nakts gaisma

Nakts gaisma sasilda ekrānu līdz 4000K, un, pārslēdzot to vēlreiz, tā atgriežas pie 6500K. Pārslēdz to no pārslēgu izvēlnes (`Super + Ctrl + O`) vai ar `flakeos toggle nightlight`. To darbina programma hyprsunset, ko pārslēgs palaiž tavā vietā, ja tā vēl nedarbojas.

Pēc noklusējuma ekrāns paliek neskarts, līdz tu palūdz siltumu. Ja labāk vēlies, lai tas pārslēdzas pēc pulksteņa, atver _Setup > Config > Hyprsunset_ un aizstāj profilu ar laika profilu:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Pēc tam palaid hyprsunset pie pieteikšanās, pievienojot `o.launch_on_start("hyprsunset")` failam `~/.config/hypr/autostart.lua`. Pārslēga izmantotais 4000K/6500K pāris ir fiksēts, tāpēc _Setup > Config > Hyprsunset_ ir arī vieta, kurp doties, ja vēlies citu temperatūru.

### Netraucēt

`Super + Ctrl + Alt + ,` klusina paziņojumus, un pārsvītrotā zvana indikators atrodas augšējā joslā, kamēr tas ir ieslēgts. Nekas nepazūd: klusinātie paziņojumi tiek aizturēti, un `Super + Shift + Alt + ,` pēdējos dažus atkal parāda ekrānā. Skaties [paziņojumu klusināšanu](12-notices.md#silencing-notifications), lai uzzinātu, kas joprojām iziet cauri.

### Dīkstāve

Kad tu pārstāj lietot datoru, ekrānsaudzētājs startē pēc divarpus minūtēm, un ekrāns bloķējas pēc piecām. Laiki ir augstākā līmeņa `idle` bloks failā `~/.config/flakeos/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Abi skaitļi ir sekundes, kas skaitītas no brīža, kad tu nonāci dīkstāvē, nevis viens no otra. Tāpēc ar noklusējumiem bloķēšanas ekrāns pārņem pēc piecām minūtēm neatkarīgi no tā, vai ekrānsaudzētājs darbojās. Saglabā failu, un čaula jaunos laikus uztver uzreiz.

Ja tu noraidi ekrānsaudzētāju pirms bloķēšanas termiņa, tas skaitās kā aktivitāte, un gaidošā bloķēšana tiek atcelta. Tevi nebloķēs par to, ka esi uzmetis aci savam datoram.

Lai pilnībā pārtrauktu bloķēšanu dīkstāvē, `Super + Ctrl + I` (vai `flakeos toggle idle`) ieslēdz palikšanu nomodā, un augšējā joslā parādās kafijas tases indikators. Tas ir tas, ko nospiest pirms garas prezentācijas vai būvējuma, kam vēlies sekot līdzi. Nospied to vēlreiz, lai atgrieztos pie normālā režīma. `flakeos toggle idle status` izdrukā pašreizējo stāvokli kā JSON, ja tev tas vajadzīgs no skripta.

Šeit ir runa par bloķēšanu un ekrānsaudzētāju, nevis par barošanu. Apturēšanai un hibernācijai ir sava iestatīšana sadaļā [sistēmas miegs](37-system-sleep.md).

### Ekrānsaudzētājs

FlakeOS ekrānsaudzētājs ir ASCII māksla, kas iet cauri nejaušiem teksta efektiem, viena instance katram monitoram. Jebkurš taustiņš, klikšķis, ritināšana vai peles kustība to aizver.

Tu vari to palaist pēc pieprasījuma no _System > Screensaver_ (`Super + Esc` atver System izvēlni), kas to piespiedu kārtā parāda pat tad, ja esi izslēdzis dīkstāves ekrānsaudzētāju. Pēc noklusējuma tam nav sava karstā taustiņa.

`flakeos toggle screensaver` ir tas, kas izslēdz dīkstāves ekrānsaudzētāju, ja tu labāk vēlies no darba uzreiz pāriet uz bloķētu stāvokli.

Logotips, ko tas zīmē, ir tavs maināmais, sadaļā _Appearance > Branding > Screensaver_. Augšupielādē png vai svg, un FlakeOS to pārvērš par ASCII. Skaties [zīmolvedību](42-branding.md).

### Bloķēšanas ekrāns

`Super + Ctrl + L` bloķē datoru. Tas palaiž bloķēšanas ekrānu no FlakeOS čaulas, aptumšo displeju, atiestata tastatūras izkārtojumu uz pirmo, lai tu nerakstītu paroli nepareizā alfabētā, un, ja tev tas darbojas, izejot bloķē 1Password.

Bloķēšanas ekrāns pieņem paroli, un tas pieņems arī pirksta nospiedumu, kad būsi tādu iestatījis. Tas un citi autentifikācijas veidi ir apskatīti sadaļā [aparatūras autentifikācija](38-hardware-authentication.md).
