# Shell Plaginlari

FlakeOS ish stolida ko'radigan deyarli hamma narsa plagin: yuqori panel va undagi har bir vidjet, undan tushadigan panellar, emojilarni tanlash vositasi va bufer almashinuvi menejeri kabi to'liq ekran qoplamalari, FlakeOS menyusining o'zi, qulflash ekrani va batareyangizni kuzatadigan hamda tunda ekraningizni isitadigan fon xizmatlari. Ularning barchasi Quickshell asosida yaratilgan `flakeos-shell` nomli bitta uzoq ishlaydigan dastur ichida ishlaydi.

Bu siz uchun muhim, chunki bu ish stolining qismlarini o'chirib qo'yishingiz, ularni almashtirishingiz, boshqa odamlar yaratganlarini qo'shishingiz yoki o'zingiznikini yozishingiz mumkin, FlakeOS manba kodining bironta ham satriga tegmasdan.

Ularning ikki turi bor:

- **O'rnatilgan plaginlar** FlakeOS bilan birga keladi va `$FLAKEOS_PATH/shell/plugins/` ichida joylashadi. Ularning id larining barchasi `flakeos.` bilan boshlanadi, masalan `flakeos.clock`, `flakeos.network` va `flakeos.notifications`. Bu prefiks zaxira qilingan, shuning uchun boshqa hech kimning plagini uni da'vo qila olmaydi.
- **Tashqi plaginlar** — o'zingiz qo'shadigan har qanday narsa, o'z tajribalaringiz yoki internetdan topgan narsangiz. Ular `~/.config/flakeos/plugins/` ichida joylashadi va o'rnatilganlariga qaraganda shell ga nisbatan cheklanganroq ko'rinishga ega bo'ladi.

## Sizda nimalar borligini ko'rish

```
flakeos plugin list
```

Bu har bir plaginni uning id si, yoqilgan yoki yoqilmaganligi, o'rnatilganmi yoki tashqi ekanligi, uning turlari va ko'rinadigan nomi bilan chop etadi. Agar uni boshqa biror narsaga uzatayotgan bo'lsangiz, `--json` qo'shing.

## Ularni yoqish va o'chirish

FlakeOS menyusidagi _Setup > Plugins_ dan foydalaning (`Super + Space`), unda Enable, Disable, Add, Clone va Remove bor, ularning har birida faqat o'sha amal uchun mantiqiy bo'lgan plaginlarni taklif qiladigan tanlovchi mavjud. Yoki terminaldan:

```
flakeos plugin enable flakeos.tailscale
flakeos plugin disable flakeos.weather
```

Panelning o'zi ham o'chirib bo'lmaydigan holatga ega bo'lmagan plagin. Har doim aynan bitta panel bo'ladi, shuning uchun uni boshqasini yoqish orqali almashtirasiz. Vidjetlar panelda qayerda joylashishi [yuqori panel](09-the-top-bar.md) da yoritilgan.

## Boshqa birov yaratgan plaginni qo'shish

