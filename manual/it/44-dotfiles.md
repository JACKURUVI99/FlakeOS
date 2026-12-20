# File di configurazione (Dotfiles)

Quasi tutto in FlakeOS è impostato in file di testo semplice, e cambiare la tua configurazione significa modificarne uno. Su Linux si chiamano dotfiles, perché vivono in cartelle nascoste i cui nomi iniziano con un punto. Ci sono due posti da conoscere:

- `~/.config` contiene i tuoi file, per le tue modifiche. Gli aggiornamenti li lasciano stare, tranne nella rara occasione in cui un aggiornamento deve ripristinare un file di configurazione all'originale, e in quel caso la tua versione viene conservata accanto a esso come file `.bak.<timestamp>`.
- `/usr/share/flakeos` contiene i valori predefiniti di FlakeOS. Non modificarli: appartengono al pacchetto FlakeOS, quindi le tue modifiche vengono semplicemente sovrascritte al prossimo aggiornamento. Per cambiare un valore predefinito, sostituisci invece il suo valore in `~/.config`.

Il modo più semplice per entrare è il menu FlakeOS (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ e _Setup > Config > [file]_ aprono i file di configurazione chiave nel tuo editor (Plain sulle nuove installazioni, Neovim sulle macchine installate prima della 4.6; cambialo in _Setup > Defaults > Editor_). Quando modifichi un file in questo modo, tutto ciò che deve essere riavviato viene riavviato per te quando chiudi l'editor.

### I file chiave

| File                  | Scopo              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Il file di configurazione principale di Hyprland. Carica i valori predefiniti di FlakeOS più i tuoi file di override qui sotto. [Scopri di più sulle configurazioni di Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Le tue scorciatoie da tastiera personalizzate e gli override dei valori predefiniti. |
| `~/.config/hypr/monitors.lua` | Impostazioni del monitor che il pannello del monitor non copre, come la rotazione, modalità extra o tenere un monitor spento. |
| `~/.config/hypr/input.lua` | Controlla il layout della tastiera, il mouse e le impostazioni del trackpad. |
| `~/.config/hypr/looknfeel.lua` | Controlla spazi, bordi, animazioni e il resto dell'aspetto. |
| `~/.config/hypr/autostart.lua` | Controlla i processi extra avviati con la sessione. |
| `~/.config/flakeos/shell.json` | Controlla la shell di FlakeOS: posizione della barra, layout e widget, più screensaver, blocco e tempi di inattività. |
| `~/.config/foot/foot.ini` | Controlla il tuo terminale (foot è il predefinito). |
| `~/.XCompose` | Definisce le tue emoji ad accesso rapido e il completamento automatico di nome/email. Assicurati di eseguire `flakeos restart xcompose` dopo aver apportato modifiche. |

Se finisci per apportare molte modifiche per personalizzare la tua configurazione, è una buona idea fare il backup di tutti questi dotfiles. [Stow è un ottimo modo per farlo](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Ripristino ai valori predefiniti

Se fai un casino con la tua configurazione, ci sono tre livelli di annullamento, da lieve a drastico:

| Cosa | Come | Cosa fa |
| --- | --- | --- |
| Una configurazione | _Update > Config_ nel menu FlakeOS | Ripristina la configurazione che scegli al valore predefinito di FlakeOS |
| Tutte le configurazioni | `flakeos reinstall configs` | Ripristina ogni configurazione al valore predefinito |
| Configurazioni e pacchetti | `flakeos reinstall` | Reinstalla tutti i pacchetti predefiniti di FlakeOS, ti mette sul canale stable (edge su Apple Silicon), esegue il downgrade di qualsiasi pacchetto troppo nuovo e ripristina tutti i file di configurazione |

Tutti e tre sovrascrivono le tue modifiche alle configurazioni che ripristinano, quindi copia prima tutto ciò che vuoi conservare.

Se il problema è venuto da un aggiornamento piuttosto che dalle tue modifiche, [torna indietro a uno snapshot](48-system-snapshots.md) invece.

### Cambiare una scorciatoia da tastiera

Puoi cambiare quasi ogni valore predefinito da `~/.config`, come le scorciatoie da tastiera predefinite. Modifica `~/.config/hypr/bindings.lua` per, diciamo, sostituire [Obsidian](https://obsidian.md/) con [Joplin](https://joplinapp.org/) (installa con `flakeos pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` rimuove l'associazione esistente prima di aggiungere la sua sostituzione. Prende gli stessi argomenti di `o.bind`, inclusi gli helper di avvio e le opzioni di associazione. Usa `o.bind` per aggiungere un'associazione, o `hl.unbind` per rimuoverne una senza sostituirla.

### Avviare le tue app con la sessione

Se vuoi che qualcosa venga eseguito ogni volta che accedi, come un demone di sincronizzazione, un'app di chat o il tuo script, mettilo in `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Questo avvia il comando come parte della sessione, quindi viene ripulito correttamente quando ti disconnetti di nuovo.

### Aggiungere le tue esportazioni shell, funzioni e alias personali

FlakeOS viene fornito con un sacco di alias ergonomici e funzioni utili, ma è molto comune voler aggiungere i tuoi. Aggiungi alias, funzioni ed esportazioni in `~/.bashrc`. Questo file non verrà sovrascritto dagli aggiornamenti. Se vuoi cambiare uno qualsiasi dei valori predefiniti di FlakeOS, puoi farlo in sicurezza anche qui.

### Impostare variabili d'ambiente per il desktop

Le variabili che tutto il desktop dovrebbe vedere, incluse le app grafiche, appartengono ai file in `~/.config/uwsm/env.d/`. L'helper di sessione di FlakeOS legge questi file Bash prima di avviare Hyprland. Tieni aperto un terminale funzionante mentre li modifichi. Per disabilitare un override, spostalo fuori da `env.d`. Vedi [recupero dell'accesso](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) se una modifica impedisce l'accesso.

### Aggiungere le tue voci di menu

Il menu FlakeOS (`Super + Space`) può essere esteso con le tue righe modificando `~/.config/flakeos/extensions/flakeos-menu.jsonc`. Le voci sono identificate da un id con punti, e l'id è ciò che le posiziona nell'albero, quindi `personal` appare nel menu principale e `personal.notes` appare al suo interno:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"flakeos-launch-editor ~/notes"},
```

Riutilizza un id esistente e sostituisci quella riga invece di aggiungerne una nuova. Il file viene fornito con tutti i campi disponibili documentati come commenti.

### Eseguire script sugli eventi di sistema

FlakeOS attiva hook in una manciata di momenti, e puoi agganciarvi i tuoi script. Vivono in `~/.config/flakeos/hooks/<event>.d/`, una directory per evento, e ogni file lì dentro che non finisce in `.sample` viene eseguito con bash, come il tuo utente, quando l'evento accade:

| Evento | Quando viene eseguito |
| ----- | ------------ |
| `post-boot` | Subito dopo l'avvio del desktop |
| `post-update` | Verso la fine di `flakeos update`, dopo pacchetti, migrazioni e riavvii dei servizi, prima che gli strumenti mise vengano aggiornati |
| `pre-refresh-pacman` | Dopo che `flakeos refresh pacman` risincronizza la configurazione dei pacchetti, prima che aggiorni i pacchetti; un cambio di canale lo esegue durante lo stesso passaggio di refresh |
| `theme-set` | Dopo un cambio di tema (nome del tema in `$1`) |
| `font-set` | Dopo un cambio di font (nome del font in `$1`) |
| `battery-low` | Quando la batteria è scarica (percentuale in `$1`) |

Ognuna di queste directory contiene già un file `.sample` che mostra la forma di un hook. Togli `.sample` dal nome per metterlo al lavoro. Per installare uno script che hai scritto altrove, usa `flakeos hook install post-boot ~/my-hook`, che lo copia dentro e lo rende eseguibile.

Due note per gli hook dei pacchetti:

- `pre-refresh-pacman` è dove appartengono i repository personalizzati o le righe `IgnorePkg`, poiché viene eseguito prima della transazione dei pacchetti.
- Un hook che usa `sudo` non chiederà di nuovo la tua password: `post-update` viene eseguito mentre l'autorizzazione sudo di `flakeos update` è ancora fresca, e `pre-refresh-pacman` viene eseguito subito dopo che `flakeos refresh pacman` ha usato sudo stesso.

### Mettere le mani su FlakeOS stesso

Guarda, questo è il tuo computer. Puoi farci quello che vuoi. Ma se insisti a cambiare i file interni di FlakeOS, non modificare `/usr/share/flakeos`. Passa invece al canale dev tramite _Update > Channel > Dev_. Questo collega FlakeOS a un checkout git del codice sorgente in `~/flakeos`, che sei libero di cambiare a tuo piacimento. Non c'è proprio nessuno qui a dirti cosa devi fare!
