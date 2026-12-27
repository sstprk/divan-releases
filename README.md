# Divan · Windows x64

Tek kullanıcılı Türkçe hukuk çalışma alanı. Bu depo çalıştırılabilir pilot paketleri, doğrulama bilgilerini ve Windows paket denetimini barındırır.

[En yeni Windows sürümünü açın](https://github.com/sstprk/divan-releases/releases/latest). Divan sürüm numarasıyla başlayan Windows-x64.zip dosyasını indirip tamamen ayıklayın. GitHub’ın otomatik oluşturduğu kaynak arşivleri uygulamayı içermez.

1. Windows x64 üzerinde Kontrol.cmd ile paketi sınayın.
2. Baslat.cmd ile açın. İsterseniz bu dosyaya masaüstü kısayolu oluşturun. Uygulamayı yerel, eşitlenmeyen ve yazılabilir bir klasörde tutun.
3. Güncelleme için Ayarlar bölümünden denetimi başlatın. 0.3.1 ile birlikte açılışta denetimi isteğe bağlı etkinleştirebilirsiniz. Yeni sürüm varsa Güncelle ve yeniden aç düğmesini seçin.

Kişisel dosya ve dava stratejilerini arama alanına yazmayın. Yedek ve veritabanı uygulama düzeyinde şifrelenmez. İlk kullanımı sentetik belgelerle sınırlayın. Sonuçları resmî kaynağından kontrol edin. Bu pilot, Adalet Bakanlığı veya Yargıtay ürünü değildir.

Paketin .sig dosyası Ed25519 imzasıdır. Windows Authenticode imzasının yerini tutmaz. OpenSSL 3 ile doğrulama örneği aşağıdadır.

```sh
openssl pkeyutl -verify -pubin -inkey divan-signing.pub -rawin -in Divan-0.3.1-Windows-x64.zip -sigfile Divan-0.3.1-Windows-x64.zip.sig
```
