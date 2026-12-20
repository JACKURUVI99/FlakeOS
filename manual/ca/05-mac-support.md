# Suport per a Mac

FlakeOS funciona en els dos tipus de Mac, però les dues instal·lacions tenen poc en comú:

- **[Mac amb Apple Silicon](#flakeos-for-apple-silicon)** (M1, M2, M3 i el MacBook Neo) s'instal·len des de macOS, i FlakeOS conviu amb macOS.
- **[Mac amb Intel](#intel-macs)** s'instal·len des d'una memòria USB com un PC, i FlakeOS substitueix macOS.

T'has assabentat d'FlakeOS Mac? Ves a [Si véns d'FlakeOS Mac](#coming-from-flakeos-mac).

## FlakeOS per a Apple Silicon

FlakeOS per a Apple Silicon és una solució oficial d'Omacom. S'instal·la al costat de macOS, i tries entre l'un i l'altre quan el Mac s'engega.

Funciona en aquests Mac:

| Mac | Xips |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

Els Mac amb M4 i posteriors encara no són compatibles. La compatibilitat amb M4 s'està provant al canal edge i serà la següent. L'instal·lador comprova el teu Mac abans de canviar res.

En qualsevol Mac amb Apple Silicon, inclosos els M4 i posteriors, pots executar FlakeOS en una màquina virtual amb [Try FlakeOS](https://github.com/omacom/try-flakeos).

### Què necessites

- macOS 15 Sequoia o posterior, i un compte d'administrador
- Espai lliure al disc per a FlakeOS. L'instal·lador en suggereix una mida i et deixa canviar-la.
- Una còpia de seguretat del teu Mac, corrent i una connexió a internet. La instal·lació descarrega diversos gigabytes.

### Instal·lació

S'instal·la des de macOS. macOS es queda al disc i no cal cap unitat USB.

1. Aconsegueix l'instal·lador d'FlakeOS. O bé instal·la'l amb [Homebrew](https://brew.sh):

   ```sh
   brew install omacom/mac/flakeos
   ```

   O bé descarrega'l d'[flakeos.org](https://flakeos.org/#install) i obre'l.

2. Executa l'instal·lador. Comprova el teu Mac, et mostra el pla i fa lloc a FlakeOS reduint la partició de macOS.
3. Quan acabi la primera fase, acaba la configuració a macOS Recovery, tal com et guia l'instal·lador: apaga, mantén premut el botó d'engegada fins que aparegui "Loading startup options", tria FlakeOS i segueix els passos.
4. Al primer arrencada, tria la contrasenya que xifra el disc d'FlakeOS. No hi ha cap clau de recuperació: si oblidis la contrasenya, els teus fitxers d'FlakeOS no es podran recuperar.

### Com canviar entre FlakeOS i macOS

Apaga i, després, mantén premut el botó d'engegada fins que apareguin les opcions d'arrencada i tria'n una.

### Coses que cal saber

- Als MacBook amb M1 i M2, desperta'l de la suspensió obrint la tapa o prement el botó d'engegada.
- Les instal·lacions noves comencen al [channel](47-updates.md#four-channels) edge. Hi ha un canal estable com a qualsevol altra màquina amb FlakeOS: canvia'l a _Update > Channel_ al menú d'FlakeOS.
- La hibernació i Secure Boot no estan disponibles als Mac amb Apple Silicon.
- Preguntes o problemes: pregunta al [Discord](https://discord.gg/tXFUdasqhY).

El [README de l'instal·lador](https://github.com/omacom/flakeos-mac-installer#readme) cobreix els canals de llançament, l'actualització de l'instal·lador i l'eliminació d'FlakeOS.

## Mac amb Intel

En una prova senzilla, un MacBook Pro del 2019 va guanyar un 36% de rendiment només instal·lant-hi FlakeOS.

![La mateixa suite de proves acabant en 396 segons a macOS i en 253 segons a FlakeOS](images/macbook-flakeos.webp)

En un Mac amb Intel, FlakeOS ha de ser l'**únic** sistema operatiu instal·lat. Durant la instal·lació, la unitat s'esborra i macOS ja no es podrà arrencar. Si vols, encara podràs restaurar macOS més tard mitjançant Internet Recovery.

### Instal·lació en un Mac amb Intel

Llegeix primer [Com instal·lar FlakeOS](02-getting-started.md) i tingues a punt la memòria USB amb la ISO x86. Després hi ha dues parts específiques del Mac: deixar que el Mac arrenqui des de l'USB i arrencar des de la memòria.

#### 1. Desactiva Secure Boot

Secure Boot d'Apple ha d'estar desactivat per arrencar tant la memòria USB com el mateix FlakeOS:

1. Apaga el Mac.
2. Engega'l i _immediatament_ mantén premut `Cmd + R` fins que vegis aparèixer la pantalla de càrrega.
3. Selecciona el teu usuari i introdueix la contrasenya si se't demana.
4. Un cop a la pantalla de recuperació, tria _Utilities > Startup Security Utility_ a la barra de menús.
5. Introdueix la contrasenya quan se't demani per autenticar-te.
6. Tria **No Security** entre les opcions de Secure Boot.
7. Tria **Allow booting from external or removable media** entre les opcions d'External Boot.

#### 2. Inicia la instal·lació

1. Insereix la memòria USB.
2. Reinicia el Mac i _immediatament_ mantén premut `Option` fins que vegis una pantalla amb els dispositius d'arrencada.
3. Selecciona el dispositiu EFI Boot taronja.
4. Continua amb la [instal·lació com de costum](02-getting-started.md).

L'instal·lador detecta el maquinari del Mac i aplica automàticament les correccions necessàries:

- Els controladors i el microprogramari Wi-Fi de Broadcom.
- El controlador de la càmera FaceTime HD a les màquines amb un Broadcom 1570. El seu microprogramari es descarrega d'Apple un cop el Mac està en línia, ja que l'instal·lador funciona sense connexió.
- El controlador de teclat SPI als models de MacBook que el necessiten, i una correcció de la suspensió NVMe per a aquests mateixos models.

### Quins Mac amb Intel funcionen, i com de bé

El que funciona depèn sobretot de quin xip de seguretat d'Apple té el Mac.

| Mac | Model | Xip | Què cal esperar |
| --- | --- | --- | --- |
| MacBook Pro de 13 polzades (2016, dos ports Thunderbolt 3) | A1706 | T1 | La Touch Bar i el so no funcionen |
| MacBook Pro de 13 polzades (2016, quatre ports Thunderbolt 3) | A1708 | T1 | La Touch Bar i el so no funcionen |
| MacBook Pro de 15 polzades (2016) | A1707 | T1 | La Touch Bar i el so no funcionen |
| iMac (Retina 5K, 27 polzades, 2017) | A1419 | Cap | Vegeu [més avall](#imac-retina-5k-2017) |
| iMac Pro (2017) | A1862 | T2 | Es configura automàticament |
| MacBook Pro de 13 polzades (2018, quatre ports Thunderbolt 3) | A1989 | T2 | Es configura automàticament |
| MacBook Pro de 15 polzades (2018) | A1990 | T2 | Es configura automàticament |
| MacBook Air (Retina, 13 polzades, 2018) | A1932 | T2 | Es configura automàticament |
| Mac mini (2018) | A1998 | T2 | Es configura automàticament |
| MacBook Pro de 13 polzades (2019, dos ports Thunderbolt 3) | A2159 | T2 | Es configura automàticament |
| MacBook Pro de 13 polzades (2019, quatre ports Thunderbolt 3) | A2178 | T2 | Es configura automàticament |
| MacBook Pro de 15 polzades (2019) | A1990 | T2 | Es configura automàticament |
| iMac (Retina 5K, 27 polzades, 2020) | A2115 (iMac20,1 i iMac20,2) | T2 | Es configura automàticament |
| MacBook Pro de 13 polzades (2020, dos ports Thunderbolt 3) | A2265 | T2 | Es configura automàticament |
| MacBook Pro de 15 polzades (2020) | A1990 | T2 | Es configura automàticament |

El xip T1 només es va fer servir als models de MacBook Pro amb Touch Bar de primera generació, de finals del 2016. El xip T2 va arribar el 2017 i va durar fins al pas a Apple Silicon el 2020.

Als models amb T2, l'instal·lador configura automàticament el nucli `linux-t2` apedaçat, la configuració d'àudio del T2, el microprogramari Wi-Fi/Bluetooth Broadcom d'Apple i el control del ventilador mitjançant `t2fanrd`. La Touch Bar funciona amb el suport integrat del nucli a l'estil Boot Camp.

La comunitat treballa constantment en les mancances que queden, així que si alguna et suposa un problema, entra a #flakeos-on-other al [Discord](https://discord.gg/tXFUdasqhY) i mira si hi ha una correcció actualitzada.

#### iMac Retina 5K (2017)

L'iMac de 27 polzades del 2017 no té xip T2, així que l'instal·lador el configura com la resta de Mac amb Intel. Té aquests problemes coneguts:

- La pantalla no funciona a la seva resolució nativa de 5120×2880: el panell té dues tessel·les i el controlador de sèrie només n'encén una.
- El so no funciona.
- El control de la brillantor no té cap efecte.
- La suspensió penja la màquina, i només s'hi recupera apagant-la i tornant-la a engegar.

Un apedaçador de la comunitat per a aquest model corregeix la pantalla, el so i la brillantor: [flakeos-imac18-3](https://github.com/ahmadtv/flakeos-imac18-3).

### La càmera FaceTime HD

Dues coses que cal saber sobre la càmera integrada dels Mac amb Intel:

**Només funciona un cop el Mac ha estat en línia.** El microprogramari de la càmera es descarrega d'Apple. La descàrrega comença a l'arrencada i es torna a provar cada 15 minuts mentre el problema sigui la xarxa; si el fitxer d'Apple ha canviat, s'atura i espera una actualització d'FlakeOS. Si la càmera no apareix:

| Ordre | Què fa |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | Diu per què ha fallat la descàrrega |
| `sudo systemctl restart facetimehd-firmware-fetcher` | Torna a provar la descàrrega |

Si la descàrrega ha acabat però la càmera encara no hi és, reinicia per carregar el controlador.

**Tanca les aplicacions de càmera abans d'hibernar.** El controlador de la càmera penja la màquina si està carregat quan el Mac hiberna, així que FlakeOS el descarrega primer, i no es pot descarregar mentre una aplicació tingui la càmera oberta. En aquest cas, la hibernació es cancel·la amb una notificació que anomena l'aplicació: tanca-la i torna a hibernar. Això inclou la hibernació automàtica amb la bateria crítica, i la suspensió seguida d'hibernació, que es rebutja abans que se suspengui. La suspensió normal la rebutja el mateix controlador mentre la càmera està oberta, sense cap notificació.

## Si véns d'FlakeOS Mac

FlakeOS Mac, l'antic FlakeOS per als Mac amb Apple Silicon, ara forma part d'FlakeOS per a Apple Silicon, i tots els Mac que l'executaven són compatibles. La teva instal·lació actual continua funcionant i els seus paquets del sistema encara s'actualitzen, però ja no rep cap més actualització d'FlakeOS.

No hi ha cap data límit ni cap actualització sobre la marxa: fas una còpia de seguretat, elimines la instal·lació antiga, instal·les de nou i restaures. Els passos del 2 al 5 es fan a macOS, així que obre aquesta pàgina al telèfon abans de reiniciar.

1. **Fes una còpia de seguretat des d'FlakeOS, fora del Mac.** Eliminar la instal·lació antiga l'esborra, i macOS no pot llegir el disc d'FlakeOS. Copia la teva carpeta d'inici a una unitat externa o a un altre ordinador, incloent-hi les claus SSH i GPG, els perfils del navegador i la feina sense enviar. Desa la llista de paquets amb `pacman -Qqe > ~/packages.txt`. Fes també una còpia de seguretat de macOS, ja que tant eliminar com instal·lar en redimensionen el disc.
2. **Engega el Mac a macOS.** Apaga, mantén premut el botó d'engegada fins que apareguin les opcions d'arrencada i tria macOS.
3. **Instal·la l'instal·lador d'FlakeOS** tal com es mostra a [Instal·lació](#installing).
4. **Elimina la instal·lació antiga.** Obre l'instal·lador d'FlakeOS i tria _Installation > Remove FlakeOS_. Et mostra què esborrarà i retorna l'espai a macOS. Si no reconeix la teva instal·lació, s'atura sense canviar el disc. Demana ajuda al [Discord](https://discord.gg/tXFUdasqhY) en lloc d'esborrar les particions a mà, que podria esborrar macOS.
5. **Instal·la FlakeOS per a Apple Silicon** amb l'instal·lador.
6. **Restaura els teus fitxers.** Recupera la configuració a poc a poc en lloc de copiar tot `~/.config` per sobre dels valors predeterminats nous, ja que la configuració antiga els pot sobreescriure.
