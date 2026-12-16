# ES Endurance-appen – att göra

Senast uppdaterad: 2026-12-16

Målet är att appen ska gå att använda för kunder, inte bara för Eric.
Bocka av `[x]` när något är klart och skriv datum och en rad om vad som gjordes.
Flytta klara punkter till "Klart" längst ner.

---

## Pågående / ofärdigt från tidigare

- [ ] **Molnsynken: pusha och verifiera.** 2026-12-16: synken fungerar igen från Macen (Python 3.14, `.venv`, `sb_secret_`-nyckel). Inloggning i Supabase (`garmin_tokens`), luckan 7–16 dec ifylld, läggtider sparas. Kvar: pusha commits, låt en schemalagd körning i GitHub Actions gå och kontrollera att den blir grön och att `garmin_tokens.source` blir `sync` med ny tid.
- [ ] **Garmin-synken stod still 2026-12-09 – 2026-12-16** (löst, se ovan). Alla schemalagda körningar misslyckas efter ~10 s vid inloggningen; senaste data i Supabase är 2026-12-08. Troligast har Garmin-token i GitHub-secret `GARMIN_TOKEN_B64` gått ut (ungefär en månad efter exporten). Den permanenta lösningen är byggd och committad (`70f290b`, se Klart 2026-12-11) men inte pushad. Eric använder nu bara Mac (inte Windows). Gör i ordning: 1) pusha i GitHub Desktop, 2) installera Python 3.12+ från python.org, 3) dubbelklicka `mac/1 Installera.command`, `mac/2 Spara Supabase-nyckel.command` (service_role-nyckeln från Supabase → Project Settings → API) och `mac/3 Logga in på Garmin.command` – inloggningen laddas då upp till Supabase, ingen GitHub-secret behöver ändras, 4) kör "Garmin Sync" manuellt i Actions (`--days 14` fyller luckan), 5) kontrollera att raden i `garmin_tokens` i Supabase uppdateras efter körningen.
- [ ] **Byt GitHub-secret `SUPABASE_SERVICE_KEY` till en ny `sb_secret_`-nyckel före tidigt 2027.** Supabase pensionerar de gamla JWT-nycklarna (service_role) då. `garmin_sync.py` klarar båda sorterna sedan 2026-12-16 (Bearer skickas bara för JWT-nycklar). Macen använder redan en `sb_secret_`-nyckel.
- [ ] **Bekräfta i nästa månad att token håller.** Kolla omkring 2027-01-15 att synken fortfarande går och att `garmin_tokens.updated_at` ändras vid varje körning. Om inte: Garmin roterar eller spärrar refresh-token på annat sätt än väntat.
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
  - 2026-12-16: Garmin öppnade sitt utvecklarprogram igen 21 okt 2026. "Starter" är gratis för företag (rapporterat upp till ca 1 000 användare), kräver ansökan med integritetspolicy och affärsmodell, levererar bara data framåt från att kunden kopplar (ingen historik) och bara via push till en publik webhook. "Enterprise" kostar ca 1 000 USD + avgift per aktiv användare (från apr 2027). Källa: sahha.ai med hänvisning till DC Rainmaker; Garmin publicerar inga priser.
  - Open Wearables (openwearables.io) är öppen källkod som man driftar själv. Den ger INTE Garmin-åtkomst – kräver egna Garmin-uppgifter (`GARMIN_CLIENT_ID/SECRET`) och godkännande i Garmins program – men sköter kundernas inloggning och samlar Garmin, Oura, Polar, Suunto, Whoop och Apple Health i ett API. Kräver en egen server som är igång dygnet runt.
  - AI (2026-12-16, enligt sahha.ai): avtalet för de nya nivåerna visas bara för godkända utvecklare. Garmin Internationals publicerade avtal (FRM-0952 Rev. B) har ingen AI-klausul; Kina-versionen kräver AI-transparens och uttryckligt samtycke; en integratör rapporterar att nya avtalet förbjuder att träna eller förbättra egna AI-modeller på Garmin-data. Läs AI-villkoren i det avtal som erbjuds innan Claude används på API-data. Alla som behandlar data ska anges i ansökan (klausul 5.2(o)).
  - Fler klockor (2026-12-16): Eric vill också ha Polar, Suunto och Oura. Var och en kräver egen registrering och egna villkor: Polar AccessLink (gratis, registrerad partner, OAuth, webhooks), Suunto Cloud API (ansökan via apizone.suunto.com, svar inom ca två veckor), Oura API v2 (gratis, OAuth, över 10 användare kräver godkännande från Oura). Med fyra källor talar mycket för ett mellanlager (Open Wearables eller Terra) i stället för fyra egna integrationer. Integritetspolicyn är redan skriven generellt ("for example Garmin").
  - Terra är för dyrt (Eric 2026-12-16). Kvar: Open Wearables självdriftat (Docker Compose: Postgres, Redis, app, Celery-worker; före version 1.0) på liten EU-server, t.ex. Hetzner, med egen domän och HTTPS, plus en brygga in i Supabase eftersom API-nyckeln är administratörsnyckel och inte får ligga i webbläsaren. Alternativ: egna kopplingar i Supabase Edge Functions, en tillverkare i taget (Garmin först).
  - Garmin "Personal API key" (gratis, eget konto, 30 dagar–1 år, ingen ansökan) kan ersätta det inofficiella biblioteket för Erics egen synk. Inte för kunder.
  - Förslag: ansök om Garmin Starter i ES Endurances namn redan nu (tar tid). Välj sedan mellan egen Garmin-mottagare i Supabase (Edge Functions), Open Wearables (fler klockor, mer drift) eller betald mellanhand (Terra, Rook).

