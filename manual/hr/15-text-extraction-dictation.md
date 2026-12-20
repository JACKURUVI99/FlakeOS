# Izdvajanje teksta i diktiranje

Dva načina da dođeš do teksta bez tipkanja: izvuci ga iz bilo čega na zaslonu ili ga izgovori.

### Izdvajanje teksta

Pritisni `Super + Ctrl + Print Screen` za odabir područja na zaslonu za izdvajanje teksta. Tesseract, OCR pogon (za prepoznavanje teksta) otvorenog koda, potom će brzo pretvoriti taj odabir u tekst i smjestiti ga u međuspremnik. Zatim samo pritisni `Super + V` za lijepljenje. Nalazi se i pod _Okidač > Snimanje_ u izborniku FlakeOSja, zajedno s ostatkom [alata za snimanje](14-screenshots-recording.md).

To je vrlo korisno za preuzimanje adresa iz podnožja slika ili telefonskih brojeva ugrađenih u naslove web-mjesta.

![Obavijest koja potvrđuje da je tekst iz odabira kopiran u međuspremnik](images/text-extraction.webp)

### Diktiranje

Drži `Right Alt` i govori, a izdiktirani tekst pojavit će se u fokusiranom području za unos kad pustiš. Ili pritisni `Alt + Space` za početak diktiranja i ponovno za zaustavljanje.

Podržana su tri pozadinska programa za diktiranje (programi koji obavljaju transkripciju), a isti prečaci rade sa svakim od njih. Odaberi jedan putem _Postavljanje > Zadane postavke > Diktiranje_ u izborniku FlakeOSja. Odabirom pozadinskog programa on se instalira ako je potrebno i postaje zadani za diktiranje.

| Pozadinski program | Kako radi | Postavke |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Zadani na svježim instalacijama, koristi obradu u oblaku bez preuzimanja izvanmrežnih modela | Vlastiti prozor s postavkama, u kojem biraš obradu u oblaku ili lokalnu obradu. Ažurira ga `flakeos update` |
| [Voxtype](https://voxtype.io/) | Radi na tvom računalu. Učitava osnovni engleski model koji zauzima 150MB | Promijeni model naredbom `voxtype setup model`, a ostale postavke u `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Radi na tvom računalu. Preuzima svoj govorni model tijekom postavljanja i radi kao korisnička usluga `hex.service` | Otvori njegov prozor ikonom u gornjoj traci ili pokretanjem `hex` za promjenu modela i drugih postavki |

Pokreni `flakeos default dictation` da vidiš koji je odabran.

Nekoliko stvari koje trebaš znati o tipkama:

- `Right Alt` pokreće diktiranje i kad se koristi zajedno s drugim modifikatorom, pa za prečace koji trebaju Alt koristi `Left Alt`.
- Na rasporedima tipkovnice na kojima je `Right Alt` AltGr, uključujući i kad je takav raspored onaj na koji se prebacuješ, drži ga samog na trenutak za diktiranje. AltGr pritisnut zajedno s drugom tipkom i dalje upisuje njezin znak.
- Odabirom Superwhispera onemogućuje se njegov vlastiti prečac za držanje i njegov vlastiti prečac za prebacivanje postavlja se na `Ctrl + Alt + Space`, čime ostaje odvojen od tipki za snimanje u FlakeOSju. Superwhisper zahtijeva barem jedan vlastiti prečac za snimanje, a njegov prečac za otkazivanje ostaje dostupan. Nije potrebna nikakva konfiguracija Superwhispera u `~/.config/hypr/`.
- Ako si diktiranje postavio prije nego što je `Alt + Space` postao zadani, možda i dalje imaš `F9` za push-to-talk ili `Super + Ctrl + X` za uključivanje i isključivanje diktiranja. Panel agenata također koristi `Super + Ctrl + X`. Da oslobodiš te tipke za aplikacije i panel, ukloni sva naslijeđena vezanja za diktiranje pod _Postavljanje > Tipkovnica > Vezanja tipki_.

Za vlastite prečace i skripte koristi `flakeos dictation start`, `flakeos dictation stop` i `flakeos dictation toggle`. Odabrani pozadinski program upravlja snimanjem i transkripcijom.

### Dodavanje drugog pozadinskog programa

Dodatni pozadinski programi mogu se integrirati bez mijenjanja FlakeOSja:

- Osiguraj izvršnu datoteku nazvanu `flakeos-dictation-<backend>` na `PATH` koja prihvaća `start`, `stop` i `toggle` i odmah se vraća, s nenultim statusom u slučaju neuspjeha. `stop` mora uspjeti kad je pružatelj neaktivan ili nedostupan.
- Osiguraj `flakeos-install-dictation-<backend>` za postavljanje; pokreće ga `flakeos default dictation <backend>`. Konfigurira pružatelja i nakon uspješnog postavljanja poziva `flakeos-dictation-use <backend>`, što zaustavlja prethodni pozadinski program i sprema odabir.
- Nazivi pozadinskih programa koriste mala slova, znamenke i crtice.
- Dodaj stavku izbornika Zadane postavke putem proširenja izbornika FlakeOSja za pozivanje tog birača.
- Neobavezna integracija s radnom površinom može se nalaziti u `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
