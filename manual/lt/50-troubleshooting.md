# Trikčių šalinimas

Šis skyrius skirtas atvejams, kai kažkas neveikia. Toliau suraskite savo požymį. Klausimus „kaip man...“ rasite [DUK](51-faq.md).

Jei jūsų problemos čia nėra, terminale paleiskite `flakeos debug`. Pasirinkite _Upload log_ ir pasidalykite nuoroda #flakeos-help kanale [Discord](https://flakeos.org/discord). Jei esate atsijungę nuo interneto, pasirinkite _Save in current directory_ ir pasidalykite žurnalu, kai vėl prisijungsite.

## Diegimas ir paleidimas

### USB atmintinė neįsikrauna

Prieš kraudamiesi iš atmintinės, UEFI nustatymuose (programinės aparatinės įrangos nustatymų ekrane, dar vadinamame BIOS) išjunkite **Secure Boot**, bet palikite **TPM 2.0** įjungtą. Diegimo programa negali paleistis, kai įjungta Secure Boot. Įdiegę FlakeOS, vėl [nustatysite Secure Boot](49-security.md#secure-boot). Žr. [FlakeOS diegimas](02-getting-started.md).

### Negaliu įvesti disko slaptažodžio paleidžiant

Tikriausiai naudojate Bluetooth klaviatūrą. Paleidžiant disko slaptažodžio iš tokios klaviatūros įvesti negalima, lygiai kaip negalima naudoti Bluetooth klaviatūros BIOS įvesti asmeniniame kompiuteryje. Naudokite klaviatūrą su laidu arba 2.4GHz adapteriu. Žr. [FlakeOS diegimas](02-getting-started.md).

### Windows dingo iš įkrovos meniu

Paleiskite `flakeos boot backend`, kad pamatytumėte, kokią įkrovos tvarkyklę turite. Naudojant `systemd-boot`, kompiuteriui paleidžiantis laikykite `Space`, kad būtų parodytas meniu, o jei Windows sąraše nėra, vietoj to pasirinkite Windows Boot Manager iš paties kompiuterio įkrovos meniu. Naudojant `limine`, paleiskite `limine-scan`, kad pridėtumėte Windows. Žr. [dvigubą įkrovą](04-dual-boot-install.md#choosing-your-os-at-boot).

### Windows prašo BitLocker atkūrimo rakto

Taip nutinka, kai Windows su BitLocker paleidžiama iš FlakeOS įkrovos meniu. Vietoj to paleiskite ją iš paties kompiuterio įkrovos meniu. Žr. [dvigubą įkrovą](04-dual-boot-install.md#turning-bitlocker-back-on).

### Secure Boot nustatymas nepavyksta arba praneša apie klaidą

Žr. [Secure Boot trikčių šalinimo lentelę](49-security.md#troubleshooting).

## Naujinimai

### Naujinimas sugadino mano sistemą

Grįžkite į momentinę kopiją, padarytą prieš pat naujinimą: žr. [sistemos momentines kopijas](48-system-snapshots.md). Jei tai nepadeda, paleiskite `flakeos debug`, pasirinkite _Upload log_ ir pasidalykite nuoroda #flakeos-help kanale [Discord](https://flakeos.org/discord). Kraštutiniu atveju `flakeos reinstall` grąžina kiekvieną numatytąjį paketą ir konfigūraciją bei perrašo jūsų pačių konfigūracijos pakeitimus. Žr. [numatytųjų nustatymų atkūrimą](44-dotfiles.md#resetting-to-the-defaults).

## Prisijungimas

### Mano slaptažodis atmetamas prisijungiant arba naudojant sudo

Tikriausiai dešimt kartų jį įvedėte neteisingai ir buvote užrakinti. Užrakinimas savaime išnyksta po dviejų minučių.

Jei turite kitą administratoriaus paskyrą, paspauskite `Ctrl + Alt + F2`, kad prisijungtumėte prie jos tekstinėje konsolėje, ir paleiskite `sudo faillock --reset --user <your-username>`. Kitu atveju palaukite, kol užrakinimas išnyks, ir bandykite dar kartą.

### Mano slaptažodis priimamas, bet grįžtu į prisijungimo ekraną

Sugadintas seanso aplinkos failas gali sutrukdyti darbalaukiui paleistis, net kai jūsų slaptažodis teisingas. Tai ypač verta patikrinti po `~/.config/uwsm/env.d/` redagavimo.

Paspauskite `Ctrl + Alt + F2`, prisijunkite įprastu vartotojo vardu ir slaptažodžiu bei patikrinkite dabartinės įkrovos vartotojo žurnalą:

```bash
journalctl -b -t flakeos-session --no-pager
journalctl --user -b -u flakeos-hyprland.service --no-pager
```

Ieškokite klaidos, kurioje įvardytas vienas iš jūsų aplinkos failų, ir prieš bandydami prisijungti dar kartą perkelkite tą failą iš `env.d`. Pavyzdžiui, jei klaidoje įvardytas `99-custom`:

```bash
mkdir -p ~/.config/uwsm/disabled
mv -i ~/.config/uwsm/env.d/99-custom ~/.config/uwsm/disabled/
```

Kritinė klaida vykdant perrašymą gali sutrukdyti darbalaukiui paleistis. Sistemos momentinės kopijos atkūrimas palieka šiuos failus `/home` tokius, kokie jie yra.

Kai galėsite prisijungti, pataisykite išsaugotą kopiją prieš ją grąžindami. `bash -n` pagauna sintaksės klaidas nepaleisdamas failo. Bandydami pakeitimus laikykite atidarytą veikiantį terminalą.

### Darbalaukis nepasileidžia arba mašina jam turi per mažai atminties

Tiny – tai FlakeOS, iš kurios pašalinta viskas, išskyrus langų tvarkyklę. Gaunate Hyprland su savo sparčiaisiais klavišais ir tikrais langais, mažą būsenos juostą su darbo sritimis, laikrodžiu ir baterija bei mažą paleidyklę per `Super + Space`, kuri atidaro programas ir perkrauna arba išjungia kompiuterį. Viršutinė juosta, skydeliai, pranešimai ir animacijos lieka išjungti.

Jos norėtumėte dviem atvejais: kaip būdo grįžti, kai visas darbalaukis nepakyla, arba norėdami naudoti mašiną su labai maža atmintimi (2 GB nešiojamąjį kompiuterį, Raspberry Pi) ar tokią, kuri visą savo atmintį turėtų atiduoti vienam darbui, pavyzdžiui, vietiniam modeliui.

Norėdami patekti vienai įkrovai, kai darbalaukis sugedęs:

1. Kompiuteriui paleidžiantis iškvieskite įkrovos meniu. Naudodami systemd-boot, laikykite `Space`. Naudodami Limine, paspauskite bet kurį klavišą, kai tik ji pasirodys. (`flakeos boot backend` jums pasakė, kurią turite, dar kai viskas veikė; jei nežinote, išbandykite abi.)
2. Naudodami systemd-boot, pasirinkite _Tiny FlakeOS_. Naudodami Limine, FlakeOS įraše paspauskite `e` ir branduolio komandinės eilutės pabaigoje pridėkite `flakeos.tiny`.
3. Prisijunkite, atidarykite terminalą ir pataisykite tai, kas sugedo. Kita įkrova vėl bus visas darbalaukis.

Norėdami likti Tiny, kol nepasakysite kitaip:

1. Atidarykite System meniu (`Super + Escape`), laikykite `Ctrl`, ir _Reboot_ pavirs į _Reboot into Tiny_. Arba paleiskite `flakeos system tiny on`.
2. Norėdami grįžti, paleiskite `flakeos system tiny off` – tai perkraus į visą darbalaukį.

`flakeos system tiny status` pasako, kurioje veiksenoje esate dabar ir kuri bus kitos įkrovos metu.

Kai kurie dalykai Tiny veikia kitaip, nes dalys, kurios įprastai juos atlieka, neveikia:

- Užrakinus su `Super + Ctrl + L`, uždarius dangtį arba pristabdžius, būsite atjungti į prisijungimo ekraną. Kai mašina stovi nenaudojama, niekas neužsirakina, bet nešiojamajame kompiuteryje ekranas išsijungia po dešimties minučių nerašant ir nejudinant žymeklio (vien slinkimas, spustelėjimas ar lietimas nesiskaito), o bet kuris klavišas jį vėl įjungia. Vaizdo įrašai ir žaidimai palaiko jį įjungtą.
- Pranešimų nėra.
- Wi-Fi ir Bluetooth nustatomi iš terminalo: `nmtui` skirta Wi-Fi, o `flakeos bluetooth start` įjungia Bluetooth prieš naudojant `flakeos bluetooth`.
- Viskam, kas įprastai iškviestų slaptažodžio užklausą, vietoj to terminale reikia `sudo`.
- Temos keičiamos su `flakeos theme set`.

## Klaviatūra ir ekranas

### Visi mano Super spartieji klavišai nustojo veikti

Kai kuriuose ASUS ROG ir TUF nešiojamuosiuose kompiuteriuose `Fn + Super` yra lengvai nepastebimas derinys, kuris perjungia programinės aparatinės įrangos Windows klavišo užraktą (skirtą žaidimams, kad netyčia neišeitumėte iš žaidimo). Nieko ekrane jums nepasako, kad tai nutiko. Kol užraktas įjungtas, Super iš viso nieko nesiunčia, todėl kiekvienas FlakeOS spartusis klavišas, naudojantis Super, tiesiog nustoja veikti ir atrodo, kad sugedo Hyprland.

Vieną kartą paspauskite `Fn + Super` prieš gilindamiesi į `~/.config/hypr/`, o jei tai negrąžins Super, paspauskite dar kartą, kad nepaliktumėte įjungto užrakto. Tai nėra Fn-lock, kuris keičia tik tai, ką daro F klavišų eilutė.

### Kai kurios programos mano ekrane yra milžiniškos

GTK ir X11 programos iš pradžių piešiamos 2x ekranui. Jei naudojate 1x ekraną, ekrano skydelyje (`Super + Ctrl + D`) jam pasirinkite 1x, tada iš naujo paleiskite kiekvieną per didelę programą. Žr. [monitorius](34-monitors.md#when-some-apps-come-out-oversized).

Spotify atveju galite naudoti `Ctrl + Minus`, kad sumažintumėte sąsają (ir `Ctrl + Plus`, kad ją padidintumėte).

## Aparatinė įranga

### Ar visa mano aparatinė įranga veikia?

Terminale paleiskite `flakeos rollcall`. Ji patikrina dalykus, kurių paprastai trūksta naujoje ar neįprastoje aparatinėje įrangoje, ir apie kiekvieną pasako pass, fail arba skip su priežastimi:

| Patikra | Sėkminga, kai |
| --- | --- |
| `wifi` | Wi-Fi adapteris turi tvarkyklę ir NetworkManager gali jį naudoti |
| `bluetooth` | Bluetooth valdiklis turi tvarkyklę ir yra įjungtas |
| `audio-output` | Garsiakalbiai arba ausinės pasiekia garso sistemą |
| `audio-input` | Įmontuotas mikrofonas taip pat (nešiojamieji kompiuteriai) |
| `panel` | Įmontuotas ekranas prijungtas (nešiojamieji kompiuteriai) |
| `backlight` | Galima nustatyti įmontuoto ekrano ryškumą (nešiojamieji kompiuteriai) |
| `touchpad` | Aptinkamas įmontuotas jutiklinis kilimėlis (nešiojamieji kompiuteriai) |
| `graphics` | Darbalaukį piešia GPU, o ne CPU |
| `battery` | Galima nuskaityti baterijos įkrovą ir būklę |
| `services` | Nesugedo jokia sistemos paslauga |

Aparatinė įranga, kurios jūsų mašina neturi, praleidžiama, kaip ir radijas, kurį patys išjungėte. Esama aparatinė įranga be veikiančios tvarkyklės yra nesėkmė.

Įvardykite patikras, kad paleistumėte tik kai kurias, pavyzdžiui, `flakeos rollcall wifi bluetooth`. Tai nieko nekeičia ir nereikalauja slaptažodžio.

Ataskaitoje praleidžiama viskas, kas asmeniška, pavyzdžiui, tinklų pavadinimai, serijos numeriai ir jūsų vartotojo vardas, todėl galite ją įklijuoti tiesiai į [GitHub issue](https://github.com/omacom/flakeos/issues) arba #flakeos-help kanale Discord.

### Wi-Fi, Bluetooth, garsas arba jutiklinis kilimėlis tiesiog nustojo veikti

Prieš perkraudami pabandykite iš naujo paleisti tik kaltą dalį atskirai. FlakeOS meniu (`Super + Space`) esančiame _Update > Hardware_ yra Wi-Fi, Bluetooth, Audio ir Trackpad, o vieno iš jų perkrovimas ištaiso daugumą situacijų „veikė prieš penkias minutes“: Bluetooth ausines, kurios nebenori prisijungti iš naujo, jutiklinį kilimėlį, kuris nustojo veikti po pristabdymo, garsą, kuris dingo atjungus monitorių.

### Mano išoriniai garsiakalbiai negroja

Tikriausiai todėl, kad jie nenustatyti kaip pagrindinė išvestis. Spustelėkite garsiakalbio piktogramą dešinėje viršutinės juostos pusėje – ji atidarys garsumo skydelį, kuriame galėsite pasirinkti išvesties įrenginį (ir maišyti atskirų programų garsumus).

### Mano nešiojamojo kompiuterio garsiakalbiai skamba neįprastai

Kai kuriuose nešiojamuosiuose kompiuteriuose FlakeOS automatiškai pritaiko garsiakalbių derinimą, kuris pataiso įmontuotų garsiakalbių dažnių atsaką. `flakeos audio tuning status` pasako, ar toks derinimas jūsų mašinoje aktyvus, o `flakeos audio tuning off` jį išjungia, jei verčiau klausytumėtės garsiakalbių be pataisymų.

### Pristabdymas arba užmigdymas neveikia patikimai

Ne visa aparatinė įranga gerai miega. Pristabdymą galite paslėpti su `flakeos toggle suspend`, o užmigdymą pašalinti su `flakeos hibernation remove`. Žr. [maitinimą, miegą ir užmigdymą](37-system-sleep.md).

### Mano Intel Mac kamera nerodoma

Jos programinė aparatinė įranga atsisiunčiama, kai Mac prisijungia prie interneto. Žr. [FaceTime HD kamerą](05-mac-support.md#the-facetime-hd-camera).

## Programos

### Nerodomi 1Password patvirtinimo užklausos langai SSH agentui ar CLI

Yra dvi galimos priežastys:

1. Aparatinės įrangos spartinimas išjungtas. Kad būtų rodomas išsamus patvirtinimo langas, 1Password nustatymuose _Settings > Advanced > Use Hardware Acceleration_ turi būti įjungta. Kad pradėtų veikti, reikia perkrauti kompiuterį.
2. Po įkrovos dar nepaleidote 1Password. Paleiskite ją ir langai atsiras.

![1Password išplėstiniai nustatymai su pažymėtu Use Hardware Acceleration](images/troubleshooting-1password.webp)
