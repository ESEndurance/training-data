# ES Endurance-appen – att göra

Senast uppdaterad: 2026-12-11

Målet är att appen ska gå att använda för kunder, inte bara för Eric.
Bocka av `[x]` när något är klart och skriv datum och en rad om vad som gjordes.
Flytta klara punkter till "Klart" längst ner.

---

## Pågående / ofärdigt från tidigare

- [ ] **Garmin-synken står still sedan 2026-12-09.** Alla schemalagda körningar misslyckas efter ~10 s vid inloggningen; senaste data i Supabase är 2026-12-08. Troligast har Garmin-token i GitHub-secret `GARMIN_TOKEN_B64` gått ut (ungefär en månad efter exporten). Den permanenta lösningen är byggd (se Klart 2026-12-11) men inte pushad. Gör i ordning: 1) committa och pusha `garmin_sync.py` och `requirements.txt`, 2) kör `Login to Garmin.bat` och `Export Garmin Token.bat` på Windows och klistra in i secret `GARMIN_TOKEN_B64`, 3) kör "Garmin Sync" manuellt i Actions (`--days 14` fyller luckan), 4) kontrollera att raden i `garmin_tokens` i Supabase uppdateras efter körningen.
- [ ] **Bekräfta i nästa månad att token håller.** Kolla omkring 2027-01-15 att synken fortfarande går och att `garmin_tokens.updated_at` ändras vid varje körning. Om inte: Garmin roterar eller spärrar refresh-token på annat sätt än väntat.
- [ ] **Läggtiderna (`sleep_start_local`/`sleep_end_local`) följer med samma push.** Koden har aldrig körts. Kontrollera i första körningens logg och i Supabase att kolumnerna fylls.
- [ ] **Pusha designändringen.** Brandfärger, sjudagarssnitt och normal variation i alla diagram. Ändringen i `min_lopar_app/training-dashboard.html` är gjord och testad men inte committad.
- [ ] **`garmin_sync.py` – läggtider, historik.** När synken går igen: kör `python garmin_sync.py sync --days 180` en gång för att fylla i läggtider bakåt.
- [ ] **Supabase-användare för planerade pass.** Skapa Erics användare under Authentication → Users → Add user (Auto Confirm). Slå av "Allow new users to sign up".
- [ ] **Löpteknik-fliken är tom.** Inga block i `activity_blocks` har kadens, markkontakttid eller vertikal rörelse. Ta reda på varför synken inte sparar dem, eller dölj fliken.

---

## 1. Grunden – måste lösas innan första kunden

- [ ] **1. Flera användare i databasen.** Alla tabeller får ett kund-id (`user_id`). Hälsotabellerna har i dag en rad per datum (`on_conflict="date"`) och skulle skriva över varandra. Ny unik nyckel: kund + datum. Synken skriver per kund.
- [ ] **2. Inloggning för all läsning.** Anon-nyckeln får i dag läsa alla tabeller. Kräv inloggning och lägg regler (RLS) så att varje kund bara ser sin egen data och Eric (coach) ser alla. Samma mönster som `planned_workouts`.
- [ ] **5. Ta bort testdata vid fel.** Om Supabase inte svarar visar appen genererad data ("Mock data") som om den vore riktig. Visa ett felmeddelande i stället.

## 2. Datakälla för kunderna

- [ ] **3. Välj hur kundernas klockdata kommer in.** Garmin-biblioteket som används nu är inofficiellt och kräver kundens lösenord. Alternativ:
  - Garmins officiella Health API (ansökan som företag, bara Garmin)
  - Mellanhand som Terra eller Rook (Garmin, Oura, Polar m.fl., kostar per användare)
  - intervals.icu eller Strava (kunden kopplar själv)
  - Notera: minst en klient (K-08) har bytt till Oura.

## 3. Vardagsfunktioner

- [ ] **6. Inställningar per kund i databasen.** Pulszoner, maxpuls, fartzoner och senbelastningens ankarpunkter ligger i dag i webbläsarens minne. Eric ska kunna ställa in dem efter laktattest.
- [ ] **7. Coachvy.** Kundlista med status (HRV under normal variation, missade pass, hög senbelastning), öppna en kunds dashboard, lägga in planerade pass åt kunden.
- [ ] **8. Egen hosting och adress.** T.ex. `app.esendurance.com` hos Netlify eller Vercel med privat repo.

## 4. GDPR – klart innan första kunden börjar

- [ ] **4. Hälsodata är särskild kategori.** Skriftligt samtycke per kund, integritetspolicy, personuppgiftsbiträdesavtal (DPA) med Supabase och ev. mellanhand, export och radering av kundens data. (Databasen ligger redan i EU, eu-west-1.)

## 5. Kundupplevelse

- [ ] **9. Språk.** Finsk version (K-18 är finskspråkig). Rätta å/ä/ö i äldre flikar ("Installningar", "Somn", "Lopteknik").
- [ ] **10. Förklaringar.** Kort förklaring eller i-tecken för LPK, senindex, AE-kvot, load index. Överväg att dölja vissa flikar för kunder.
- [ ] **11. Namn.** Ta bort "MVP Dashboard" och ge appen ett riktigt namn.
- [ ] **12. Löpteknik.** Se punkten under "Pågående".
- [ ] **13. Kundens egna anteckningar.** Mående, sjukdom, resor – förbättrar analysen av HRV-fall.
- [ ] **14. Notiser.** När HRV ligger under normal variation flera dagar i rad eller senbelastningen ökar för mycket.

---

## Klart

- [x] 2026-11-09 – Planerade pass i kalendern (planerat / genomfört / missat) och "Plan genomförd" i summeringen.
- [x] 2026-11-09 – Synk av planerade pass via Supabase: tabell `planned_workouts`, inloggning, RLS bara egna rader.
- [x] 2026-11-09 – Säkerhetsvarningar i Supabase åtgärdade (`health_metrics` security_invoker, `rls_auto_enable` ej anropbar).
- [x] 2026-11-10 – HRV & Sömn-fliken som återhämtningsrapporten: baslinje, avvikelse, vilopuls, sömn, veckomönster, månadstabell.
- [x] 2026-11-10 – Nya grafer: belastning mot HRV, stress och Body Battery, sömnstadier, läggtider, samband belastning–HRV.
- [x] 2026-11-16 – Mobilapp (PWA): manifest, ikoner, service worker, flikrad i botten. Commit `0245f4c`, pushad.
- [x] 2026-11-16 – Brandfärger, sjudagarssnitt och normal variation i alla diagram. Zonfärgerna kvar som originalet. (Ej committad.)
- [x] 2026-12-11 – Permanent lösning för Garmin-token: ny skyddad tabell `garmin_tokens` i Supabase (bara service_role). `garmin_sync.py` väljer den nyaste av token i Supabase, secret och lokal mapp, provar nästa om Garmin nekar, och sparar den förnyade token tillbaka efter varje körning. `Login to Garmin.bat` laddar upp ny token direkt. `garminconnect` låst till 0.3.22. Otestad i Python (saknas på Macen); tabellåtkomst verifierad. Ej committad.
- [x] (upptäckt 2026-12-11) – GitHub Pages påslaget och repot publikt. Appen svarar på `https://esendurance.github.io/training-data/min_lopar_app/` (version från commit `0245f4c`, utan designändringen).
