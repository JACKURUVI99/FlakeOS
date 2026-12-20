# Dažni smulkūs patobulinimai

Tai yra smulkūs pakeitimai, kuriuos žmonės dažniausiai atlieka FlakeOS išvaizdai. Kur yra konfigūracijos failai ir kaip jie veikia, žr. [konfigūracijos failai](44-dotfiles.md).

Kartais sistemos naujinimui tenka atkurti konfigūraciją į pradinę būseną. Jei taip nutinka, jūsų pakeitimai neprarandami, o įkeliami į `.bak.<timestamp>` failą šalia originalo.

Jei ką nors sugadinsite, atskirą konfigūraciją galite atkurti per _Update > Config_ FlakeOS meniu (`Super + Space`). Jei _tikrai_ viską sugadinsite, žr. [atkūrimas į numatytuosius nustatymus](44-dotfiles.md#resetting-to-the-defaults).

### Visada rodyti visas sistemos dėklo piktogramas

Pagal numatytuosius nustatymus sistemos dėklo piktogramos, tokios kaip Dropbox, 1Password ar Steam, yra paslėptos už sistemos dėklo išskleidimo rodyklės viršutinėje juostoje, kuri jas parodo, kai užvedate ant jos žymeklį. Jei norite, kad jos būtų matomos visada, dešiniuoju pelės mygtuku spustelėkite išskleidimo rodyklę, kad atidarytumėte sistemos dėklo piktogramų tvarkyklę, tada prisekite piktogramas, kurias norite nuolat matyti. Taip pat galite paslėpti tas, kurių niekada nenorite matyti.

### Užapvalinti langų kampai

Numatytoji FlakeOS išvaizda yra su stačiais kampais, bet jei norite ją šiek tiek sušvelninti, FlakeOS meniu pasirinkite _Appearance > Windows > Window Corners > Rounded Corners_ arba paleiskite `flakeos hyprland corners rounded`. _Theme Corners_ grąžina tai, ką naudoja tema.

Norėdami pasirinkti savo spindulį, likite ties _Theme Corners_ (`flakeos hyprland corners theme`), nes Rounded ir Sharp įkeliami po jūsų konfigūracijos ir ją perrašo. Tada atkomentuokite užapvalinimą faile `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Pašalinti langų tarpus

Nešiojamųjų kompiuterių ekranuose kai kurie žmonės mieliau nešvaisto nė vieno pikselio langų tarpams (ar net viršutinei juostai, kurią galite išjungti paspaudę `Super + Shift + Space`). Išjunkite visus tarpus ir kraštines FlakeOS meniu pasirinkę _Appearance > Windows > Window Gaps Off_ arba paspaudę `Super + Shift + Backspace`. Jie liks išjungti, kol vėl jų neįjungsite.

### Kad būtų lengviau matyti

FlakeOS turi keletą nustatymų tiems atvejams, kai ekraną sunku skaityti arba jis per daug užgriozdintas:

- **Priartinti visą ekraną.** `Super + Ctrl + Z` priartina ten, kur yra žymeklis, o vaizdas seka žymeklį, kai jį judinate. Paspauskite dar kartą, kad priartintumėte dar labiau, ir `Super + Ctrl + Alt + Z`, kad grįžtumėte į pradinį mastelį.
- **Didesnis tekstas visur.** Viršutinėje juostoje esančiame ekrano skydelyje yra teksto dydžio nustatymas, kuris keičia teksto mastelį pačios FlakeOS meniu ir skydeliuose, programose ir terminaluose, nedidindamas nieko kito. `flakeos display text size 16` tai padaro iš terminalo, o `flakeos display text size reset` grąžina atgal.
- **Didesnis viskas.** `Super + /` padidina ekrano mastelį, o `Super + Alt + /` jį sumažina. Žr. [monitoriai](34-monitors.md).
- **Jokio judesio.** _Appearance > Animations Off_ FlakeOS meniu išjungia animacijas, suliejimą ir šešėlius.
- **Nepermatomi langai.** _Appearance > Windows > Window Opacity > Opaque Windows_ neleidžia niekam persišviesti už to, ką skaitote.
- **Diktavimas vietoje rašymo.** Laikykite `Right Alt` ir kalbėkite. Žr. [diktavimas](15-text-extraction-dictation.md).

FlakeOS neturi ekrano skaitytuvo, ekraninės klaviatūros ar lipnių klavišų.
