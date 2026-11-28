# Inloggen met e-mail: status en resterende stappen

De app is in het Nederlands en het Engels; ieder kiest zelf de taal.

## Al gedaan (via de Supabase-connector)
- Supabase-project **zusje-voor-zoey** (regio Ierland, gratis plan), in *Driezell's Org*.
- Database, toegangsregels en live updates: [`supabase/schema.sql`](supabase/schema.sql).
- **Gastenlijst**: alleen e-mailadressen in `private.allowed_emails` kunnen inloggen. De eerste keer inloggen maakt het account vanzelf aan; elk ander adres wordt geweigerd.
- De app is gekoppeld via [`config.js`](config.js) (Project URL en publishable key; die mogen openbaar zijn).
- Getest in de database: een vreemde kan geen account maken, iedereen schrijft alleen in zijn eigen rij, niemand kan swipes wissen, en wie niet is ingelogd ziet niets.

## Wat jij nog moet doen

### 1. E-mailadressen op de gastenlijst
Laat Claude ze toevoegen, of zelf: Supabase → **SQL Editor** →
```sql
insert into private.allowed_emails (email) values ('jij@example.com'), ('partner@example.com');
```
(kleine letters).

### 2. Code in plaats van link in de e-mail (2 minuten)
Een inloglink opent op een iPhone in Safari en niet in de app op je beginscherm, dus we gebruiken een code.

Supabase → project *zusje-voor-zoey* → **Authentication → Emails → Templates**. Pas er twee aan, met dezelfde tekst:
- **Magic Link**: voor inloggen als je al een account hebt;
- **Confirm signup**: voor de allereerste keer inloggen.

Onderwerp: `Je inlogcode / Your login code`

Bericht (vervang alles):
```html
<p>Je inlogcode voor Zusje voor Zoey / Your login code for A Sister for Zoey:</p>
<p style="font-size:28px;font-weight:bold;letter-spacing:4px">{{ .Token }}</p>
<p>Typ deze code in de app. Hij blijft een uur geldig.<br>
Enter this code in the app. It is valid for one hour.</p>
```

### 3. Zorgen dat de e-mail ook bij je vrouw aankomt (kies één)
De ingebouwde e-mailservice van Supabase stuurt (op het moment van schrijven) alleen naar leden van je Supabase-team, en maar een paar per uur.
- **Makkelijkst:** nodig haar uit in je team: Supabase → **Organization settings → Team → Invite**. Ze moet de uitnodiging accepteren. Ze ziet dan ook het dashboard.
- **Netter:** laat je eigen Gmail de mails versturen:
  1. maak een app-wachtwoord op [myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords) (tweestapsverificatie moet aan staan);
  2. ga naar **Authentication → Emails → SMTP Settings** en zet *custom SMTP* aan met host `smtp.gmail.com`, port `465`, je Gmail-adres als gebruiker en afzender, het app-wachtwoord, en afzendernaam `Zusje voor Zoey`.

  Typ het app-wachtwoord alleen in het dashboard, nooit in een chat.

### 4. De app online zetten (GitHub Pages)
1. GitHub → deze repo → **Settings → General → Danger Zone → Change visibility → Public**.
2. **Settings → Pages** → Source: *Deploy from a branch* → branch `claude/adoring-allen-xnlqx3`, map `/ (root)` → **Save**.
3. Na een paar minuten staat de app op **https://driezell.github.io/Babyname-Tinder/**.

### 5. Op jullie telefoons
1. Open de link, vul je e-mailadres in en typ de code uit de e-mail.
2. Zet de app op je beginscherm. iPhone: Safari → deelknop → *Zet op beginscherm*. Android: Chrome → ⋮ → *Toevoegen aan startscherm*.
3. Je blijft ingelogd. Rechtsboven staat **live** als jullie gekoppeld zijn.

## Goed om te weten
- **Pauze bij niet gebruiken:** op het gratis plan pauzeert Supabase een project na ongeveer een week zonder activiteit. De app meldt dan dat de database niet bereikbaar is. Zet het project weer aan in het dashboard (*Restore project*), of vraag het Claude via de connector. De gegevens blijven bewaard, en swipes die je in de tussentijd doet staan veilig op je telefoon.
- **Gratis plan:** maximaal twee actieve projecten. Je project *groceries* is gepauzeerd en telt niet mee.
- **Niets gaat verloren:** de database heeft geen regel om swipes of eigen namen te verwijderen, en de app bewaart swipes per naam.
