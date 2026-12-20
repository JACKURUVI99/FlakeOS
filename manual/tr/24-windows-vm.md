# Windows VM

Mutlaka kullanmanız gereken bir Windows programı varsa, Microsoft Office gibi, Windows 11'i FlakeOS masaüstünüzde doğrudan bir sanal makinede (VM) çalıştırabilirsiniz. Normal uygulamalar için tasarlanmıştır: GPU passthrough yoktur, bu yüzden oyun oynamak veya video düzenlemek için uygun değildir. x86_64 ve aarch64 makinelerde kullanılabilir (aarch64 üzerinde, FlakeOS çalıştıran Apple Silicon Mac'ler de dahil olmak üzere, Arm üzerinde Windows 11 kurulumu).

## Kurulum

Başlamadan önce iki şeyi kontrol edin:

- **Sanallaştırma.** Makinenizde Linux'a yerleşik sanallaştırma olan KVM olması gerekir, çoğu makine bunu destekler. x86_64'te bazen BIOS'ta kapalıdır; aarch64'te Linux'un hypervisor moduna (EL2) erişerek başlatılması gerekir. Kurulum programı KVM kullanılamıyorsa size söyler.
- **Disk alanı.** Windows'a verdiğiniz kadar alana, ayrıca imajın kendisi için yaklaşık 10GB alana ihtiyacınız var.

Ardından:

1. FlakeOS menüsünden (`Super + Space`) _Install > Windows_ öğesini seçin.
2. Ne kadar RAM, kaç CPU çekirdeği ve ne kadar disk vereceğinizi yanıtlayın (64GB veya daha fazlası mantıklı alt sınırdır).
3. Bir Windows kullanıcı adı ve parolası seçin. Bunları boş bırakırsanız `docker` / `admin` elde edersiniz.
4. İndirmeyi bekleyin. 10-15 dakika normaldir ve ilerlemeyi tarayıcıda `http://127.0.0.1:8006` adresinden takip edebilirsiniz. Tarayıcı, konsolu açmadan önce aynı kullanıcı adı ve parolayı ister.

![FlakeOS üzerinde bir pencerede çalışan, Outlook açık bir Windows masaüstü](images/windows-vm.webp)

## Kullanımı

Kurulum tamamlandıktan sonra FlakeOS menüsünden (`Super + Space`) _Windows_ uygulamasını başlatın. Bu, VM zaten çalışmıyorsa onu başlatır ve sizi Windows'un kendi uzak masaüstü protokolü olan RDP üzerinden tam ekran bağlar. Soğuk başlatmada 15-30 saniye süre verin.

Oturum sesi, mikrofonunuzu ve paylaşılan bir panoyu taşır, bu yüzden Linux ile Windows arasında metin kopyalamak sorunsuz çalışır. Çözünürlük pencerenizi takip eder ve FlakeOS ekran ölçeklendirmenizi aktarır, böylece HiDPI ekranda bulanık bir karmaşa olmaz.

Pencereyi kapattığınızda VM otomatik olarak kapanır. Bunun yerine çalışır durumda bırakmayı tercih ederseniz, diyelim içinde çalışan bir işiniz var, `flakeos windows vm launch --keep-alive` ile başlatın.

Kontrollerin geri kalanı aynı komut üzerindedir:

```bash
flakeos windows vm status    # is it running?
flakeos windows vm stop      # shut it down
flakeos windows vm launch    # start and connect
```

## Dosya paylaşımı

Ana dizininizdeki `~/Windows` dizini VM ile otomatik olarak paylaşılır. Windows'un erişmesini istediğiniz dosyaları oraya koyun. VM'nin kendi sanal diski `~/.windows` içinde bulunur.

Windows dosya sisteminizde başka hiçbir şeye ulaşamaz, bu yüzden Windows tarafındaki hiçbir kötü şeyden etkilenmezsiniz. Ağınızdaki hiçbir şey de Windows'a ulaşamaz: portları yalnızca localhost üzerinde yanıt verir ve 8006 portundaki web konsolu Windows kullanıcı adı ve parolasını sorar, böylece başka bir yerel hesap VM'yi çalıştıramaz.

Her iki klasör de size ait dizinlere symlink olabilir, bu sanal diski daha büyük bir sürücüde tutmak istediğinizde kullanışlıdır. Kurulum programı, `~/.windows` dizinini gerçekten barındıran dosya sistemindeki boş alanı ölçer. İkisini ayrı dizinler olarak tutun ve birini diğerinin içine koymayın: kaldırma işlemi disk dizinini boşaltır ve paylaşılanı korur, FlakeOS ikisini ayırt edemezse hiçbir şeyi kaldırmayı reddeder.

## Lisanslama

Kurulan sürüm Windows 11 Pro'dur, etkinleştirilmemiştir. Kilitli özellikleri kullanmak için kendi lisans anahtarınıza ihtiyacınız olacaktır.

Bu bilgisayar Windows ile birlikte geldiyse, OEM anahtarı FlakeOS kurduktan sonra bile firmware içinde hâlâ durur. `flakeos windows key` ile yazdırın. Bu anahtar bu makineye bağlıdır. Bu donanımda yeniden kurulan Windows'u etkinleştirir, ancak genellikle VM'yi etkinleştirmez.

## Değiştirme veya kaldırma

Kaynak tahsisini daha sonra değiştirmek için bir terminalde `flakeos windows vm install` çalıştırın; bu, VM'nin yapılandırmasını yanıtlarınıza göre yeniden yazar.

VM'nin Docker Compose dosyası `/var/lib/flakeos/windows/docker-compose.yml` konumunda bulunur ve root'a aittir, bu yüzden sizin kullanıcınızla çalışan bir işlem onu yeniden yazamaz. Elle düzenlemeniz gerekirse (örneğin bir USB cihazı bağlamak için), `sudo` ile düzenleyin ve tüm seçenekleri [Dockur Windows projesi](https://github.com/dockur/windows) sayfasında görün.

Her şeyden kurtulmak için FlakeOS menüsünden _Remove > Windows_ öğesini kullanın. Bu, `~/.windows` içindeki VM diskini ve Windows içine kurulan her şeyi siler, bu yüzden önce ihtiyacınız olan her şeyi VM'den dışarı kopyalayın. Paylaşılan `~/Windows` klasörünüz olduğu gibi bırakılır.
