# Inloggen met e-mail instellen

Eenmalig, ongeveer 15 minuten. Daarna loggen jullie allebei in met een code per e-mail en zien jullie live elkaars matches. De app is in het Nederlands en het Engels; ieder kiest zelf de taal.

## 1. Supabase-project aanmaken
1. Ga naar [supabase.com](https://supabase.com) en maak een gratis account (inloggen met GitHub kan).
2. **New project**. Naam: `zusje-voor-zoey`. Regio: een Europese, bijvoorbeeld *West EU (Ireland)* of *Central EU (Frankfurt)*. Laat het databasewachtwoord genereren en bewaar het in je wachtwoordmanager.
3. Wacht tot het project klaar is (1–2 minuten).

## 2. Database klaarzetten
1. Open **SQL Editor** → **New query**.
2. Plak de volledige inhoud van [`supabase/schema.sql`](supabase/schema.sql) en klik **Run**. Je moet "Success" zien.

## 3. Alleen jullie twee toegang geven
1. **Authentication → Sign In / Providers**: zet **Allow new users to sign up** uit. Laat de provider **Email** aan staan.
2. **Authentication → Users → Add user → Create new user**:
   - vul jouw e-mailadres in en een willekeurig wachtwoord (dat gebruik je nooit);
   - vink **Auto Confirm User** aan.
3. Herhaal dit voor het e-mailadres van je vrouw.

Wie niet in deze lijst staat, kan niet inloggen, ook niet als hij de link van de app heeft.

## 4. Code in plaats van link in de e-mail
Standaard stuurt Supabase een inloglink. Een link opent op een iPhone in Safari en niet in de app op je beginscherm, dus we gebruiken een code.

**Authentication → Emails → Templates → Magic Link**. De app is Nederlands en Engels, maar Supabase stuurt één versie van de mail, dus het sjabloon is tweetalig:
- Onderwerp: `Je inlogcode / Your login code`
- Bericht (vervang alles):

```html
<p>Je inlogcode voor Zusje voor Zoey / Your login code for A Sister for Zoey:</p>
<p style="font-size:28px;font-weight:bold;letter-spacing:4px">{{ .Token }}</p>
<p>Typ deze code in de app. Hij blijft een uur geldig.<br>
Enter this code in the app. It is valid for one hour.</p>
```

## 5. Zorgen dat de e-mail ook bij je vrouw aankomt
De ingebouwde e-mailservice van Supabase stuurt (op het moment van schrijven) alleen naar e-mailadressen van leden van je Supabase-team, en maar een paar per uur. Je kunt het makkelijkst je eigen Gmail laten versturen:

1. Maak in je Google-account een **app-wachtwoord**: [myaccount.google.com/apppasswords](https://myaccount.google.com/apppasswords). Daarvoor moet tweestapsverificatie aan staan.
2. **Authentication → Emails → SMTP Settings** → *Enable custom SMTP*:
   - Host: `smtp.gmail.com`, Port: `465`
   - Username: je Gmail-adres, Password: het app-wachtwoord
   - Sender email: je Gmail-adres, Sender name: `Zusje voor Zoey`

## 6. Sleutels doorgeven
**Project Settings → API Keys** (of de knop **Connect**). Je hebt twee dingen nodig:
- de **Project URL** (`https://xxxx.supabase.co`);
- de **publishable key** (begint met `sb_publishable_`) of, bij oudere projecten, de **anon public** key.

Stuur die twee in de chat aan Claude, of vul ze zelf in [`config.js`](config.js) in. Ze mogen openbaar zijn: de beveiliging zit in de regels uit stap 2 en 3.

**Gebruik nooit de `secret`- of `service_role`-key.** Die geeft volledige toegang.

## 7. De app online zetten (GitHub Pages)
1. GitHub → deze repo → **Settings → General → Danger Zone → Change visibility → Public**.
2. **Settings → Pages** → Source: *Deploy from a branch* → branch `claude/adoring-allen-xnlqx3`, map `/ (root)` → **Save**.
3. Na een paar minuten staat de app op **https://driezell.github.io/Babyname-Tinder/**.

## 8. Op jullie telefoons
1. Open de link, log in met je e-mailadres en typ de code uit de e-mail.
2. Zet de app op je beginscherm. iPhone: Safari → deelknop → *Zet op beginscherm*. Android: Chrome → ⋮ → *Toevoegen aan startscherm*.
3. Je blijft ingelogd. Rechtsboven staat **live** als jullie gekoppeld zijn.

## Goed om te weten
- **Pauze bij niet gebruiken:** op het gratis plan pauzeert Supabase een project na ongeveer een week zonder activiteit. De app meldt dan dat de database niet bereikbaar is. Zet het project weer aan in het Supabase-dashboard (*Restore project*). Jullie gegevens blijven bewaard, en swipes die je in de tussentijd doet staan veilig op je telefoon tot ze verstuurd kunnen worden.
- **Niets gaat verloren:** de database heeft geen regel om swipes of eigen namen te verwijderen, en de app bewaart swipes per naam. Namen toevoegen of de lijst aanpassen raakt jullie matches niet.
- **Zonder `config.js`** werkt de app ook, zonder inloggen. Dan koppel je via een code in WhatsApp.
