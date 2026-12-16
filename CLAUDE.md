# training-data – ES Endurance-appen

Garmin → Supabase-synk (`garmin_sync.py`, körs i GitHub Actions) och dashboard/mobilapp (`min_lopar_app/training-dashboard.html`, en enda HTML-fil mot Supabase-projektet `lqfrdgwosiuxennsedxn`).

## Att göra-listan

`TODO.md` i den här mappen är projektets att göra-lista och minne mellan sessioner.

- Läs `TODO.md` i början av varje session som rör appen.
- När något blir klart: bocka av punkten, flytta den till "Klart" med datum och en rad om vad som gjordes, och uppdatera "Senast uppdaterad".
- När något nytt upptäcks som behöver göras: lägg till det i rätt avsnitt.
- Svara på svenska.

## Bra att veta

- Eric använder bara Mac sedan december 2026. Windows-`.bat`-filerna är kvar men används inte; Mac-skripten ligger i `mac/` (dubbelklick).
- Git fungerar inte på Erics Mac via `/usr/bin/git` (Xcode Command Line Tools saknas). GitHub Desktops inbyggda git kan committa lokalt (`/Applications/GitHub Desktop.app/Contents/Resources/app/git/bin/git` med `GIT_EXEC_PATH` satt till `.../libexec/git-core`); push görs av Eric i GitHub Desktop.
- Garmin-biblioteket kräver Python 3.12+. Apples inbyggda python3 (3.9) räcker inte; Python från python.org installeras i en egen miljö `.venv` via `mac/1 Installera.command`. Kör synken lokalt med `.venv/bin/python garmin_sync.py ...`.
- Garmin-inloggningen sparas i Supabase-tabellen `garmin_tokens` (bara service_role). Molnsynken läser och skriver tillbaka den vid varje körning.
- Lokal förhandsvisning: `mac/Öppna Dashboard.command`, eller `cd ~/Documents/GitHub/training-data && /usr/bin/ruby -run -e httpd min_lopar_app -p 8750` och öppna `http://localhost:8750/training-dashboard.html`.
- Eric lägger ibland in pass manuellt i `running_activities` (utan `garmin_activity_id`), t.ex. löpband där klockans fart är fel. Appen slår ihop dem med Garmins pass samma dag och sport (`mergeManualActivities`). Radera inte sådana rader.
- Klientdata (namn, hälsodata) får aldrig hamna i det här repot. Klientmappar använder koder (K-XX); kopplingen namn–kod finns bara i Notion.
