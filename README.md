# Divan · Windows x64

Türkçe hukuk çalışma alanı, deneme sürümü.

## [Divan’ı indir ve kur](https://github.com/sstprk/divan-releases/releases/download/v0.5.0/Divan-Kur.exe)

1. İndirilen **Divan-Kur.exe** dosyasına çift tıklayın.
2. **Kur ve aç** düğmesine basın. Divan varsayılan tarayıcınızda açılır.
3. İlk denemede **Örnek dosyayla dene** seçeneğini kullanın.

Sonraki kullanımlarda masaüstündeki terazi simgesine çift tıklayın veya Başlat menüsüne **Divan** yazın. Güncellemeler için **Ayarlar → Güncellemeleri denetle** yolunu kullanabilirsiniz.

Denemede gerçek müvekkil bilgileri kullanmayın. Arşiv ve yedekler uygulama tarafından şifrelenmez. Sonuçları resmî kaynağından kontrol edin. Bu pilot, Adalet Bakanlığı veya Yargıtay ürünü değildir.

Windows yayıncı imzası yoktur. Güvenlik engeliyle karşılaşırsanız Windows korumasını kapatmayın. [Diğer sürüm dosyaları ve teknik doğrulama bilgileri](https://github.com/sstprk/divan-releases/releases/latest) ayrıca sunulmaktadır. ZIP dosyası taşınabilir kullanım ve güncellemeler içindir. GitHub tarafından oluşturulan kaynak arşivlerinde uygulama bulunmaz.

Kurulum dosyasının ayrı Ed25519 imzası OpenSSL 3 ile doğrulanabilir.

```sh
openssl pkeyutl -verify -pubin -inkey divan-signing.pub -rawin -in Divan-Kur.exe -sigfile Divan-Kur.exe.sig
```
