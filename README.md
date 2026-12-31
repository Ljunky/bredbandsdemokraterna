# Valsajt

Statisk sajt utan byggsteg. `index.html` är startsidan, nyheterna har varsin sida och `spel/` är spelet.

## Databas

`SUPABASE_URL` och `SUPABASE_KEY` står i `index.html`. Använd bara den publika nyckeln (publishable eller anon).
Rösterna ligger i tabellen `bbd_roster` och tipsen till Visselblåsaren i `bbd_tips`.

**Godkänna tips:** Table Editor, `bbd_tips`, sätt `godkand` till `true`. Sätt tillbaka `false` för att dölja tipset.

**Nollställa räknaren före start:** kör `update public.bbd_roster set antal = 0 where id = 1;` i SQL Editor.

## Bilder

Alla bilder ligger i `bilder/`. Byt en bild genom att ersätta filen med samma namn.
`topp-1.webp` till `topp-5.webp` är stående 4:5 (barfota, sandaler, kostym, päls, kung), `lank.jpg` är 1200 x 630 och övriga är 16:9.