[plugins.flakeos.org](https://plugins.flakeos.org) dan boshlang, FlakeOS shell plaginlari uchun bozor. Tashqi plagin — bu ildizida `manifest.json` bo'lgan shunchaki git repo, shuning uchun siz uni uning URL manzili bilan qo'shasiz, _Setup > Plugins > Add Plugin_ dan yoki terminaldan:

```
flakeos plugin add https://github.com/acme/flakeos-weather.git --enable
```

U biror narsa qilishdan oldin sizga URL manzilini ko'rsatadi va tasdiqlashingizni so'raydi. Buni jiddiy qabul qiling: plagin — bu ish stolingiz ichida ishlaydigan, qum qutiga solinmagan kod bo'lib, foydalanuvchi hisobingiz yeta oladigan hamma narsaga yeta oladi. FlakeOS o'zining autentifikatsiya xizmatlarini tashqi plagin yeta olmaydigan qilib saqlaydi, ammo bu yagona devor. Faqat ishga tushirishga tayyor bo'lgan repolarni qo'shing va ularni yoqishdan oldin o'qib chiqing.

Plagin qo'shish faqat fayllarni nusxalaydi. U reponi yuklab oladi, uning yaroqli plagin ekanligini tekshiradi, agar boshqa plagin allaqachon o'sha id ni da'vo qilgan bo'lsa rad etadi va uni `~/.config/flakeos/plugins/<id>/` ichiga ko'chiradi. U hech qachon plagindan biror narsa ishga tushirmaydi, hech qachon o'rnatish hukini bajarmaydi va hech qachon sudo so'ramaydi. `--enable` siz u hozir yoqilishini xohlaysizmi, deb so'raydi va siz avval kodni o'qib chiqish uchun yo'q deyishingiz mumkin.

Panel vidjeti qayerda turishini aytish uchun unga joylashuv bering: `--section tray`, `--index 2` yoki boshqa vidjetga nisbatan `--before`/`--after`. Bu uni o'sha yerda, so'ramasdan yoqadi.

### Yangilash

```
flakeos plugin update acme.weather
flakeos plugin update
```

id siz u git orqali qo'shgan har bir plaginni yangilaydi. Uni qo'llashdan oldin sizga diff ni ko'rsatadi, agar sizda u tez oldinga siljita olmaydigan mahalliy o'zgarishlar bo'lsa yangilashni rad etadi va yangi versiya tekshiruvdan o'ta olmasa orqaga qaytaradi.

### Olib tashlash

```
flakeos plugin remove acme.weather
```

Olib tashlash avval plaginni o'chiradi, keyin agar u git dan kelgan bo'lsa, uni o'chirib tashlaydi (repo hamon onlayn), agar u simvolik havola bo'lsa, uning bog'lanishini uzadi. Git reposi bo'lmagan qo'lda yaratilgan plagin papkasi to'g'ridan-to'g'ri o'chirib tashlanmasdan, plaginlar katalogi ichidagi vaqt belgisi qo'yilgan zaxira nusxaga ko'chiriladi.

## O'zgartirish uchun o'rnatilgan plaginni klonlash

Bu mening eng sevimli qismim. Agar o'rnatilgan vidjet o'zini qanday tutishini o'zgartirmoqchi bo'lsangiz, `$FLAKEOS_PATH` ostidagi fayllarni tahrirlamang. Ular paketga tegishli va keyingi yangilanish ularning ustiga yozib yuboradi. Buning o'rniga uni klonlang:

```
flakeos plugin clone flakeos.clock
```

Bu butun plaginni `~/.config/flakeos/plugins/dhh.clock` ichiga nusxalaydi (mening emas, sizning foydalanuvchi nomingiz), uning nomini "My Clock" ga o'zgartiradi, uni yoqadi va shell ni o'rnatilganidan sizning nusxangizga o'tkazadi, mavjud panel vidjetining pozitsiyasi va sozlamalarini saqlab qoladi. Yangi katalogni `$EDITOR` ingizda darhol ochish uchun `--edit` qo'shing, menyuning _Setup > Plugins > Clone Plugin_ i siz uchun shuni qiladi.

Foydalanuvchi nomi prefiksi kloningiz id sini sizniki qilib saqlaydi, shuning uchun uni ulashish boshqa hech kimnikiga to'qnash kelmaydi. `flakeos.clock` ga ishora qilgan barcha narsa sizning kloningizga yo'naltiriladi, shuning uchun boshqa hech narsani yangilash kerak emas. Va agar siz uni buzib qo'ysangiz, `flakeos plugin remove dhh.clock` o'rnatilganini qaytaradi.

`~/.config/flakeos/plugins/` ostidagi istalgan joyga faylni saqlash plaginni avtomatik ravishda qayta yuklaydi, shuning uchun tahrirlagichni ochiq qoldirib, o'zgarishlaringiz qo'llanishini kuzatishingiz mumkin.

## O'zingiznikini yozish

Plagin — bu `manifest.json` va bir qancha QML, Quickshell interfeyslari yoziladigan til, bo'lgan katalog. Manifest `schemaVersion: 1`, `id`, `name`, `version`, bir yoki bir nechta `kinds` va har bir tur uchun QML faylga ishora qiladigan `entryPoints` obyektini e'lon qiladi:

| Tur | Bu nima |
|------|------------|
| `bar-widget` | Faol panel biror bo'limga tashlay oladigan komponent |
| `panel` | Doimiy yoki chaqiriladigan suzuvchi oyna |
| `overlay` | To'liq ekran qoplama |
| `menu` | Chaqiriladigan menyu yuzasi |
| `service` | UI si bo'lmagan, interfeysiz yagona nusxa |
| `bar` | O'rnatilganini almashtiradigan to'liq panel |

Plagin bir vaqtning o'zida bir nechta turni e'lon qilishi mumkin: media plagini ham `service`, ham `bar-widget` dir. Panel vidjetlari ko'rinadigan nom, kategoriya, ixtiyoriy `defaultSection` va panelda bittadan ortiq bo'lishi mantiqiymi yoki yo'qligini aytadigan `allowMultiple` bilan qo'shimcha `barWidget` blokini oladi. Ko'p vidjetlar uni `false` qilib belgilaydi; oraliq ajratuvchilar va indikatorlar uni `true` qilib belgilaydi.

Biror narsa nashr etishdan oldin uni tekshiring:

```
flakeos plugin validate ./my-plugin
```

Bu shell yuklanish vaqtida bajaradigan xuddi o'sha tekshiruvlarni bajaradi: sxema versiyasi, majburiy maydonlar, zaxira qilinmagan id, xavfsiz nisbiy yo'llar bo'lgan va haqiqatan ham mavjud bo'lgan kirish nuqtalari, siz da'vo qilgan har bir tur uchun kirish nuqtasi va papka ichida hech qayerda simvolik havolalar yo'qligi.

Plagin ishlab chiqish uchun [shell ma'lumotnomasi](https://github.com/omacom/flakeos/blob/quattro/docs/flakeos-shell.md) va [birinchi tomon plaginlar katalogi](https://github.com/omacom/flakeos/blob/quattro/shell/plugins/README.md) ga qarang.

### Tashqi plaginlar nimalar qila oladi va nimalar qila olmaydi

- Tashqi plagin autentifikatsiya xizmatlariga to'g'ridan-to'g'ri kira olmasdan, o'z xizmatiga va hayot sikliga chegaralangan interfeysni oladi. Vizual plaginlar hamon shell ning QML sahnasini ulashadi va barcha plagin kodi foydalanuvchi hisobingiz yeta oladigan hamma narsa bilan ishlaydi.
- O'rnatilgan plagin kloni faqat asl nusxaga kerak bo'lgan konfiguratsiya va UI chaqiriqlarini saqlaydi.
- Almashtiruvchi panel o'rnatilgan vidjetlarni ko'rsatishi mumkin, ammo o'z fon xizmatiga bog'liq tashqi vidjet u yerda kamaygan funksionallikka ega bo'lishi mumkin, chunki panelga boshqa plaginning jonli xizmatini so'rashga ruxsat berilmaydi. Agar bunday vidjetga hamroh xizmati kerak bo'lsa, o'rnatilgan `flakeos.bar` ga qayting.

### Yoqilgan holat qanday saqlanadi

Yoqilgan holat `~/.config/flakeos/shell.json` ichida yashaydi. Tashqi plagin aynan uning id si o'sha faylning biror joyida paydo bo'lganda yoqilgan bo'ladi: panel joylashuvi yozuvi sifatida, `plugins[]` dagi yozuv sifatida yoki `bar.id` sifatida. Panel vidjetlari bo'lmagan o'rnatilgan plaginlar buning aksicha: ular sukut bo'yicha yoqilgan bo'ladi va faqat `disabledPlugins[]` da ro'yxatga olingandagina o'chadi.

## O'zingiznikini dunyo bilan ulashish

O'zingizga yoqqan biror narsa yaratganingizdan so'ng, uni ommaviy git repoga joylashtiring. Tarqatish mexanizmining butunlay o'zi shu: har kim keyin sizning URL manzilingizga qarshi `flakeos plugin add` ni ishga tushirishi va uni soniyalarda ishlatishi mumkin.

Odamlar uni haqiqatan ham topishiga yordam berish uchun uni [plugins.flakeos.org](https://plugins.flakeos.org) da ro'yxatga oling. Bu, shuningdek, yozmoqchi bo'lgan vidjetingizni kimdir allaqachon yaratganmi yoki yo'qmi, deb o'ylayotganingizda qaraydigan birinchi joy hamdir. Boshlashdan oldin uni ko'rib chiqing!
