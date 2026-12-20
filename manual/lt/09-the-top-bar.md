# Viršutinė juosta

Juosta palei viršutinį ekrano kraštą yra viršutinė juosta. Joje rodomos jūsų darbo erdvės, laikrodis ir garso, tinklo, akumuliatoriaus bei kitų dalykų būsena, o kiekviena joje esanti piktograma atidaro skydelį, kuriame tuos dalykus keičiate. Tai vienintelė darbalaukio dalis, kuri visada lieka ekrane, todėl verta žinoti, ką daro visi tie maži ženklai.

Viršutinė juosta yra FlakeOS apvalkalo dalis – tos pačios vienintelės programos, kuri taip pat piešia meniu, pranešimus, garso ir ryškumo iššokančius langus bei užrakinimo ekraną. Štai kodėl ji puikiai dera su viskuo kitu ir kodėl skydelis atsidaro akimirksniu, užuot paleidus naują programą.

## Kas joje yra pagal numatytuosius nustatymus

Viršutinė juosta turi tris sekcijas:

- **Kairėje:** FlakeOS logotipas (kuris atidaro FlakeOS meniu) ir darbo erdvių indikatoriai.
- **Centre:** būsenos [indikatoriai](#indicators), laikrodis, Elsewhen (pasaulio laikrodis), orai ir FlakeOS atnaujinimo ženklelis.
- **Dešinėje:** sistemos dėklas (veikiančių programų piktogramos), klaviatūros išdėstymas, agentai, bluetooth, garsas, tinklas, ekranas ir maitinimas.

![Viršutinės juostos kairė: FlakeOS logotipas ir darbo erdvių numeriai](images/top-bar-left.webp)
![Viršutinės juostos centras: būsenos indikatoriai, laikrodis, pasaulio laikrodis ir orai](images/top-bar-center.webp)

![Viršutinės juostos dešinė: dėklas, tada agentai, bluetooth, garsas, ekranas, tinklas ir maitinimas](images/top-bar-right.webp)

Keli iš jų pasirodo tik tada, kai turi ką pasakyti:

- Klaviatūros išdėstymas rodomas tik jei sukonfigūravote daugiau nei vieną išdėstymą ar įvesties metodą.
- Atnaujinimo ženklelis rodomas tik kai laukia FlakeOS atnaujinimas.
- Dešinėje, kol naudojama jūsų internetinė kamera, rodomas kameros valdiklis su jos vaizdo gama, kontrastu ir sodrumu.
- Dešinėje, kol prijungtas tas mikrofonas, rodomas Shure MV7+ valdiklis.

## Spaudinėjimas

Beveik kiekvienas valdiklis ką nors daro spustelėjus kairiuoju, dešiniuoju ir viduriniu mygtuku, o keli reaguoja į slinkimą. Tai dalis, kurią žmonės praleidžia: dešinysis ir vidurinis mygtukai yra ten, kur slepiasi daug gerų dalykų.

| Valdiklis | Kairysis | Dešinysis | Vidurinis / slinktis |
| --- | --- | --- | --- |
| Meniu | FlakeOS meniu | Naujas terminalas | — |
| Darbo erdvės | Sutelkti tą darbo erdvę šiame monitoriuje | — | Slinktis: kita / ankstesnė darbo erdvė |
| Laikrodis | Kalendoriaus iššokantis langas | Perjungti etiketės formatą | Vidurinis: laiko juostos parinkiklis |
| Pasaulio laikrodis | Pasaulio laikrodžio skydelis | Atnaujinti | Vidurinis: atnaujinti |
| Orai | Prognozės iššokantis langas | Išsamūs orai kaip pranešimas | Vidurinis: atnaujinti |
| Garsas | Garso skydelis | Nutildyti | Vidurinis: skydelis · slinktis: garsumas |
| Mikrofonas | Nutildyti mikrofoną | — | Vidurinis: garso skydelis · slinktis: įvesties garsumas |
| Tinklas | Tinklo skydelis | — | — |
| Bluetooth | Bluetooth skydelis | Perjungti radiją | — |
| Ekranas | Ekrano skydelis | — | Slinktis: ryškumas |
| Maitinimas | Maitinimo skydelis | Perjungti akumuliatoriaus procentus | — |
| Medija | Leisti / pristabdyti | Viršelio paveikslėlio iššokantis langas | Vidurinis: kita · slinktis: ankstesnė / kita |
| Agentai | Agentų skydelis | Paleisti jūsų agentą | Vidurinis: atnaujinti naudojimą |
| Dėklas | Užveskite, kad atskleistumėte stalčių | Dešiniuoju spustelėkite rodyklę, kad tvarkytumėte | — |
| FlakeOS atnaujinimas | Vykdyti atnaujinimą | — | — |

Ne viskas toje lentelėje jūsų viršutinėje juostoje yra iš karto. Medijos valdiklis (kas dabar groja, su slenkančiu takeliu ir atlikėju) ir mikrofono valdiklis abu yra įmontuoti, bet pagal numatytuosius nustatymus išjungti. Pridėkite juos, jei jų norite, kaip aprašyta skyriuje [juostos pertvarkymas](#rearranging-the-bar).

## Skydeliai

Spustelėjus piktogramą viršutinėje juostoje atsidaro skydelis, kuris yra tikras iššokantis langas su slankikliais, sąrašais ir klaviatūros navigacija, o ne patarimo langelis. Kiekvienas jų taip pat turi spartųjį klavišą, todėl niekada nereikia taikytis į 16 pikselių ženklą:

| Spartusis klavišas | Skydelis |
| --- | --- |
| `Super + Ctrl + A` | Garsas |
| `Super + Ctrl + N` | Tinklas |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekranas |
| `Super + Ctrl + P` | Maitinimas |
| `Super + Ctrl + Alt + D` | Kalendorius |
| `Super + Ctrl + Alt + E` | Pasaulio laikrodis |
| `Super + Ctrl + X` | Agentai |
| `Super + Ctrl + 1-9` | Perjungti n-tąjį skydelį dešinėje sekcijoje |

Skydeliai nėra vien rodmenys. Juose jūs iš tikrųjų atliekate veiksmą:

- **Garsas** turi pagrindinio garsumo slankiklį, išvesties įrenginio parinkiklį ir maišytuvą kiekvienai programai, todėl galite pritildyti tą vieną naršyklės skirtuką neliesdami visko kito.
- **Tinklas** ieško Wi-Fi, rodo signalo stiprumą, prisijungia ir leidžia pasirinkti DNS teikėją.
- **Bluetooth** išvardija jūsų įrenginius su prijungimu / atjungimu ir akumuliatoriaus lygiais. Naujo įrenginio susiejimas aprašytas skyriuje [garsas ir Bluetooth](#sound-and-bluetooth).
- **Maitinimas** rodo jūsų akumuliatoriaus įkrovą, dydį ir būklę bei kiek akumuliatoriaus sunaudojo paskutinis miegas. Jis braižo paskutinių 24 valandų akumuliatoriaus lygio ir laiko maitinant iš tinklo grafiką (užveskite ant valandos, kad pamatytumėte, kiek ji sunaudojo) kartu su jūsų ekrano įjungimo laiku. Jis taip pat riboja įkrovimą, kad tausotų akumuliatorių (su vienkartiniu papildymu iki 100 %, kai keliaujate), ir perjungia maitinimo profilius (jis prisimena atskirą pasirinkimą akumuliatoriui ir AC).
- **Ekranas** rodo vieną ekraną vienu metu su jo ryškumu, teksto dydžiu, masteliu, raiška ir atnaujinimo dažniu. Kai ekranų daugiau nei vienas, apačioje esantis žemėlapis rodo juos visus jų santykiniais dydžiais: vilkite vieną šalia kito, kad juos išdėstytumėte, dešiniuoju mygtuku spustelėkite vieną, kad jį pasuktumėte, arba perjunkite visą sąranką tarp išplėtimo ir veidrodinio atspindžio. Daugiau žr. [monitoriai](34-monitors.md).
- **Laikrodis** atidaro mėnesio tinklelį su ISO savaičių numeriais ir mėnesių perjungimu.
- **Pasaulio laikrodis** laiko eilutę kiekvienam miestui su jo orais ir tuo, kaip ten eina diena. Paieška randa miestelius taip pat kaip laiko juostas, todėl Fort Lauderdale yra Fort Lauderdale, o ne New York. Jei viršuje esanti eilutė nurodo neteisingą miestą, spustelėkite ją ir pasakykite, kur esate. Pasirinkite vietą kitoje laiko juostoje ir sistemos laikrodis taip pat persikelia ten, o tai patogu, kai keliaujate. Užveskite ant miesto ir spustelėkite žmogaus mygtuką, kad pasakytumėte, kas ten gyvena: paprasti vardai arba `@` GitHub slapyvardžiai, kad kartu atkeliautų ir jų veidai.

Kiekvienas skydelis priima klaviatūrą taip pat kaip pelę: rodyklės juda, `Return` aktyvina, `Tab` pereina į kaimyninį skydelį, o `Esc` uždaro.

`Super + Ctrl + 1-9` skaičiuoja skydelius iš kairės į dešinę dešinėje sekcijoje, praleisdamas dėklą, nes jis neturi savo skydelio. Todėl numeris atitinka piktogramą, į kurią rodyte.

### Tailscale ir Dropbox

Dar du valdikliai viršutinėje juostoje pasirodo tik tada, kai įdiegiate atitinkamą paslaugą iš _Įdiegti > Paslauga_, ir abu daro daugiau nei tik praneša būseną. Pačias paslaugas žr. [komercinės programos ir paslaugos](22-commercial-apps-services.md).

**Tailscale** skydelis prijungia ir atjungia jūsų tailnet (privatų tinklą, kurį Tailscale sukuria iš jūsų įrenginių), perjungia paskyras ir parenka išėjimo mazgą – įrenginį, per kurį jūsų interneto srautas iškeliauja (tame sąraše rodomi ir jūsų įrenginiai, ir Mullvad regionai).

Jis taip pat naršo jūsų įrenginius. Pasirinkus vieną, `s` siunčia jam failus per Taildrop, Tailscale failų perdavimą, kuris yra greičiausias būdas perkelti failą į jūsų telefoną ar kitą nešiojamąjį kompiuterį. `c` kopijuoja įrenginio IP, `n` – jo pavadinimą, o `d` – jo visą DNS pavadinimą. Kiekvienoje įrenginio eilutėje taip pat yra siuntimo mygtukas, jei verčiau spustelėsite. Tas pats iš terminalo yra `flakeos tailscale send <machine> [file...]`. Daugiau žr. [tinklas](36-networking.md).

**Dropbox** skydelis tvarko prisijungimą, rodo, kiek saugyklos sunaudojote, ir išvardija neseniai sinchronizuotus failus.

Pašalinus bet kurią paslaugą, jos valdiklis vėl dingsta iš viršutinės juostos.

## Garsas ir Bluetooth

Du skydeliai apima viską apie tai, ką girdite ir kas girdi jus: Garsas su `Super + Ctrl + A` ir Bluetooth su `Super + Ctrl + B`. Abu taip pat atsidaro iš jų piktogramų viršutinėje juostoje.

### Bluetooth ausinių, garsiakalbių, pelių ir klaviatūrų prijungimas

1. Įjunkite įrenginyje susiejimo režimą. Paprastai tai yra ilgas jo maitinimo ar Bluetooth mygtuko paspaudimas, kol pradės mirksėti lemputė.
2. Atidarykite Bluetooth skydelį su `Super + Ctrl + B`. Jis pradeda ieškoti vos atsidaręs. Jei Bluetooth išjungtas, pirmiausia įjunkite jį skydelyje.
3. Raskite įrenginį po _PASIEKAMI_ ir paspauskite _Susieti_.

Tai viskas. Įrenginys pakyla į _PRIJUNGTA_ ir nuo tada pats prisijungia iš naujo, kai yra įjungtas netoliese. Kol jo nėra, jis lieka skydelyje po _SUSIETA_, kur galite jį _Prijungti_ ranka, _Atjungti_ arba _Pamiršti_, kad pradėtumėte iš naujo.

Jei garsas ir toliau sklinda iš nešiojamojo kompiuterio po to, kai prisijungia ausinės, pasirinkite jas kaip išvestį Garso skydelyje.

### Garso išvesties ir įvesties pasirinkimas

Garso skydelis turi tris dalis:

- _IŠVESTIS_ turi garsumą ir kiekvieną vietą, į kurią gali eiti garsas: nešiojamojo kompiuterio garsiakalbius, ausines, monitorių per HDMI, Bluetooth garsiakalbį. Spustelėkite vieną, kad viską siųstumėte ten, įskaitant tai, kas jau groja.
- _ĮVESTIS_ daro tą patį mikrofonams.
- _ŠALTINIAI_ išvardija kiekvieną programą, kuri šiuo metu skleidžia garsą, su jos pačios garsumu, todėl galite pritildyti vieną naršyklės skirtuką ar žaidimą neliesdami likusiųjų. Ji rodoma tik kol kas nors groja.

Klaviatūroje garsumo ir nutildymo klavišai daro tai, ko tikitės, o `Alt` kartu su garsumo didinimu ar mažinimu juda smulkesniais žingsniais. `Shift + Mute` peršoka į kitą išvestį, o tai yra greitas būdas persijungti tarp garsiakalbių ir ausinių. Mikrofono nutildymo klavišas nutildo mikrofoną.

### Iš terminalo

| Komanda | Ką ji daro |
| --- | --- |
| `flakeos bluetooth status` | Ar Bluetooth įjungtas ir kas prijungta |
| `flakeos bluetooth on`, `off`, `toggle` | Bluetooth radijas, prisimenamas po perkrovimų |
| `flakeos bluetooth scan` | Ieškoti netoliese esančių įrenginių |
| `flakeos bluetooth pair "AirPods Pro"` | Susieti, pasitikėti ir prijungti įrenginį pagal pavadinimą ar adresą |
| `flakeos bluetooth connect`, `disconnect`, `forget` | Tas pats kaip skydelio mygtukai |
| `flakeos audio output switch` | Peršokti į kitą išvestį |
| `flakeos audio output volume raise`, `lower`, `mute-toggle` | Garsumas, arba `+1` ir `-1` smulkesniems žingsniams |
| `flakeos audio input mute` | Nutildyti arba įjungti mikrofoną |

Jei garsas ar Bluetooth nustoja veikti apskritai, žr. [trikčių šalinimas](50-troubleshooting.md).

## Indikatoriai

Maža grupelė centre yra indikatorių valdiklis. Tai būsenos ženklai režimams, kuriuos įjungėte: netrukdyti, naktinė šviesa, eilėje laukiantis [priminimas](13-reminders.md), aktyvus ekrano įrašymas ir nemiegojimas, taip pat raudoni įspėjimai, kol įjungtas passwordless sudo arba [prisijungimas be slaptažodžio](49-security.md#passwordless-login). Jie nušvinta, kai režimas aktyvus, o kitu atveju nesimaišo. Užveskite visai šalia jų, kur sėdėtų neaktyvūs, ir tie pritemdytai pasirodys, todėl galite spustelėti vieną, kad jį įjungtumėte, nežinodami jo sparčiojo klavišo. Spustelėjus aktyvų, jis vėl išjungiamas. Dar vienas yra tik būsenos: nuotolinė sesija šviečia raudonai, kol kas nors yra prisijungęs prie šio įrenginio per gliff. Patys režimai aprašyti skyriuje [perjungikliai](16-toggles-idle-screensaver.md).

Jei verčiau norite, kad jie visada būtų matomi, nustatykite `alwaysShow` į `true` ties `flakeos.indicators` įrašu [konfigūracijos faile](#the-config-file). O jei jums rūpi tik keli iš jų, išvardykite norimus ties `items`: `["Dnd", "Reminder", "NightLight"]`. Galite turėti daugiau nei vieną indikatorių valdiklį, todėl skirtingos sekcijos gali rodyti skirtingus poaibius.

## Juostos pertvarkymas

Norint perkelti dalykus, nereikia atidaryti konfigūracijos failo. Tai darote su pele:

- **Perkelti juostą.** Suimkite tuščią juostos plotelį aplink centrą ir vilkite jį link kito ekrano krašto, ir juosta persikelia ten. Veikia kairė, dešinė, viršus ar apačia, o kiekvienas valdiklis prisitaiko (vertikalios juostos grįžta prie kompaktiškų, tik piktogramų formų). Spustelėjimas ir laikymas pradeda tą patį vilkimą.
- **Keisti jos foną.** Dukart kairiuoju mygtuku spustelėkite tą pačią tuščią vietą, kad perjungtumėte juostos foną iš skaidraus į stiklinį į neskaidrų.
- **Perkelti valdiklį.** Vilkite bet kurį valdiklį, kad pakeistumėte jo tvarką arba įmestumėte jį į kitą sekciją. Kiti valdikliai pasislenka į šalis, kad padarytų vietos ten, kur jis nusileis.

Juostos vidurys yra dėžė: kas joje yra, lieka centre kaip viena grupė, o valdikliai bet kurioje jos pusėje kabo nuo jos kraštų. Kol velkate valdiklį, dėžė rodoma kaip kontūras arba, kai ji tuščia, kaip linija skersai juostos, ir galite numesti į ją arba šalia jos. Kai numetimas patektų į dėžę, dėžė paauga, kad priimtų valdiklį.

Valdiklis, kurį norite turėti po ranka, bet ne visada matyti, gali keliauti į dėklo stalčių: vilkite jį ant dėklo, ir stalčius atsidarys, kad jį priimtų. Jis sėdi ten po programų piktogramų, pasirodo visada, kai pasirodo stalčius, ir laiko savo stalčių atvirą, kol jo skydelis atidarytas. Vilkite jį atgal ant juostos, kad grąžintumėte.

Jei verčiau rinktumėtės iš meniu, _Išvaizda > Meniu juosta_ turi padėtį, o _Juostos fonas_ parenka, kaip juosta piešiama: _Neskaidri juosta_, _Stiklinė juosta_ (permatoma, su sulietu tuo, kas už jos), arba _Skaidri juosta_.

Tie patys dalykai turi komandas, o tai yra tai, ko norite [dotfiles](44-dotfiles.md) sąrankai:

```bash
flakeos bar position bottom
flakeos bar background glassy  # opaque, glassy, none, or cycle
flakeos bar move flakeos.weather --section centerBegin --index 0
flakeos bar move flakeos.bluetooth --section tray  # into the tray's drawer
flakeos bar set flakeos.clock format "HH:mm"
flakeos bar defaults          # back to the shipped layout
```

Norėdami pridėti arba pašalinti valdiklį visiškai, naudokite papildinių komandas. `flakeos plugin list` išspausdina kiekvieną valdiklį, apie kurį apvalkalas žino, su jo id, o tada:

```bash
flakeos plugin enable flakeos.media --section centerEnd
flakeos plugin disable flakeos.weather
```

## Juostos slėpimas

`Super + Shift + Space` išjungia juostą ir vėl ją įjungia. Skydeliai ir spartieji klavišai tebeveikia, jūs tiesiog atgaunate pikselius. Tai taip pat yra meniu ties _Išvaizda > Meniu juosta > Slėpti juostą_.

## Konfigūracijos failas

Visa tai saugoma `~/.config/flakeos/shell.json`, po `bar` raktu. Štai apkarpyta versija:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "flakeos.menu" }, { "id": "flakeos.workspaces" }],
      "centerBegin": [{ "id": "flakeos.indicators" }],
      "center": [{ "id": "flakeos.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "flakeos.weather" }],
      "right": [{ "id": "flakeos.audio" }, { "id": "flakeos.power" }]
    }
  }
}
```

Kiekvienas valdiklis yra vienas įrašas viename iš penkių išdėstymo masyvų, o jo nustatymai yra tame pačiame įraše. Nėra atskiro nustatymų failo ir nėra `config` poobjekčio. Laikrodžio `format`, `formatAlt` (į ką perjungia dešinysis spustelėjimas) ir `verticalFormat` visi gyvena tiesiai ten, ties `{ "id": "flakeos.clock" }`.

`center` yra dėžė juostos viduryje: viskas joje yra centruojama ekrane kaip viena grupė. `centerBegin` ir `centerEnd` kabo bet kurioje dėžės pusėje, todėl laikrodis lieka pačiame centre net tada, kai orai ir atnaujinimo ženklelis ateina ir išeina. Įdėkite daugiau nei vieną valdiklį į `center` ir jie centruojami kartu; palikite ją tuščią ir `centerBegin` bei `centerEnd` susitinka juostos viduryje.

Viena taisyklė, kurią verta įsisavinti: **kai turite savo `shell.json`, skaičiuojasi būtent jis**. Kol nieko nepritaikote, apvalkalas skaito FlakeOS numatytąjį failą. Vos tik nuvelkate valdiklį, paleidžiate `flakeos bar` arba patys redaguojate failą, jis tampa jūsų. FlakeOS nesuliejasavo numatytųjų nustatymų į jūsų failą, todėl nauji numatytieji valdikliai būsimuose FlakeOS leidimuose jūsų juostoje savaime nepasirodys. `flakeos bar defaults` grąžina pristatytą išdėstymą visada, kai norite švaraus lapo.

Tame pačiame faile taip pat yra jūsų neveiklos laikai aukščiausiame lygyje, už `bar` rakto. Žr. [neveikla](16-toggles-idle-screensaver.md#idle).
