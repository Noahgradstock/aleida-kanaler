#!/usr/bin/env bash
# Aleida: Postiz körs headless. OAuth-callbackarna går till Aleidas app (FRONTEND_URL), men bilder och
# videor ska ha Postiz egen publika adress: UPLOAD_PUBLIC_URL (faller tillbaka på FRONTEND_URL).
# Körs från repots rot efter varje uppdatering från gitroomhq/postiz-app. Går att köra flera gånger.
set -euo pipefail
cd "$(dirname "$0")/.."
for fil in libraries/nestjs-libraries/src/upload/local.storage.ts libraries/nestjs-libraries/src/integrations/social.abstract.ts; do
  perl -pi -e 's/(?<!\|\| )process(\?)?\.env\.FRONTEND_URL(?=( \+ .\/uploads|\}\/\$\{path\}|\s*&&\s*$))/(process.env.UPLOAD_PUBLIC_URL || process.env.FRONTEND_URL)/g' "$fil"
done
grep -c "UPLOAD_PUBLIC_URL" libraries/nestjs-libraries/src/upload/local.storage.ts libraries/nestjs-libraries/src/integrations/social.abstract.ts

# Facebook: read_insights finns inte i Aleidas Meta-app (Meta svarar "Invalid Scopes"). Begär den inte.
perl -0pi -e "s/\n\s*'read_insights',(?=\n\s*\];)//" libraries/nestjs-libraries/src/integrations/social/facebook.provider.ts
