# Pliki konfiguracyjne (Dotfiles)

Prawie wszystko w FlakeOS jest ustawione w zwykłych plikach tekstowych, a zmiana Twojej konfiguracji oznacza edycję jednego z nich. W systemie Linux nazywa się je dotfiles, ponieważ znajdują się w ukrytych folderach, których nazwy zaczynają się od kropki. Musisz znać dwa miejsca:

- `~/.config` zawiera Twoje pliki, przeznaczone do Twoich zmian. Aktualizacje zostawiają je w spokoju, z wyjątkiem rzadkich sytuacji, gdy aktualizacja musi przywrócić konfigurację do oryginału, a wtedy Twoja wersja jest zachowywana obok niej jako plik `.bak.<timestamp>`.
- `/usr/share/flakeos` zawiera własne ustawienia domyślne FlakeOS. Nie edytuj ich: należą do pakietu FlakeOS, więc Twoje zmiany zostaną po prostu nadpisane przy następnej aktualizacji. Aby zmienić ustawienie domyślne, zamiast tego nadpisz jego wartość w `~/.config`.

Najłatwiej dostać się do nich przez menu FlakeOS (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ oraz _Setup > Config > [file]_ otwierają kluczowe konfiguracje w Twoim edytorze (Plain w nowych instalacjach, Neovim na maszynach zainstalowanych przed wersją 4.6; zmień to w _Setup > Defaults > Editor_). Gdy edytujesz plik w ten sposób, wszystko, co wymaga ponownego uruchomienia, zostanie za Ciebie uruchomione ponownie po zamknięciu edytora.

### Kluczowe pliki

| Plik                  | Przeznaczenie              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Główny plik konfiguracyjny Hyprland. Ładuje domyślne ustawienia FlakeOS oraz Twoje pliki nadpisujące wymienione poniżej. [Dowiedz się więcej o konfiguracjach Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Twoje własne skróty klawiszowe i nadpisania ustawień domyślnych. |
| `~/.config/hypr/monitors.lua` | Ustawienia monitorów, których nie obejmuje panel monitorów, takie jak obrót, dodatkowe tryby lub pozostawienie monitora wyłączonego. |
| `~/.config/hypr/input.lua` | Steruje układem klawiatury, ustawieniami myszy i gładzika. |
| `~/.config/hypr/looknfeel.lua` | Steruje odstępami, ramkami, animacjami i resztą wyglądu. |
| `~/.config/hypr/autostart.lua` | Steruje dodatkowymi procesami uruchamianymi wraz z sesją. |
| `~/.config/flakeos/shell.json` | Steruje powłoką FlakeOS: pozycją paska, układem i widżetami oraz czasami wygaszacza ekranu, blokady i bezczynności. |
| `~/.config/foot/foot.ini` | Steruje Twoim terminalem (foot jest domyślny). |
| `~/.XCompose` | Definiuje Twoje emoji szybkiego dostępu oraz autouzupełnianie imienia i nazwiska oraz adresu e-mail. Pamiętaj, aby po wprowadzeniu zmian uruchomić `flakeos restart xcompose`. |

Jeśli w końcu wprowadzisz wiele zmian, aby dostosować własną konfigurację, dobrym pomysłem jest utworzenie kopii zapasowej wszystkich tych dotfiles. [Stow świetnie się do tego nadaje](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Przywracanie ustawień domyślnych

Jeśli narobisz bałaganu w swojej konfiguracji, istnieją trzy poziomy cofania zmian, od łagodnego do drastycznego:

| Co | Jak | Co to robi |
| --- | --- | --- |
| Jedna konfiguracja | _Update > Config_ w menu FlakeOS | Przywraca wybraną konfigurację do domyślnej konfiguracji FlakeOS |
| Wszystkie konfiguracje | `flakeos reinstall configs` | Przywraca każdą konfigurację do ustawień domyślnych |
| Konfiguracje i pakiety | `flakeos reinstall` | Ponownie instaluje wszystkie domyślne pakiety FlakeOS, przełącza Cię na kanał stable (edge na Apple Silicon), instaluje starsze wersje pakietów, które są zbyt nowe, i przywraca wszystkie pliki konfiguracyjne |

Wszystkie trzy nadpiszą Twoje własne zmiany w konfiguracjach, które przywracają, więc najpierw skopiuj wszystko, co chcesz zachować.

Jeśli problem wynika z aktualizacji, a nie z Twoich własnych edycji, zamiast tego [cofnij system do migawki](48-system-snapshots.md).

### Zmiana skrótu klawiszowego

Z poziomu `~/.config` możesz zmienić prawie każde ustawienie domyślne, na przykład domyślne skróty klawiszowe. Edytuj `~/.config/hypr/bindings.lua`, aby, powiedzmy, zastąpić [Obsidian](https://obsidian.md/) aplikacją [Joplin](https://joplinapp.org/) (zainstaluj ją poleceniem `flakeos pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` usuwa istniejące przypisanie, zanim doda jego zamiennik. Przyjmuje te same argumenty co `o.bind`, w tym funkcje pomocnicze do uruchamiania i opcje przypisań. Użyj `o.bind`, aby dodać przypisanie, lub `hl.unbind`, aby usunąć je bez zastępowania.

### Uruchamianie własnych aplikacji wraz z sesją

Jeśli chcesz, aby coś uruchamiało się za każdym razem, gdy się logujesz, na przykład demon synchronizacji, aplikacja do czatu lub Twój własny skrypt, umieść to w `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Uruchamia to polecenie jako część sesji, więc zostanie ono prawidłowo wyczyszczone, gdy ponownie się wylogujesz.

### Dodawanie własnych eksportów powłoki, funkcji i aliasów

FlakeOS jest dostarczane z mnóstwem ergonomicznych aliasów i przydatnych funkcji, ale bardzo często chcesz dodać własne. Dodawaj aliasy, funkcje i eksporty w `~/.bashrc`. Ten plik nie zostanie nadpisany podczas aktualizacji. Jeśli chcesz zmienić którekolwiek z domyślnych ustawień FlakeOS, możesz to również bezpiecznie zrobić tutaj.

### Ustawianie zmiennych środowiskowych dla pulpitu

Zmienne, które powinien widzieć cały pulpit, w tym aplikacje graficzne, należą do plików w `~/.config/uwsm/env.d/`. Pomocnik sesji FlakeOS odczytuje te pliki Bash przed uruchomieniem Hyprland. Podczas ich edycji miej otwarty działający terminal. Aby wyłączyć nadpisanie, przenieś je poza `env.d`. Zobacz [odzyskiwanie logowania](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jeśli zmiana uniemożliwia logowanie.

### Dodawanie własnych pozycji menu

Menu FlakeOS (`Super + Space`) można rozszerzyć o własne wiersze, edytując `~/.config/flakeos/extensions/flakeos-menu.jsonc`. Pozycje są identyfikowane za pomocą identyfikatora z kropkami, a to właśnie identyfikator umieszcza je w drzewie, więc `personal` pojawia się w menu głównym, a `personal.notes` pojawia się wewnątrz niego:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"flakeos-launch-editor ~/notes"},
```

Użyj ponownie istniejącego identyfikatora, a nadpiszesz ten wiersz, zamiast dodawać nowy. Plik jest dostarczany ze wszystkimi dostępnymi polami udokumentowanymi w formie komentarzy.

### Uruchamianie skryptów przy zdarzeniach systemowych

FlakeOS uruchamia hooki w kilku momentach, a Ty możesz podpiąć do nich własne skrypty. Znajdują się one w `~/.config/flakeos/hooks/<event>.d/`, po jednym katalogu na zdarzenie, a każdy plik, który nie kończy się na `.sample`, jest uruchamiany za pomocą bash, jako Twój użytkownik, gdy wystąpi dane zdarzenie:

| Zdarzenie | Kiedy jest uruchamiane |
| ----- | ------------ |
| `post-boot` | Zaraz po uruchomieniu pulpitu |
| `post-update` | Pod koniec `flakeos update`, po pakietach, migracjach i ponownym uruchomieniu usług, zanim zostaną zaktualizowane narzędzia mise |
| `pre-refresh-pacman` | Po tym, jak `flakeos refresh pacman` ponownie zsynchronizuje konfigurację pakietów, a zanim zaktualizuje pakiety; przełączenie kanału uruchamia je podczas tego samego kroku odświeżania |
| `theme-set` | Po zmianie motywu (nazwa motywu w `$1`) |
| `font-set` | Po zmianie czcionki (nazwa czcionki w `$1`) |
| `battery-low` | Gdy poziom baterii jest niski (wartość procentowa w `$1`) |

Każdy z tych katalogów zawiera już plik `.sample` pokazujący kształt hooka. Usuń `.sample` z nazwy, aby zacząć z niego korzystać. Aby zainstalować skrypt napisany gdzie indziej, użyj `flakeos hook install post-boot ~/my-hook`, co skopiuje go i uczyni wykonywalnym.

Dwie uwagi dotyczące hooków pakietów:

- `pre-refresh-pacman` to miejsce, do którego należą niestandardowe repozytoria lub linie `IgnorePkg`, ponieważ jest uruchamiane przed transakcją pakietów.
- Hook używający `sudo` nie poprosi Cię ponownie o hasło: `post-update` uruchamia się, gdy autoryzacja sudo z `flakeos update` jest jeszcze świeża, a `pre-refresh-pacman` uruchamia się zaraz po tym, jak `flakeos refresh pacman` samo użyło sudo.

### Majstrowanie przy samym FlakeOS

Słuchaj, to jest Twój komputer. Możesz z nim robić, co tylko chcesz. Ale jeśli upierasz się, żeby zmieniać wewnętrzne pliki FlakeOS, nie edytuj `/usr/share/flakeos`. Zamiast tego przełącz się na kanał dev przez _Update > Channel > Dev_. To łączy FlakeOS z kopią kodu źródłowego z git w `~/flakeos`, którą możesz zmieniać do woli. Nikt tutaj nie będzie Ci mówić, co masz robić!
