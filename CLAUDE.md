# training-data – ES Endurance-appen

Garmin → Supabase-synk (`garmin_sync.py`, körs i GitHub Actions) och dashboard/mobilapp (`min_lopar_app/training-dashboard.html`, en enda HTML-fil mot Supabase-projektet `lqfrdgwosiuxennsedxn`).

## Att göra-listan

`TODO.md` i den här mappen är projektets att göra-lista och minne mellan sessioner.

- Läs `TODO.md` i början av varje session som rör appen.
- När något blir klart: bocka av punkten, flytta den till "Klart" med datum och en rad om vad som gjordes, och uppdatera "Senast uppdaterad".
- När något nytt upptäcks som behöver göras: lägg till det i rätt avsnitt.
- Svara på svenska.

## Bra att veta

- Git fungerar inte på Erics Mac via `/usr/bin/git` (Xcode Command Line Tools saknas). GitHub Desktops inbyggda git kan committa lokalt; push görs av Eric i GitHub Desktop.
- Python finns inte på Macen, så `garmin_sync.py` kan inte testas där.
- Lokal förhandsvisning: `cd ~/Documents/GitHub/training-data && /usr/bin/ruby -run -e httpd min_lopar_app -p 8750` och öppna `http://localhost:8750/training-dashboard.html`.
- Klientdata (namn, hälsodata) får aldrig hamna i det här repot. Klientmappar använder koder (K-XX); kopplingen namn–kod finns bara i Notion.
