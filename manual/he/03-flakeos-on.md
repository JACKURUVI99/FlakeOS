# חומרה נתמכת ומכונות וירטואליות

במחשב PC עם מעבד Intel או AMD, מתקינים את FlakeOS עם ה-x86 ISO כמתואר ב[התקנת FlakeOS](02-getting-started.md). פרק זה מכסה את כל השאר: מכונות ה-ARM ומחשבי ה-Mac שבהם FlakeOS תומכת, איך לנסות אותה במכונה וירטואלית, והפרויקטים של הקהילה שלוקחים אותה הלאה.

## מכונות נתמכות

| מכונה | איך מתקינים | הערות |
| --- | --- | --- |
| מחשבי Apple Silicon Mac (M1, M2, M3 ו-MacBook Neo) | מתוך macOS, לצד macOS | ראו [FlakeOS עבור Apple Silicon](05-mac-support.md#flakeos-for-apple-silicon) |
| מחשבי Intel Mac | x86 ISO | מחליף את macOS. ראו [מחשבי Intel Mac](05-mac-support.md#intel-macs) |
| מחשבים ניידים NVIDIA RTX Spark | ARM ISO | ראו [להלן](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ARM ISO | ראו [להלן](#nvidia-dgx-spark) |
| מחשבים ניידים Snapdragon | Snapdragon ISO | ראו [להלן](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth ותצוגות עד 1440p |

### מחשבים ניידים NVIDIA RTX Spark

ה-ASUS ProArt P14 וה-Dell XPS 16 Creator Edition נתמכים באופן מלא. התקינו עם ה-ARM ISO, כמתואר ב[התקנת FlakeOS](02-getting-started.md).

עדכנו תחילה את הקושחה של המחשב הנייד: בקושחת טרום-השקה, ה-GPU של NVIDIA אינו יכול להתחיל, ושולחן העבודה מצויר על ידי המעבד במקום זאת.

### NVIDIA DGX Spark

ה-DGX Spark מריץ את שולחן העבודה המלא של FlakeOS, כך שהוא יכול להיות המחשב היומיומי שלכם וגם קופסה עבור [מודלים מקומיים](32-ai.md#local-models). התקינו עם ה-ARM ISO. השהיה ותרדמת כבויות במכונה זו, ראו [חשמל, שינה ותרדמת](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### מחשבים ניידים Snapdragon

התקינו עם ה-Snapdragon ISO. FlakeOS מתקינה את קושחת הקול, הסוללה והגרפיקה עבור הדגם שלכם, כך שהיא עובדת אפילו על מכונה שמעולם לא היה עליה Windows.

| עד כמה טוב | דגמים |
| --- | --- |
| התמיכה הטובה ביותר | ASUS Zenbook A14 ו-Zenbook A16 |
| ממש מאחוריהם | Lenovo Yoga Slim 7x |
| גם עובדים | ASUS Zenbook 14, Vivobook S 15 ו-S 16 ו-ProArt PZ13; Lenovo IdeaPad Slim 5x ו-IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8 ו-Surface Pro 11; HP OmniBook X 14 ו-OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

למידע נוסף, ראו [Are We ARM Yet?](https://arewearmyet.com/).

### Raspberry Pi 4

ה-Raspberry Pi 4 Model B מריץ את FlakeOS מה-ARM ISO, עם Bluetooth ותצוגות עד 1440p.

## מכונות וירטואליות

מכונה וירטואלית (VM) מאפשרת לכם לנסות את FlakeOS בתוך מערכת ההפעלה שאתם כבר מריצים, מבלי להתקין דבר על הדיסק שלכם.

| היכן | איך |
| --- | --- |
| Apple Silicon Mac | [Try FlakeOS](https://github.com/omacom/try-flakeos) מריץ את FlakeOS במכונה וירטואלית בכל Apple Silicon Mac עם macOS 15 או חדש יותר, בלי שום דבר לחלק למחיצות או להתקין לצד macOS |
| VirtualBox | [אפשר להריץ את FlakeOS גם בתוך זה](https://github.com/omacom/flakeos/discussions/176), אבל הביצועים כנראה לא יהיו מעולים |
| VMware Workstation על Windows 11 | [גם FlakeOS הותקנה בתוך זה](https://github.com/omacom/flakeos/discussions/572) |

אפשר גם לנסות את FlakeOS על PC אמיתי מבלי להתקין אותה: לחצו על `Space` במסך הפתיחה של תוכנית ההתקנה, כמתואר ב[התקנת FlakeOS](02-getting-started.md).

## פרויקטים של הקהילה

אלה נוצרו על ידי חברי הקהילה, לא על ידי FlakeOS עצמה.

### Steam Deck

ה-Steam Deck רץ על Arch, מה שאומר שאפשר להריץ את FlakeOS על ה-Steam Deck שלכם. ל-Altynbek Orumbayev יש [סקריפט התקנה מלא והסבר איך לעשות את זה](https://github.com/aorumbayev/deckarchy). כמה מגניב זה!

### NixOS

FlakeOS היא באמת Arch + Hyprland, אבל Henry Sipp [הסב את תמצית ההתקנה ל-NixOS](https://github.com/henrysipp/flakeos-nix). אז אם הפכתם ל-nix-pilled, הנה נקודת התחלה טובה. ייתכן שהיא תישאר מעודכנת עם השינויים האחרונים של FlakeOS וייתכן שלא, אבל היא די מגניבה בכל זאת!

## משהו אחר!

אם אתם מנסים להריץ את FlakeOS על תצורה שאינה מכוסה כאן, הצטרפו לערוץ #flakeos-on-other ב[Discord של הקהילה](https://discord.gg/tXFUdasqhY).
