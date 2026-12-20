# Crua-earraí Tacaithe & Meaisíní Fíorúla

Ar ríomhaire le próiseálaí Intel nó AMD, suiteálann tú FlakeOS leis an ISO x86 mar a thuairiscítear in [FlakeOS a Shuiteáil](02-getting-started.md). Clúdaíonn an chaibidil seo gach rud eile: na meaisíní ARM agus na Macanna a dtacaíonn FlakeOS leo, conas é a thriail i meaisín fíorúil, agus na tionscadail phobail a thugann níos faide é.

## Meaisíní tacaithe

| Meaisín | Conas a shuiteáil | Nótaí |
| --- | --- | --- |
| Macanna Apple Silicon (M1, M2, M3, agus an MacBook Neo) | Ó macOS, in aice le macOS | Féach [FlakeOS do Apple Silicon](05-mac-support.md#flakeos-for-apple-silicon) |
| Macanna Intel | ISO x86 | Tagann sé in áit macOS. Féach [Macanna Intel](05-mac-support.md#intel-macs) |
| Ríomhairí glúine NVIDIA RTX Spark | ISO ARM | Féach [thíos](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | Féach [thíos](#nvidia-dgx-spark) |
| Ríomhairí glúine Snapdragon | ISO Snapdragon | Féach [thíos](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth agus taispeántais suas le 1440p |

### Ríomhairí glúine NVIDIA RTX Spark

Tacaítear go hiomlán leis an ASUS ProArt P14 agus leis an Dell XPS 16 Creator Edition. Suiteáil leis an ISO ARM é, mar atá in [FlakeOS a Shuiteáil](02-getting-started.md).

Nuashonraigh firmware an ríomhaire ghlúine ar dtús: ar firmware réamheisiúna ní féidir leis an NVIDIA GPU tosú, agus tarraingíonn an próiseálaí an deasc ina áit.

### NVIDIA DGX Spark

Ritheann an DGX Spark deasc iomlán FlakeOS, mar sin is féidir leis a bheith i do ríomhaire laethúil chomh maith le bosca do [mhúnlaí áitiúla](32-ai.md#local-models). Suiteáil leis an ISO ARM é. Tá fionraí agus codladh geimhridh múchta ar an meaisín seo, féach [cumhacht, codladh agus codladh geimhridh](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### Ríomhairí glúine Snapdragon

Suiteáil leis an ISO Snapdragon é. Suiteálann FlakeOS firmware fuaime, ceallra agus grafaicí do do mhúnla, mar sin oibríonn sé fiú ar mheaisín nár bhí Windows air riamh.

| Cé chomh maith | Múnlaí |
| --- | --- |
| An tacaíocht is fearr | ASUS Zenbook A14 agus Zenbook A16 |
| Díreach ina ndiaidh | Lenovo Yoga Slim 7x |
| Oibríonn siad freisin | ASUS Zenbook 14, Vivobook S 15 agus S 16, agus ProArt PZ13; Lenovo IdeaPad Slim 5x agus IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, agus Surface Pro 11; HP OmniBook X 14 agus OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

Féach [Are We ARM Yet?](https://arewearmyet.com/) le haghaidh tuilleadh eolais.

### Raspberry Pi 4

Ritheann an Raspberry Pi 4 Model B FlakeOS ón ISO ARM, le Bluetooth agus taispeántais suas le 1440p.

## Meaisíní fíorúla

Ligeann meaisín fíorúil (VM) duit FlakeOS a thriail taobh istigh den chóras oibriúcháin atá in úsáid agat cheana, gan aon rud a shuiteáil ar do dhiosca.

| Cá háit | Conas |
| --- | --- |
| Mac Apple Silicon | [Bain triail as FlakeOS](https://github.com/omacom/try-flakeos) a ritheann FlakeOS i meaisín fíorúil ar aon Mac Apple Silicon le macOS 15 nó níos nuaí, gan aon rud le deighilt ná le suiteáil taobh le macOS |
| VirtualBox | [Is féidir leat FlakeOS a rith taobh istigh de sin freisin](https://github.com/omacom/flakeos/discussions/176), ach is dócha nach mbeidh an fheidhmíocht iontach |
| VMware Workstation ar Windows 11 | [Cuireadh FlakeOS ar bun taobh istigh de sin freisin](https://github.com/omacom/flakeos/discussions/572) |

Is féidir leat FlakeOS a thriail ar fhíor-ríomhaire freisin gan é a shuiteáil: brúigh `Space` ar scáileán fáilte an tsuiteálaí, mar a thuairiscítear in [FlakeOS a Shuiteáil](02-getting-started.md).

## Tionscadail phobail

Baill den phobal a dhéanann iad seo, ní FlakeOS féin.

### Steam Deck

Ritheann an Steam Deck ar Arch, rud a chiallaíonn gur féidir leat FlakeOS a rith ar do Steam Deck. Tá [script iomlán socraithe agus míniú ar conas é a dhéanamh](https://github.com/aorumbayev/deckarchy) ag Altynbek Orumbayev. Nach iontach an rud é sin!

### NixOS

Is é FlakeOS i ndáiríre Arch + Hyprland, ach tá [croílár an tsocraithe aistrithe go NixOS](https://github.com/henrysipp/flakeos-nix) ag Henry Sipp. Mar sin má tá tú nix-pilled, seo pointe tosaigh maith. B'fhéidir go bhfanfaidh sé cothrom le dáta leis na hathruithe is déanaí in FlakeOS nó nach bhfanfaidh, ach tá sé sách fionnuar mar sin féin!

## Rud éigin eile!

Má tá tú ag iarraidh FlakeOS a chur ag rith ar chumraíocht nach gclúdaítear anseo, bí páirteach sa chainéal #flakeos-on-other ar [Discord an phobail](https://discord.gg/tXFUdasqhY).
