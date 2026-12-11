# SABLON
## Ortak sürüm hattı

Sürüm ve yayın adımları tek yerde: `.github/workflows/surum-hatti.yml`. Uygulama repoları kendi uzun iş akışını yazmaz; bu dosyayı çağırır. Burada yapılan bir düzeltme (ör. imza denetimi) tüm repolara kendiliğinden geçer.

1. `ornekler/surum-apk.yml` ya da `ornekler/surum-web.yml` dosyasını uygulama reposuna `.github/workflows/surum.yml` olarak kopyala.
2. `uygulama_adi` ve (APK için) `derle_komutu` alanlarını doldur.
3. Sürümü yükselt (package.json, AndroidManifest.xml versionName, build.gradle versionName veya VERSION) ve main'e gönder.

| Ne olur | Web | APK |
|---|---|---|
| PR | derleme denetimi | imzalı derleme + imza denetimi |
| main'e push, sürüm aynı | Pages (açıksa) | hiçbir şey |
| main'e push, yeni sürüm | Pages + release `Ad_vX.Y.Z` (+zip) | release `Ad_vX.Y.Z` + `Ad_vX.Y.Z.apk`, `apk` dalı (Drive) |

APK denetimleri: release imzası, beklenen kalıcı anahtar (`imza_sha256`), debuggable olmaması. Tüm girdiler dosyanın başında açıklanmıştır.
