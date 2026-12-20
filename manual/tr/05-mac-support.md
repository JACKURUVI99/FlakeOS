# Mac Desteği

FlakeOS her iki Mac türünde de çalışır, ancak iki kurulumun ortak pek bir yanı yoktur:

- **[Apple Silicon Mac'ler](#flakeos-for-apple-silicon)** (M1, M2, M3 ve MacBook Neo) macOS'ten kurulur ve FlakeOS, macOS'in yanında yaşar.
- **[Intel Mac'ler](#intel-macs)** PC gibi bir USB bellekten kurulur ve FlakeOS, macOS'in yerini alır.

FlakeOS Mac hakkında bir bildirim mi aldınız? [FlakeOS Mac'ten geliyorsanız](#coming-from-flakeos-mac) bölümüne gidin.

## Apple Silicon için FlakeOS

Apple Silicon için FlakeOS, resmi bir Omacom çözümüdür. macOS'in yanına kurulur ve Mac'iniz açıldığında ikisi arasında seçim yaparsınız.

Şu Mac'lerde çalışır:

| Mac | Çipler |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 ve daha yeni Mac'ler henüz desteklenmiyor. M4 desteği edge kanalında test ediliyor ve sırada o var. Kurulum aracı, herhangi bir şeyi değiştirmeden önce Mac'inizi denetler.

Herhangi bir Apple Silicon Mac'te, M4 ve daha yenileri dahil, FlakeOS'yi [Try FlakeOS](https://github.com/omacom/try-flakeos) ile bir sanal makinede çalıştırabilirsiniz.

### Nelere ihtiyacınız var

- macOS 15 Sequoia veya sonrası ve bir yönetici hesabı
- FlakeOS için boş disk alanı. Kurulum aracı bir boyut önerir ve değiştirmenize izin verir.
- Mac'inizin yedeği, güç ve bir internet bağlantısı. Kurulum birkaç gigabayt indirir.

### Kurulum

macOS'ten kurarsınız. macOS diskte kalır ve USB sürücü gerekmez.

1. FlakeOS Installer'ı edinin. Ya [Homebrew](https://brew.sh) ile kurun:

   ```sh
   brew install omacom/mac/flakeos
   ```

   Ya da [flakeos.org](https://flakeos.org/#install) adresinden indirin ve açın.

2. Kurulum aracını çalıştırın. Mac'inizi denetler, planı gösterir ve macOS bölümünü küçülterek FlakeOS için yer açar.
3. İlk aşama bittiğinde, kurulum aracının sizi yönlendirdiği şekilde macOS Recovery'de kurulumu tamamlayın: kapatın, "Loading startup options" görünene kadar güç düğmesini basılı tutun, FlakeOS'yi seçin ve adımları izleyin.
4. İlk açılışta, FlakeOS'nin diskini şifreleyen parolayı seçin. Kurtarma anahtarı yok: parolayı unutursanız FlakeOS dosyalarınız kurtarılamaz.

### FlakeOS ve macOS arasında geçiş yapma

Kapatın, ardından başlangıç seçenekleri görünene kadar güç düğmesini basılı tutun ve birini seçin.

### Bilmekte fayda var

- M1 ve M2 MacBook'larda, kapağı açarak veya güç düğmesine basarak uykudan uyandırın.
- Yeni kurulumlar edge [kanalında](47-updates.md#four-channels) başlar. Her diğer FlakeOS makinesindeki gibi bir stable kanalı da var: FlakeOS menüsünde _Update > Channel_ altında geçiş yapın.
- Hazırda bekletme ve Secure Boot, Apple Silicon Mac'lerde kullanılamaz.
- Sorular veya sorunlar: [Discord](https://discord.gg/tXFUdasqhY) içinde sorun.

[Kurulum aracının README'si](https://github.com/omacom/flakeos-mac-installer#readme) sürüm kanallarını, kurulum aracını güncellemeyi ve FlakeOS'yi kaldırmayı kapsar.

## Intel Mac'ler

Basit bir testte, 2019 MacBook Pro yalnızca FlakeOS kurularak %36 performans kazandı.

![Aynı test paketinin macOS'te 396 saniyede ve FlakeOS'de 253 saniyede bitmesi](images/macbook-flakeos.webp)

Intel Mac'te FlakeOS kurulu **tek** işletim sistemi olmak zorunda. Kurulum sırasında sürücü silinir ve macOS artık başlatılamaz. İsterseniz daha sonra Internet Recovery ile macOS'i yine de geri yükleyebilirsiniz.

### Intel Mac'e kurulum

Önce [FlakeOS'yi Kurma](02-getting-started.md) bölümünü okuyun ve x86 ISO'su olan USB belleğinizi hazır edin. Ardından Mac'e özgü iki bölüm var: Mac'in USB'den başlatılmasına izin vermek ve bellekten başlatmak.

#### 1. Secure Boot'u devre dışı bırakın

Hem USB belleği hem de FlakeOS'nin kendisini başlatmak için Apple'ın Secure Boot'unun kapalı olması gerekir:

1. Mac'inizi kapatın.
2. Açın ve yükleme ekranının göründüğünü görene kadar _hemen_ `Cmd + R` tuşlarını basılı tutun.
3. Kullanıcınızı seçin ve istenirse parolanızı girin.
4. Kurtarma ekranına geldiğinizde, menü çubuğundan _Utilities > Startup Security Utility_ seçeneğini seçin.
5. Kimlik doğrulaması istendiğinde parolanızı girin.
6. Secure Boot seçeneklerinden **No Security** seçeneğini seçin.
7. External Boot seçeneklerinden **Allow booting from external or removable media** seçeneğini seçin.

#### 2. Kurulumu başlatın

1. USB belleği takın.
2. Mac'inizi yeniden başlatın ve bir başlatma aygıtları ekranı görene kadar _hemen_ `Option` tuşunu basılı tutun.
3. Turuncu EFI Boot aygıtını seçin.
4. [Normal şekilde kurulumla](02-getting-started.md) devam edin.

Kurulum aracı Mac donanımını algılar ve gereken düzeltmeleri otomatik olarak uygular:

- Broadcom Wi-Fi sürücüleri ve firmware'i.
- Broadcom 1570'li makinelerde FaceTime HD kamera sürücüsü. Kurulum aracı çevrimdışı çalıştığı için firmware'i, Mac çevrimiçi olduğunda Apple'dan indirilir.
- İhtiyaç duyan MacBook modellerinde SPI klavye sürücüsü ve aynı modeller için bir NVMe askıya alma düzeltmesi.

### Hangi Intel Mac'ler çalışır ve ne kadar iyi çalışır

Neyin çalışacağı çoğunlukla Mac'in hangi Apple güvenlik çipine sahip olduğuna bağlıdır.

| Mac | Model | Çip | Ne beklemeli |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar ve ses çalışmıyor |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar ve ses çalışmıyor |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar ve ses çalışmıyor |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | [Aşağıya](#imac-retina-5k-2017) bakın |
| iMac Pro (2017) | A1862 | T2 | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | Otomatik olarak kurulur |
| MacBook Pro 15-inch (2018) | A1990 | T2 | Otomatik olarak kurulur |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | Otomatik olarak kurulur |
| Mac mini (2018) | A1998 | T2 | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | Otomatik olarak kurulur |
| MacBook Pro 15-inch (2019) | A1990 | T2 | Otomatik olarak kurulur |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | Otomatik olarak kurulur |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | Otomatik olarak kurulur |
| MacBook Pro 15-inch (2020) | A1990 | T2 | Otomatik olarak kurulur |

T1 çipi yalnızca Touch Bar'lı birinci nesil MacBook Pro modellerinde, 2016 sonundan itibaren kullanıldı. T2 çipi 2017'de onu izledi ve 2020'de Apple Silicon'a geçişe kadar sürdü.

T2 modellerinde kurulum aracı, yamalı `linux-t2` çekirdeğini, T2 ses yapılandırmasını, Apple'ın Broadcom Wi-Fi/Bluetooth firmware'ini ve `t2fanrd` ile fan kontrolünü otomatik olarak kurar. Touch Bar, çekirdeğin yerleşik Boot Camp tarzı desteğiyle çalışır.

Topluluk kalan eksiklerde sürekli çalışıyor, bu yüzden biri sizin için sorunsa [Discord](https://discord.gg/tXFUdasqhY) içindeki #flakeos-on-other kanalına katılın ve güncel bir düzeltme olup olmadığına bakın.

#### iMac Retina 5K (2017)

2017 27-inch iMac'te T2 çipi yok, bu yüzden kurulum aracı onu diğer Intel Mac'ler gibi kurar. Bilinen şu sorunları var:

- Ekran doğal 5120×2880 çözünürlüğünde çalışmıyor: panel iki döşemeden oluşuyor ve standart sürücü yalnızca birini aydınlatıyor.
- Ses çalışmıyor.
- Parlaklık kontrolünün etkisi yok.
- Uyku makineyi kilitliyor ve yalnızca kapatıp açmak onu kurtarıyor.

Bu model için bir topluluk yaması ekranı, sesi ve parlaklığı düzeltiyor: [flakeos-imac18-3](https://github.com/ahmadtv/flakeos-imac18-3).

### FaceTime HD kamera

Intel Mac'lerdeki yerleşik kamera hakkında bilinmesi gereken iki şey:

**Yalnızca Mac çevrimiçi olduktan sonra çalışır.** Kameranın firmware'i Apple'dan indirilir. İndirme açılışta başlar ve sorun ağ olduğu sürece her 15 dakikada bir yeniden denenir; Apple'ın dosyası değişmişse durur ve bir FlakeOS güncellemesini bekler. Kamera görünmüyorsa:

| Komut | Ne yapar |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | İndirmenin neden başarısız olduğunu söyler |
| `sudo systemctl restart facetimehd-firmware-fetcher` | İndirmeyi yeniden dener |

İndirme bittiyse ama kamera hâlâ yoksa, sürücüyü yüklemek için yeniden başlatın.

**Hazırda bekletmeden önce kamera uygulamalarını kapatın.** Mac hazırda bekletmeye geçtiğinde kamera sürücüsü yüklüyse makineyi kilitler, bu yüzden FlakeOS önce onu kaldırır ve bir uygulama kamerayı açık tutarken kaldırılamaz. Bu durumda hazırda bekletme, uygulamayı adlandıran bir bildirimle iptal edilir: kapatın ve yeniden hazırda bekletin. Buna kritik pilde otomatik olarak hazırda bekletme de dahil ve askıya alıp hazırda bekletme de, askıya almadan önce reddedilir. Normal askıya alma, kamera açıkken sürücünün kendisi tarafından bildirim olmadan reddedilir.

## FlakeOS Mac'ten geliyorsanız

Apple Silicon Mac'ler için daha önceki FlakeOS olan FlakeOS Mac, artık Apple Silicon için FlakeOS'nin bir parçası ve onu çalıştıran her Mac destekleniyor. Mevcut kurulumunuz çalışmaya devam eder ve sistem paketleri hâlâ güncellenir, ancak artık FlakeOS güncellemeleri almaz.

Son tarih yok ve yerinde yükseltme yok: yedeklersiniz, eski kurulumu kaldırırsınız, sıfırdan kurarsınız ve geri yüklersiniz. 2 ila 5. adımlar macOS'te gerçekleşir, bu yüzden yeniden başlatmadan önce bu sayfayı telefonunuzda açın.

1. **FlakeOS'den, Mac'in dışına yedekleyin.** Eski kurulumu kaldırmak onu siler ve macOS, FlakeOS diskini okuyamaz. Ana klasörünüzü, SSH ve GPG anahtarları, tarayıcı profilleri ve gönderilmemiş çalışmalar dahil, harici bir sürücüye veya başka bir bilgisayara kopyalayın. Paket listenizi `pacman -Qqe > ~/packages.txt` ile kaydedin. macOS'i de yedekleyin, çünkü kaldırma ve kurulum ikisi de onun diskini yeniden boyutlandırır.
2. **Mac'inizi macOS'te başlatın.** Kapatın, başlangıç seçenekleri görünene kadar güç düğmesini basılı tutun ve macOS'i seçin.
3. [Kurulum](#installing) bölümünde gösterildiği gibi **FlakeOS Installer'ı kurun**.
4. **Eski kurulumu kaldırın.** FlakeOS Installer'ı açın ve _Installation > Remove FlakeOS_ seçeneğini seçin. Neyi sileceğini gösterir ve alanı macOS'e geri verir. Kurulumunuzu tanımazsa, diski değiştirmeden durur. Bölümleri elle silmek yerine [Discord](https://discord.gg/tXFUdasqhY) içinde yardım isteyin, elle silmek macOS'i silebilir.
5. Kurulum aracıyla **Apple Silicon için FlakeOS'yi kurun**.
6. **Dosyalarınızı geri yükleyin.** Tüm `~/.config` klasörünü yeni varsayılanların üzerine kopyalamak yerine ayarlarınızı parça parça geri getirin, çünkü eski ayarlar onları geçersiz kılabilir.
