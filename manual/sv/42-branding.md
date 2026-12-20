# Branding

Skärmsläckaren och Om-skärmen visar båda FlakeOS-logotypen, ritad med texttecken. Du kan byta ut den mot din företagslogotyp, din egen konst eller några få ord. Båda ändras under _Utseende > Branding_ i FlakeOS-menyn (`Super + Space`).

### Skärmsläckare

Ändra skärmsläckarens logotyp under _Utseende > Branding > Skärmsläckare_. Det är en ASCII-logotyp, så du kan redigera texten direkt, men du kan också ge den en png- eller svg-bild, så konverterar FlakeOS den till ASCII. Det ser riktigt coolt ut.

![Skärmsläckaren som animerar FlakeOS-logotypen i texttecken](images/branding-screensaver.webp)

Det finns tre alternativ i den menyn:

- **Redigera text** öppnar `~/.config/flakeos/branding/screensaver.txt` i din redigerare. Skriv eller klistra in vad du vill: ASCII-konst, ditt namn, ett fult ord. Spara och avsluta, så startar skärmsläckaren direkt så att du kan se den.
- **Sätt från bild** öppnar en filväljare för en png eller svg, konverterar den till ASCII och visar dig resultatet. Logotyper med en tydlig silhuett fungerar mycket bättre än foton.
- **Återställ standard** sätter tillbaka FlakeOS-logotypen.

### Om-skärmen

Samma tre alternativ finns under _Utseende > Branding > Om_ för _Om_-skärmen som du får från FlakeOS-menyn, och de fungerar på samma sätt. Filen är `~/.config/flakeos/branding/about.txt`, och Om-fönstret dyker upp efter varje ändring. Om-konsten konverteras till en mindre storlek än skärmsläckarens, eftersom den måste få plats i ett fönster i stället för att fylla hela din skärm.

Medan fönstret är öppet sveper ett band av starkt vitt ljus över konsten med några sekunders mellanrum. Din egen konst får det också, så länge varje tecken i den är en kolumn brett, vilket allt som _Sätt från bild_ producerar är. Konst byggd av emoji eller tecken med dubbel bredd förblir stilla, och det gör skärmen också om du behåller en egen fastfetch-config. Det är med flit, inte en bugg.

![Om-skärmen med FlakeOS-logotypen bredvid uppgifter om hårdvara och programvara](images/branding-about.webp)

### Konvertera bilder själv

Båda alternativen för _Sätt från bild_ anropar bara `flakeos transcode ascii`, som du kan köra direkt om du vill styra konverteringen:

```
flakeos transcode ascii ~/logo.svg ~/.config/flakeos/branding/screensaver.txt --width 100
```

Den tar `--width` och `--height` i terminalkolumner och -rader, ett `--mode` med antingen `braille` (standard, och mycket finare) eller `block`, en `--threshold` i procent för att avgöra vilka pixlar som räknas som en del av logotypen, och `--invert` för när din logotyp är ljus på en mörk bakgrund. Om en konvertering blir en klump är det oftast threshold som du ska vrida på.

### Ord i stället för en logotyp

`flakeos ascii` ritar text i Delta Corps Priest 1, det FIGlet-typsnitt som FlakeOS-ordmärket självt är ritat i, så en skärmsläckare kan säga något i stället för att visa en bild:

```
flakeos ascii "Back in five" > ~/.config/flakeos/branding/screensaver.txt
```

Den tar texten som argument, eller läser den från en pipe när den inte får någon. Typsnittet har bara bokstäver och mellanslag, inga siffror eller skiljetecken, så allt annat lämnas utanför, och kommandot talar om för dig vilka tecken det hoppade över.
