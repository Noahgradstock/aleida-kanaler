# Aleida kanaler

Det här är Aleidas kopia av [Postiz](https://github.com/gitroomhq/postiz-app) (AGPL-3.0). Den körs som en egen tjänst
som Aleida-appen pratar med över Postiz publika API (`/public/v1`). Källkoden till det som körs är den här grenen (`aleida`).

Ändringar mot Postiz:
- `aleida/varumarke.sh`: namnet och loggan Postiz byts mot Aleida i det användaren ser (varumärket Postiz används inte).
- `aleida/headless.sh`: Postiz körs utan eget UI. OAuth-callbackarna går till Aleidas app (`FRONTEND_URL`), medan bilder och videor får Postiz egen adress (`UPLOAD_PUBLIC_URL`).
- `aleida/docker-compose.aleida.yaml`: bygger egen bild från koden här och läser inställningarna ur `.env`.

## Uppdatera från Postiz

```bash
git fetch upstream
git switch aleida
git reset --hard upstream/main
git checkout <förra aleida-commit> -- aleida   # eller: behåll mappen aleida/ från förra versionen
./aleida/varumarke.sh && ./aleida/headless.sh
git add -A && git commit -m "Aleida: varumärke på Postiz <version>" && git push --force-with-lease origin aleida
```

## Köra

```bash
docker compose -f docker-compose.yaml -f aleida/docker-compose.aleida.yaml up -d --build
```
