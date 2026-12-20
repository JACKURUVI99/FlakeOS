# Dubbelstart med Windows

Du kan installera FlakeOS bredvid Windows (eller ett annat operativsystem) på samma disk och välja mellan dem när datorn startar. FlakeOS behöver bara oallokerat utrymme, vilket du skapar genom att krympa Windows. FlakeOS-sidan krypteras precis som vid en installation på hela disken, med LUKS, standardkrypteringen för diskar i Linux.

Hela processen består av fyra steg:

1. Stäng av [BitLocker](#bitlocker) i Windows, om den är på.
2. [Skapa utrymme](#making-space-on-windows) genom att krympa Windows-partitionen.
3. [Installera FlakeOS](#installing-flakeos) i det lediga utrymmet.
4. [Välj operativsystem](#choosing-your-os-at-boot) vid start.

Säkerhetskopiera allt du inte har råd att förlora innan du börjar. Att ändra storlek på partitioner är rutin, men det är ändå kirurgi på din disk.

## BitLocker

BitLocker är Windows diskkryptering, och FlakeOS-installationsprogrammet stannar om disken fortfarande använder den. Så stäng av den först:

1. I Windows stänger du av BitLocker för varje enhet på den disken i **Control Panel > BitLocker Drive Encryption**, eller stänger av **Settings > Privacy & security > Device encryption**.
2. Vänta tills den har dekrypterat klart innan du krymper volymen.

Att pausa BitLocker räcker inte här. (Att pausa är vad du gör innan du [ställer in Secure Boot](49-security.md#windows-and-bitlocker), vilket är ett annat jobb.)

![Windows Settings med Device encryption avstängt](images/dual-boot-7.webp)

## Skapa utrymme i Windows

1. Skriv `disk management` i Start-menyn och välj alternativet **Create and format hard disk partitions**.

![Söker efter "disk management" i Windows startmeny](images/dual-boot-1.webp)

2. Högerklicka på Windows-partitionen och välj **Shrink Volume**.

![Högerklickar på C:-partitionen i Disk Management och väljer Shrink Volume](images/dual-boot-2.webp)

3. Ange hur mycket du vill krympa volymen med. Det blir storleken på din framtida FlakeOS-installation, inklusive dess startpartition.

![Dialogrutan Shrink med 51200 MB angivet som mängden att krympa](images/dual-boot-3.webp)

När du är klar bör du se något liknande detta, där avsnittet på 50GB är där FlakeOS kommer att installeras i det här exemplet.

![Disk Management som visar 50 GB oallokerat utrymme efter C:-partitionen](images/dual-boot-4.webp)

## Installera FlakeOS

Starta från FlakeOS-USB-minnet och gå igenom installationsprogrammet som i [Installera FlakeOS](02-getting-started.md). Den enda skillnaden kommer efter att du har valt din disk: du får alternativet **Free space install**. Välj det för att hindra installationsprogrammet från att radera hela disken.

![Installationsprogrammet med "Free space install (alongside existing data)" valt](images/dual-boot-5.webp)

Bekräfta att allt ser bra ut och vänta tills installationen är klar som vanligt.

![Installationsprogrammet som ber dig bekräfta installationen av FlakeOS i de 50 GB lediga utrymmet](images/dual-boot-6.webp)

## Välja operativsystem vid start

Hur du väljer mellan FlakeOS och Windows beror på din bootloader, det lilla program som startar operativsystemet. Kör `flakeos boot backend` för att se vilken du har:

| Den skriver ut | Så kommer du till Windows |
| --- | --- |
| `systemd-boot` | Windows dyker upp i startmenyn av sig själv. Om menyn inte visas håller du ned `Space` medan datorn startar. Om Windows inte finns med i listan väljer du i stället Windows Boot Manager från datorns egen startmeny. |
| `limine` | Kör `limine-scan` för att lägga till Windows i menyn. Tryck på valfri tangent så snart Limine startar för att öppna menyn. |

## Slå på BitLocker igen

Om du slår på BitLocker igen senare startar du Windows från datorns egen startmeny i stället för från FlakeOSs. Om Windows startas från FlakeOSs meny ber Windows om sin återställningsnyckel för BitLocker.

Och om du ställer in Secure Boot efteråt ska du [pausa BitLocker](49-security.md#windows-and-bitlocker) innan du gör det.

## Installera om Windows

Om den här datorn levererades med Windows finns dess produktnyckel lagrad i den fasta programvaran. Kör `flakeos windows key` för att skriva ut den, så att du kan aktivera Windows igen om du någonsin installerar om det på den här datorn.
