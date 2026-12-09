#!/usr/bin/env bash
# Aleida: byter Postiz namn och logga mot Aleidas i det kunden ser (varumärket Postiz får vi inte använda,
# koden får vi enligt AGPL-3.0). Körs från repots rot efter varje uppdatering från gitroomhq/postiz-app.
# Går att köra flera gånger.
set -euo pipefail
cd "$(dirname "$0")/.."
F=aleida/filer

# 1. Ordet "Postiz" i texter, rubriker och översättningar -> "Aleida" (bara hela ordet; paketnamn som
#    @postiz/... och adresser som postiz.com är i gemener och rörs inte).
grep -rlw 'Postiz' --include='*.ts' --include='*.tsx' --include='*.json' \
     apps/frontend/src libraries/react-shared-libraries/src \
     apps/backend/src/api apps/backend/src/public-api \
     libraries/nestjs-libraries/src/integrations |
  while IFS= read -r fil; do perl -pi -e 's/\bPostiz\b/Aleida/g' "$fil"; done

# 2. Loggorna i appen.
cp "$F/logo.tsx" apps/frontend/src/components/new-layout/logo.tsx
cp "$F/logo-text.component.tsx" apps/frontend/src/components/ui/logo-text.component.tsx

# 3. Bilder och favicon.
P=apps/frontend/public
for n in postiz.svg logo.svg; do cp "$F/aleida.svg" "$P/$n"; done
for n in postiz-text.svg logo-text.svg; do cp "$F/aleida-text.svg" "$P/$n"; done
cp "$F/favicon.ico" "$P/favicon.ico"
for n in favicon.png postiz-fav.png; do cp "$F/favicon.png" "$P/$n"; done

echo "Aleida-varumärket på plats. Kvar med Postiz (hela ordet) i apps/frontend/src: $(grep -rlw Postiz apps/frontend/src | wc -l) filer"
