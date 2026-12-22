MIN KALENDER – GITHUB PAGES + SUPABASE

Filer
- index.html: kalenderappen, med Supabase-inloggning och synkronisering
- manifest.webmanifest: installationsmetadata
- sw.js: offline-cache för appens filer
- icon.svg, icon-192.webp, icon-512.webp, apple-touch-icon.webp: appikoner
- supabase-setup.sql: databas och säkerhetsregler

1. Skapa databastabellen
Öppna Supabase Dashboard för projektet fjeqhhutwruujylcpikr.
Gå till SQL Editor > New query. Klistra in hela innehållet från
supabase-setup.sql och välj Run.

2. Kontrollera e-postinloggning
I Supabase: Authentication > Providers > Email ska vara aktiverat.
Du kan låta e-postbekräftelse vara aktiverad. Då behöver du bekräfta mejlet
innan du kan logga in. Ställ även in Site URL och Redirect URLs under
Authentication > URL Configuration till din GitHub Pages-adress.
Exempel: https://DITT-GITHUB-NAMN.github.io/DITT-REPO/

3. Lägg upp på GitHub Pages
Skapa ett repository och lägg ALLA filer i den här mappen i repositoryts rot:
index.html, manifest.webmanifest, sw.js, icon.svg, icon-192.webp,
icon-512.webp och apple-touch-icon.webp.
Aktivera GitHub Pages under repository Settings > Pages, välj Deploy from a branch,
branch main och folder /(root).

4. Öppna den publicerade GitHub Pages-adressen
Skapa ett konto med din e-postadress och ett lösenord. Logga sedan in.
Den första inloggningen flyttar kalenderposterna som redan finns i den
webbläsarens lokala lagring till Supabase. Låt första synkroniseringen bli klar
innan du använder kalendern på en annan enhet.

5. Installera
- iPhone/iPad: öppna sidan i Safari > Dela > Lägg till på hemskärmen.
- Android: öppna i Chrome > meny > Installera appen / Lägg till på startskärmen.
- Dator: använd installationsikonen i adressfältet i en kompatibel webbläsare.

Viktigt
- Den publicerbara Supabase-nyckeln ligger i index.html. Det är avsett för
  klientappar; tabellen skyddas av Row Level Security-policys i SQL-filen.
- Dela aldrig en Supabase secret/service_role-nyckel.
- Varje enhet måste logga in med samma konto.
- Den första migreringen tar med lokala poster från den webbläsare där du
  först loggar in. Om kalendern finns på flera enheter, exportera/importera
  från övriga enheter efter att kontot är igång.
- Offlineändringar köas lokalt och skickas när anslutningen återkommer.
