# Pain to MVP Raporu (Türkçe)

## 1. Araştırma kapsamı

- Hedef alan: **basit uygulanabilir fikirler** (solo girişimci, freelancer, 2-10 kişilik küçük ekipler).
- Varsayım: İlk koşu olduğu için (`Last run: never`) önceki run karşılaştırması yok; odak tamamen yeni ve tekrar eden yüksek sinyaller.
- Kanıt yaklaşımı: Reddit üzerinde 2024-2026 aralığında tekrar eden operasyonel şikayetler (özellikle ödeme takibi, takip/follow-up, no-show yönetimi).
- Bu koşuda değişenler: Önceki run bulunmadığından, kaynak seti sıfırdan oluşturuldu ve yüksek sinyalli iki ana problem alanı seçildi.

## 2. En iyi kaynaklar

| Kaynak | Neden önemliydi | Durum |
| --- | --- | --- |
| [r/Freelancers - Late invoices are killing my momentum (22 Aralık 2025)](https://www.reddit.com/r/Freelancers/comments/1pslyt2/late_invoices_are_killing_my_momentum_whats_your/) | Manuel hatırlatma döngüsünün yaratıcı işi böldüğünü net söylüyor | keep/liked |
| [r/Freelancers - How do you handle clients that pay late? (4 Şubat 2026)](https://www.reddit.com/r/Freelancers/comments/1qvl6oc/how_do_you_handle_clients_that_pay_late/) | Gecikme takibinin yaygınlığı ve sistem ihtiyacı güncel sinyal | keep/liked |
| [r/Freelancers - Do late payments ever actually get resolved? (17 Şubat 2026)](https://www.reddit.com/r/Freelancers/comments/1r6se4o/do_late_payments_ever_actually_get_resolved_or_do/) | 45 gün gecikme + sessizlik senaryosu, aciliyet yüksek | keep/liked |
| [r/smallbusiness - How do you deal with appointment no-shows? (30 Aralık 2025)](https://www.reddit.com/r/smallbusiness/comments/1pzupmf/how_do_you_deal_with_appointment_noshows/) | Fiziksel hizmetlerde no-show sorununun doğrudan tekrar sinyali | keep/liked |
| [r/smallbusiness - Anyone else feel like their CRM is overbuilt but still useless? (2 Ocak 2026)](https://www.reddit.com/r/smallbusiness/comments/1q20y9j/anyone_else_feel_like_their_crm_is_overbuilt_but/) | “Lead kaçırma + takip tutarsızlığı + güven kaybı” üçlüsü açık | keep/liked |
| [r/CRM - Are small sales teams actually happy with their CRM? (1 Mart 2026)](https://www.reddit.com/r/CRM/comments/1rhtfsp/are_small_sales_teams_actually_happy_with_their/) | Küçük ekipte CRM terk edilip not/spreadsheet/WhatsApp’a dönüş paterni | test later |

## 3. Acı kümeleri

### Küme A: Geciken ödemeler ve manuel tahsilat takibi

- Tekrarlayan acı: Fatura kesildikten sonra ödeme takibi takvim + manuel e-posta ile dönüyor, süreç iş akışını bölüyor.
- Temsilci kanıtlar:
  - “Send invoice → calendar reminder → manual follow-up → repeat” döngüsü ([kaynak](https://www.reddit.com/r/Freelancers/comments/1pslyt2/late_invoices_are_killing_my_momentum_whats_your/)).
  - “45 days past due, two follow-ups, radio silence” ([kaynak](https://www.reddit.com/r/Freelancers/comments/1r6se4o/do_late_payments_ever_actually_get_resolved_or_do/)).
- Mevcut workaround: Takvim hatırlatıcıları, manuel e-posta şablonları, geç ödeme ücreti denemeleri.
- Neden çözmeye değer: Nakit akışı + stres + üretkenlik kaybı birlikte var; ödeme gecikmesi doğrudan gelir riskine dönüyor.
- Skor özeti: Frekans 5/5, Yoğunluk 5/5, Aciliyet 5/5, Çözüm boşluğu 4/5, Hızlı MVP uygunluğu 5/5.

### Küme B: No-show ve yeniden randevu yönetimi

- Tekrarlayan acı: Randevu bazlı işletmelerde no-show, kapasite kaybı ve boş zaman blokları oluşturuyor.
- Temsilci kanıtlar:
  - “How do you deal with appointment no-shows?” ([kaynak](https://www.reddit.com/r/smallbusiness/comments/1pzupmf/how_do_you_deal_with_appointment_noshows/)).
  - Kaçırılan randevu sonrası otomatik mesajın yeniden rezervasyon getirmesi ([kaynak](https://www.reddit.com/r/smallbusiness/comments/1eze4wu)).
- Mevcut workaround: Manuel WhatsApp/SMS, tek tek arama, dağınık CRM tetikleri.
- Neden çözmeye değer: Hizmet işletmeleri için boş slot doğrudan gelir kaybı demek; küçük otomasyonlarla hızlı kazanım mümkün.
- Skor özeti: Frekans 4/5, Yoğunluk 4/5, Aciliyet 4/5, Çözüm boşluğu 4/5, Hızlı MVP uygunluğu 5/5.

### Küme C: KOBİ’de “ağır CRM” ve takip kaçakları

- Tekrarlayan acı: CRM kuruluyor ama ekip kullanmıyor; lead’ler kaçıyor; sistem güven vermiyor.
- Temsilci kanıtlar:
  - “Leads slip through, follow-ups aren’t consistent” ([kaynak](https://www.reddit.com/r/smallbusiness/comments/1q20y9j/anyone_else_feel_like_their_crm_is_overbuilt_but/)).
  - “Too complex/heavy for 3-person teams; fallback to notes/spreadsheets/WhatsApp” ([kaynak](https://www.reddit.com/r/CRM/comments/1rhtfsp/are_small_sales_teams_actually_happy_with_their/)).
- Mevcut workaround: Spreadsheet + kişisel hafıza + WhatsApp.
- Neden çözmeye değer: Problem gerçek ama kaynakların bir kısmında self-promo gürültüsü var.
- Skor özeti: Frekans 4/5, Yoğunluk 4/5, Aciliyet 3/5, Çözüm boşluğu 3/5, Hızlı MVP uygunluğu 4/5.

**Neden ilk 2 küme seçildi?**
- Küme A ve B, doğrudan para kaybına bağlanan ve daha net tek-akışlı MVP ile 2-6 haftada teslim edilebilen problemler.
- Küme C değerli olsa da veri setinde promosyon gürültüsü daha yüksek ve kapsam kayması riski daha fazla.

## 4. MVP programı 1: Tahsilat Takip Asistanı

- Tez: Freelance/KOBİ ekipleri için fatura sonrası tahsilat takibini “unutulmaz” hale getirip gecikme süresini düşüren mikro ürün.
- Hedef kullanıcı: Aylık 5-100 fatura kesen freelancer ve küçük ajans sahipleri.
- Çekirdek acı: Gecikmiş ödemeleri manuel kovalamak ve hangi müşteriye ne zaman yazılacağını takip edememek.
- Mevcut workaround: Takvim alarmı + kopyala-yapıştır e-posta + kişisel not.
- Ürün kama (wedge): “Fatura kaydı + otomatik takip kuralı + tek tık hatırlatma geçmişi”.
- Çekirdek akış:
  1. Kullanıcı fatura kaydı açar (tutar, vade, müşteri).
  2. Sistem vade öncesi/sonrası takip zamanlarını üretir.
  3. Hazır mesaj şablonu ile e-posta/WhatsApp metni tek tık kopyalanır veya gönderilir.
  4. “Ödendi / kısmi ödendi / gecikti” durumları güncellenir.
- MVP kapsamı:
  - Çok basit müşteri + fatura + hatırlatma modeli
  - Durum panosu (bugün aksiyon gerektirenler)
  - Şablon bazlı takip mesajı
  - Gecikme ve tahsilat oranı metriği
- Non-goals:
  - Muhasebe entegrasyonları (QuickBooks/Xero)
  - Tam e-fatura altyapısı
  - Kurumsal çoklu onay akışları
- Muhtemel gelir modeli: Aylık abonelik (tek kullanıcı/ekip katmanı) + erken aşama ücretsiz plan.
- Neden Next.js + Supabase + Vercel uyumlu:
  - Kimlik + CRUD + zamanlanmış job + dashboard iş yükü web-first ve hafif.

## 5. MVP programı 1 görevleri

| Görev | Amaç | Sorumlu | Bağımlılık | Definition of done |
| --- | --- | --- | --- | --- |
| Problem röportaj scripti hazırlama | 10 kullanıcıdan doğrulama soruları toplamak | Product | Yok | Script ve görüşme not şablonu hazır |
| Hızlı validasyon görüşmeleri | Ödeme gecikmesi frekansını ve mevcut araçları doğrulamak | Founder/Product | Önceki görev | En az 10 görüşme özeti çıkarıldı |
| Next.js temel proje kurulumu | App Router, TypeScript, temel layout | Frontend | Yok | Çalışan temel iskelet ve CI build başarılı |
| Supabase proje + env kurulum | Auth, DB, RLS başlangıcı | Backend | Yok | Geliştirme ortamında bağlantı doğrulandı |
| Auth akışı (email magic link) | Kullanıcı giriş/onboarding | Full-stack | Supabase kurulumu | Kayıt-giriş-çıkış sorunsuz |
| Veri modeli: customers/invoices/reminders | Çekirdek tablolar ve ilişkiler | Backend | Supabase kurulumu | Migration’lar ve örnek seed hazır |
| RLS policy tanımı | Kullanıcı verisini tenant bazlı izole etmek | Backend | Veri modeli | Yetkisiz erişimler engellendi |
| Fatura oluşturma ve listeleme ekranı | Temel CRUD deneyimi | Frontend | Auth + veri modeli | Kullanıcı fatura ekleyip güncelleyebiliyor |
| Hatırlatma kural motoru (basit) | Vade öncesi/sonrası aksiyon üretmek | Full-stack | Veri modeli | Sistem otomatik reminder kaydı üretiyor |
| Günlük aksiyon paneli | “Bugün takip et” görünümü | Frontend | Hatırlatma motoru | Aksiyon listesi tarih bazlı doğru geliyor |
| Mesaj şablon modülü | Kopyalanabilir takip mesajları üretmek | Frontend/Product | CRUD akışı | Kullanıcı şablon seçip metin oluşturabiliyor |
| Durum güncelleme akışı | Ödendi/gecikti/kısmi durumlarını işlemek | Full-stack | CRUD + panel | Durum değişikliği metriğe yansıyor |
| Basit analitik kartları | Gecikme oranı, ort. gecikme günü | Full-stack | Durum güncellemeleri | Dashboard metrikleri doğru hesaplanıyor |
| Telemetry ve feedback widget | Erken kullanıcı davranışı toplamak | Product/Frontend | Temel akışlar | Event’ler ve geri bildirim formu aktif |
| QA test senaryoları | Kritik akışlarda regresyonu önlemek | QA | Tüm temel özellikler | Duman testleri yeşil |
| Vercel deploy + domain | Canlıya alma | DevOps/Full-stack | Build stabil | Production URL aktif ve env’ler doğrulandı |

## 6. MVP programı 2: No-Show Kurtarma ve Yeniden Randevu

- Tez: Hizmet işletmeleri için kaçırılan randevuyu otomatik geri kazanım akışıyla ikinci şansa dönüştüren hafif operasyon aracı.
- Hedef kullanıcı: Klinik, salon, danışmanlık ofisi, özel ders merkezi gibi randevulu küçük işletmeler.
- Çekirdek acı: No-show sonrası sistematik geri dönüş ve yeniden planlama akışının olmaması.
- Mevcut workaround: Manuel arama, SMS, WhatsApp, dağınık notlar.
- Ürün kama (wedge): “No-show kaydı gir → otomatik mesaj sekansı → tek tık rebook linki”.
- Çekirdek akış:
  1. İşletme no-show olayı işaretler.
  2. Sistem 0. saat, 24. saat, 72. saat için mesaj sekansı başlatır.
  3. Müşteri rebook linkinden yeni slot seçer.
  4. İşletme dönüşüm ve boş slot dolum raporunu görür.
- MVP kapsamı:
  - No-show olay kaydı
  - Şablon bazlı çok-kanal mesaj sekansı (MVP’de e-posta + kopyalanabilir SMS metni)
  - Rebook linki ve basit slot yönetimi
  - Dönüşüm raporu
- Non-goals:
  - Tam takvim ekosistemi senkronizasyonu (Google/Outlook çift yön)
  - POS/ödeme altyapısı
  - Kurumsal çok lokasyon planlama
- Muhtemel gelir modeli: Şube başına aylık paket + mesaj hacmine bağlı üst plan.
- Neden Next.js + Supabase + Vercel uyumlu:
  - Olay tabanlı CRUD, zamanlanmış tetikler, link tabanlı self-serve akışlar bu stack ile hızlı çıkar.

## 7. MVP programı 2 görevleri

| Görev | Amaç | Sorumlu | Bağımlılık | Definition of done |
| --- | --- | --- | --- | --- |
| Kullanıcı segment doğrulaması | 3 dikeyde no-show maliyetini doğrulamak | Product | Yok | En az 8 görüşme + maliyet notu |
| Başlangıç UX akışı çizimi | No-show’dan rebook’a tek ekranlı akış | Product/Design | Yok | Kliklenebilir wireframe hazır |
| Next.js uygulama iskeleti | Çoklu workspace destekli temel yapı | Frontend | Yok | Workspace bazlı route yapısı çalışıyor |
| Supabase şema tasarımı | appointments/no_shows/message_attempts tabloları | Backend | Yok | Migration ve örnek veri hazır |
| Workspace + kullanıcı modeli | Çoklu işletme verisini ayırmak | Backend | Supabase şema | RLS ile izolasyon testten geçti |
| No-show işaretleme UI | Personelin hızlı olay girişi yapması | Frontend | Şema + auth | 10 sn altında olay kaydı mümkün |
| Mesaj sekans motoru | 0-24-72 saat kuralını çalıştırmak | Full-stack | no_show modeli | Planlanan mesajlar doğru üretiliyor |
| Şablon editörü | İşletmenin mesaj metnini özelleştirmesi | Frontend | Mesaj motoru | Şablon kaydet/önizleme aktif |
| Rebook link üretimi | Müşteriye self-serve yeni slot seçtirmek | Full-stack | appointment modeli | Benzersiz link + son kullanma süresi çalışıyor |
| Slot yönetimi paneli | Uygun zaman aralıklarını yönetmek | Frontend | Rebook link | Slot aç/kapat ve kapasite kontrolü aktif |
| Dönüşüm analitikleri | no-show -> rebook oranı ölçmek | Full-stack | Akış eventleri | Dikey/kullanıcı bazlı oranlar görünür |
| Bildirim ve log ekranı | Hangi mesaj ne zaman gittiğini izlemek | Frontend | Mesaj motoru | Denetlenebilir gönderim geçmişi var |
| Basit webhook katmanı | Harici araçlara olay akıtmak (opsiyonel) | Backend | Temel akış | Tek endpoint ile olaylar çıkıyor |
| QA otomasyon senaryoları | Kritik dönüşüm akışını güvenceye almak | QA | Çekirdek özellikler | E2E temel senaryo geçiyor |
| Vercel production deploy | Canlı ortamı açmak | DevOps/Full-stack | Stabil build | Prod URL + env + health check tamam |
| Erken beta geri bildirim döngüsü | İlk 5 işletmeden öğrenim toplamak | Product | Deployment | Haftalık iyileştirme listesi oluştu |

## 8. Sonraki kaynak aksiyonları

- **Keep using:** `r/Freelancers`, `r/smallbusiness` (yüksek tekrar, net operasyon acısı).
- **Avoid:** Öz-promosyon yoğun ve yorum kalitesi düşük başlıklar (özellikle araç satışı odaklı reply zincirleri).
- **Test later:** `r/CRM` (faydalı sinyal var ama promosyon gürültüsünü filtrelemek şart).

## Kısa koşu özeti

- Bu koşuda yeni ve tekrar eden en güçlü sinyal, **tahsilat takibi** ve **no-show kurtarma** alanlarında yoğunlaştı.
- Çıktı olarak, 2-6 haftada ship edilebilir ve Next.js + Supabase + Vercel ile uyumlu **tam 2 MVP programı** üretildi.
