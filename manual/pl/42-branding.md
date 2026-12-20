# Branding

Wygaszacz ekranu i ekran Informacje pokazują logo FlakeOS narysowane znakami tekstowymi. Możesz zastąpić je logo swojej firmy, własną grafiką albo kilkoma słowami. Oba zmienisz w menu FlakeOS (`Super + Space`) w _Wygląd > Branding_.

### Wygaszacz ekranu

Logo wygaszacza ekranu zmienisz w _Wygląd > Branding > Wygaszacz ekranu_. To logo ASCII, więc możesz edytować tekst bezpośrednio, ale możesz też podać mu obraz png lub svg, a FlakeOS przekonwertuje go na ASCII. Wygląda to całkiem fajnie.

![Wygaszacz ekranu animujący logo FlakeOS znakami tekstowymi](images/branding-screensaver.webp)

W tym menu są trzy pozycje:

- **Edytuj tekst** otwiera `~/.config/flakeos/branding/screensaver.txt` w Twoim edytorze. Wpisz lub wklej, co chcesz: grafikę ASCII, swoje imię, nieprzyzwoite słowo. Zapisz i zamknij, a wygaszacz ekranu od razu się uruchomi, żebyś mógł go zobaczyć.
- **Ustaw z obrazu** otwiera okno wyboru pliku png lub svg, konwertuje go na ASCII i pokazuje Ci wynik. Logotypy z wyraźną sylwetką działają o wiele lepiej niż zdjęcia.
- **Przywróć domyślne** przywraca logo FlakeOS.

### Ekran Informacje

Te same trzy opcje znajdziesz w _Wygląd > Branding > Informacje_ dla ekranu _Informacje_, który otwierasz z menu FlakeOS, i działają one identycznie. Plik to `~/.config/flakeos/branding/about.txt`, a okno Informacje pojawia się po każdej zmianie. Grafika Informacji jest konwertowana do mniejszego rozmiaru niż grafika wygaszacza ekranu, bo musi zmieścić się w oknie, a nie wypełniać cały ekran.

Gdy okno jest otwarte, co kilka sekund przez grafikę przechodzi smuga jasnego, białego światła. Twoja własna grafika też ją dostaje, o ile każdy znak w niej ma szerokość jednej kolumny, a tak jest ze wszystkim, co tworzy _Ustaw z obrazu_. Grafika zbudowana z emoji lub znaków o podwójnej szerokości pozostaje nieruchoma, podobnie jak ekran, jeśli masz własną konfigurację fastfetch. To celowe, nie błąd.

![Ekran Informacje z logo FlakeOS obok szczegółów sprzętu i oprogramowania](images/branding-about.webp)

### Samodzielne konwertowanie obrazów

Obie opcje _Ustaw z obrazu_ po prostu wywołują `flakeos transcode ascii`, które możesz uruchomić bezpośrednio, jeśli chcesz mieć kontrolę nad konwersją:

```
flakeos transcode ascii ~/logo.svg ~/.config/flakeos/branding/screensaver.txt --width 100
```

Przyjmuje `--width` i `--height` w kolumnach i wierszach terminala, `--mode` o wartości `braille` (domyślna i znacznie dokładniejsza) lub `block`, procentową wartość `--threshold` decydującą, które piksele liczą się jako część logo, oraz `--invert` na wypadek, gdy Twoje logo jest jasne na ciemnym tle. Jeśli konwersja wychodzi jako plama, zwykle trzeba pokręcić właśnie progiem.

### Słowa zamiast logo

`flakeos ascii` rysuje tekst czcionką Delta Corps Priest 1, czcionką FIGlet, którą narysowany jest sam znak słowny FlakeOS, więc wygaszacz ekranu może coś mówić, zamiast pokazywać obrazek:

```
flakeos ascii "Back in five" > ~/.config/flakeos/branding/screensaver.txt
```

Przyjmuje tekst jako argumenty albo, gdy ich nie podano, czyta go z potoku. Czcionka ma tylko litery i spacje, bez cyfr i znaków interpunkcyjnych, więc wszystko inne jest pomijane, a polecenie informuje Cię, które znaki odrzuciło.