## 3. Vardagsfunktioner

- [ ] **6. Inställningar per kund i databasen.** Pulszoner, maxpuls, fartzoner och senbelastningens ankarpunkter ligger i dag i webbläsarens minne. Eric ska kunna ställa in dem efter laktattest.
- [ ] **7. Coachvy.** Kundlista med status (HRV under normal variation, missade pass, hög senbelastning), öppna en kunds dashboard, lägga in planerade pass åt kunden.
- [ ] **8. Egen hosting och adress.** T.ex. `app.esendurance.com` hos Netlify eller Vercel med privat repo.

## 4. GDPR – klart innan första kunden börjar

- [ ] **Garmin Starter-ansökan** – Eric ansöker 2026-12-16. Vänta på svar; läs AI-villkoren i avtalet innan kunder kopplas.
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
- [x] 2026-12-16 – Manuella pass slås ihop med Garmins: Eric lägger in löpbandspass manuellt i `running_activities` (utan `garmin_activity_id`) för att farten ska stämma. Appen slår ihop dem vid laddning med Garmins pass samma dag och sport: manuell distans, tid, fartzoner och senbelastning, Garmins puls, pulszoner och load. Markeras med ✎ i kalendern. Databasen ändras inte. Ej committad.
- [x] 2026-12-16 – Garmin-synken körd från Macen för första gången: inloggning laddad från Supabase och sparad tillbaka, 10 dagars hälsodata och 6 pass in, läggtider fylls (t.ex. 22:42–06:30). `garmin_sync.py` skickar nu Supabase-nyckeln rätt för både gamla JWT-nycklar och nya `sb_secret_`-nycklar.
- [x] 2026-12-16 – Integritetspolicy för appen och klientdata publicerad på engelska: https://www.ericstorvall.com/privacy-policy/ (WordPress-sida 13527). Anthropic/Claude står med som tjänsteleverantör – ändra både policyn och Garmin-ansökan om det ändras.
- [x] 2026-12-16 – Mac-skript i mappen `mac/` som ersätter Windows-`.bat`-filerna: installera (egen Python-miljö `.venv`), spara Supabase-nyckel, logga in på Garmin, synka nu, öppna dashboard. `.venv/` och `.DS_Store` i `.gitignore`. Testat utan Python (felmeddelanden); själva synken körs först när Python 3.12+ är installerat.
- [x] (upptäckt 2026-12-11) – GitHub Pages påslaget och repot publikt. Appen svarar på `https://esendurance.github.io/training-data/min_lopar_app/` (version från commit `0245f4c`, utan designändringen).
