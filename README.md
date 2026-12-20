# Albano träningslogg

Träningslogg i Notes-stil. Varje ändring sparas med datum och visas i grafer.

Live: https://bbunkern.github.io/albano-traningslogg/

## Filer
- `index.html` – hela sidan
- `supabase.js` – Supabase-klienten (v2.120.0, från npm)
- `supabase.sql` – tabellen och säkerhetsregler, körs en gång i Supabase
- `seed.json` – startvärden från Notes, läggs in med en knapp första gången

## Lagring
Utan Supabase-nycklar sparas loggen i webbläsaren på enheten (lokalt läge). Använd "Kopiera all data" i menyn som säkerhetskopia och "Importera data" för att flytta till en annan enhet.

## Synk mellan enheter (valfritt)
1. Kör `supabase.sql` i Supabase SQL Editor.
2. Authentication → Sign In / Providers → Email: stäng av "Confirm email" (eller sätt Site URL till live-adressen).
3. Fyll i `SUPABASE_URL` och `SUPABASE_KEY` (anon public key) i `index.html`.
4. Settings → Pages i GitHub: Deploy from branch `main`, mapp `/ (root)`.
