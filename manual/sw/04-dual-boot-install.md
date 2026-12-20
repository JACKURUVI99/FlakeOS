# Uanzishaji Mbili pamoja na Windows

Unaweza kusakinisha FlakeOS kando ya Windows (au OS nyingine) kwenye diski moja, na kuchagua kati yake wakati kompyuta inapoanza. FlakeOS inahitaji tu nafasi ambayo haijatengwa, ambayo unaitengeneza kwa kupunguza Windows. Upande wa FlakeOS umesimbwa kwa njia fiche sawa kabisa na usakinishaji wa diski nzima, kwa kutumia LUKS, usimbaji fiche wa kawaida wa diski wa Linux.

Jambo lote ni hatua nne:

1. Zima [BitLocker](#bitlocker) kwenye Windows, ikiwa imewashwa.
2. [Tengeneza nafasi](#making-space-on-windows) kwa kupunguza kizigeu cha Windows.
3. [Sakinisha FlakeOS](#installing-flakeos) kwenye nafasi wazi.
4. [Chagua OS yako](#choosing-your-os-at-boot) wakati wa kuwasha.

Hifadhi nakala ya chochote ambacho huwezi kumudu kupoteza kabla ya kuanza. Kubadilisha ukubwa wa vizigeu ni jambo la kawaida, lakini bado ni upasuaji kwenye diski yako.

## BitLocker

BitLocker ni usimbaji fiche wa diski wa Windows, na kisakinishi cha FlakeOS husimama ikiwa diski bado inautumia. Kwa hiyo izime kwanza:

1. Kwenye Windows, zima BitLocker kwa kila diski kwenye diski hiyo katika **Control Panel > BitLocker Drive Encryption**, au zima **Settings > Privacy & security > Device encryption**.
2. Subiri hadi imalize kusimbua kabla ya kupunguza ujazo.

Kusitisha BitLocker hakutoshi hapa. (Kusitisha ndiko unakofanya kabla ya [kusanidi Secure Boot](49-security.md#windows-and-bitlocker), ambayo ni kazi tofauti.)

![Mipangilio ya Windows huku Device encryption imezimwa](images/dual-boot-7.webp)

## Kutengeneza Nafasi kwenye Windows

1. Andika `disk management` kwenye menyu ya Start na uchague chaguo la **Create and format hard disk partitions**.

![Kutafuta "disk management" kwenye menyu ya kuanza ya Windows](images/dual-boot-1.webp)

2. Bofya kulia kizigeu cha Windows na uchague **Shrink Volume**.

![Kubofya kulia kizigeu cha C: katika Disk Management na kuchagua Shrink Volume](images/dual-boot-2.webp)

3. Ingiza kiasi ambacho ungependa kupunguza ujazo nacho. Hiki kitakuwa ukubwa wa usakinishaji wako wa FlakeOS ujao, ikiwa ni pamoja na kizigeu chake cha kuwasha.

![Kisanduku cha Shrink huku 51200 MB ikiwa imeingizwa kama kiasi cha kupunguza](images/dual-boot-3.webp)

Ukimaliza, unapaswa kuona kitu kama hiki, ambapo sehemu ya 50GB ndipo FlakeOS itasakinishwa katika mfano huu.

![Disk Management ikionyesha GB 50 za nafasi ambayo haijatengwa baada ya kizigeu cha C:](images/dual-boot-4.webp)

## Kusakinisha FlakeOS

Washa kifaa cha USB cha FlakeOS na upitie kisakinishi kama ilivyo katika [Kusakinisha FlakeOS](02-getting-started.md). Tofauti pekee huja baada ya kuchagua diski yako: unapewa chaguo la **Free space install**. Lichague ili kuzuia kisakinishi kisifute diski nzima.

![Kisakinishi huku "Free space install (alongside existing data)" imechaguliwa](images/dual-boot-5.webp)

Thibitisha kwamba kila kitu kinaonekana kizuri na usubiri usakinishaji umalizike kama kawaida.

![Kisakinishi kikiomba uthibitisho wa kusakinisha FlakeOS katika GB 50 za nafasi wazi](images/dual-boot-6.webp)

## Kuchagua OS Yako Wakati wa Kuwasha

Jinsi unavyochagua kati ya FlakeOS na Windows inategemea kipakiaji chako cha kuwasha, programu ndogo inayoanzisha mfumo wa uendeshaji. Endesha `flakeos boot backend` ili kuona ulicho nacho:

| Inachoandika | Jinsi ya kufikia Windows |
| --- | --- |
| `systemd-boot` | Windows hujitokeza yenyewe kwenye menyu ya kuwasha. Ikiwa menyu haionekani, shikilia `Space` wakati kompyuta inapoanza. Ikiwa Windows haijaorodheshwa, chagua Windows Boot Manager kutoka kwenye menyu ya kuwasha ya kompyuta yako mwenyewe badala yake. |
| `limine` | Endesha `limine-scan` ili kuongeza Windows kwenye menyu. Bonyeza kitufe chochote mara tu Limine inapoanza ili kufungua menyu. |

## Kuwasha Tena BitLocker

Ukiwasha BitLocker tena baadaye, anzisha Windows kutoka kwenye menyu ya kuwasha ya kompyuta yako mwenyewe badala ya ya FlakeOS. Ikianzishwa kutoka kwenye menyu ya FlakeOS, Windows huomba ufunguo wake wa kurejesha wa BitLocker.

Na ukisanidi Secure Boot baadaye, [sitisha BitLocker](49-security.md#windows-and-bitlocker) kabla ya kufanya hivyo.

## Kusakinisha Upya Windows

Ikiwa kompyuta hii ilikuja na Windows, ufunguo wake wa bidhaa umehifadhiwa katika programu dhibiti. Endesha `flakeos windows key` ili kuuchapisha, ili uweze kuamilisha Windows tena ikiwa utaisakinisha upya kwenye mashine hii.
