#!/bin/bash
# Projenin tüm kontrolleri. Stop hook ve GitHub Actions aynı dosyayı çalıştırır.
# Projeye özel derleme/test adımlarını en alta ekle.
set -euo pipefail
cd "$(dirname "$0")/.."

# 1. Gizli dosyalar repoya girmemiş olmalı
if git ls-files | grep -Ei '(\.jks|\.keystore|keystore-password\.txt|(^|/)\.env(\..*)?)$'; then
  echo "HATA: Yukarıdaki gizli dosyalar repoda. Kaldır ve secret'a taşı." >&2
  exit 1
fi

# 2. Node projesi: lint, build, test (bağımlılıklar kuruluysa)
if [ -f package.json ] && [ -d node_modules ]; then
  npm run --if-present lint
  npm run --if-present build
  npm run --if-present test
fi

# 3. Projeye özel kontroller buraya

echo "Kontroller geçti."
