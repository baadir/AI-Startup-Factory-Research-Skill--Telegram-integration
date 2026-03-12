# AI Startup Factory Research Skill + Telegram Integration

Bu repo, `pain-to-mvp-researcher` skill'i ile Telegram rapor gonderimini birlikte calistirmak icin hazirlanmistir.

## Icerik

- `skill/pain-to-mvp-researcher/`:
  - Skill tanimi (`SKILL.md`)
  - Kaynaklar (`references/`)
  - Scriptler (`scripts/`)
  - Subreddit/source memory (`assets/subreddits/`)
- `automation/mvp-maker/`:
  - Otomasyon tanimi (`automation.toml`)
  - Otomasyon memory (`memory.md`)
- `examples/`:
  - Ornek rapor ciktisi dosyalari
- `src/`:
  - Telegram webhook ve bot entegrasyonu kodu

## Ne ise yarar?

- Internet kaynaklarindan (Reddit, HN, Product Hunt, Indie Hackers vb.) pain sinyali toplar.
- Pain'leri filtreler ve kumeler.
- Top 2 MVP fikri uretir.
- Next.js + Supabase + Vercel uyumlu gorev plani cikarir.
- Raporu Telegram'a karar kartlari formatinda gonderebilir.

## Kurulum

1. Bagimliliklari kur:

```bash
npm install
```

2. Ortam degiskenlerini ayarla:

- `.env.example` dosyasini `.env` olarak kopyala.
- Asagidaki alanlari doldur:
  - `OPENAI_API_KEY`
  - `TELEGRAM_BOT_TOKEN`
  - `TELEGRAM_WEBHOOK_SECRET`
  - `PUBLIC_BASE_URL`
  - (opsiyonel) `TELEGRAM_CHAT_ID` veya `TELEGRAM_USER_ID`

3. Botu baslat:

```bash
npm start
```

4. Telegram webhook kaydi yap:

```bash
node src/register-webhook.js
```

## Skill Kullanimi

Skill dosyasi:

- `skill/pain-to-mvp-researcher/SKILL.md`

Tipik kullanim:

- Pain arastirmasi calistir
- 2 MVP fikri + gorev plani uret
- Raporu markdown olarak kaydet
- Telegram'a gonder

Subreddit/source memory guncelleme:

```powershell
powershell -ExecutionPolicy Bypass -File .\skill\pain-to-mvp-researcher\scripts\update-subreddit-state.ps1 -SkillRoot .\skill\pain-to-mvp-researcher -Subreddit smallbusiness -State liked -Notes "High signal"
```

## Automation Kullanimi

Otomasyon dosyasi:

- `automation/mvp-maker/automation.toml`

Bu otomasyon:

- once source memory'yi yeniden kullanir
- yeni/yuksek sinyalli pain'lere odaklanir
- tam 2 MVP uretir
- raporu markdown olarak kaydeder
- Telegram'a gonderir

Cikti yolu (varsayilan):

- `C:/Users/ciftc/.codex/automations/mvp-fikri-kart/latest-report.md`

## Telegram Rapor Gonderimi

Dogrudan rapor gondermek icin:

```powershell
powershell -ExecutionPolicy Bypass -File .\skill\pain-to-mvp-researcher\scripts\send-telegram-report.ps1 -TextFile C:\Users\ciftc\.codex\automations\mvp-fikri-kart\latest-report.md -Title "Pain to MVP guncellemesi"
```

## Ornek Ciktilar

- `examples/pain-to-mvp-latest-report-example.md`
- `examples/pain-to-mvp-skill-report-example.md`

## Notlar

- Skill icindeki `.env` gibi gizli dosyalar repoya dahil edilmemelidir.
- Public repo oldugu icin token ve chat id gibi gizli bilgiler sadece local `.env` uzerinden yonetilmelidir.
