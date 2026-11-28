# Installatie en beheer

De app is in het Nederlands en het Engels; ieder kiest zelf de taal.

## Klaar (gedaan via de Supabase-connector)
- Supabase-project **zusje-voor-zoey** (regio Ierland, gratis plan) in *Driezell's Org*.
- Database, toegangsregels en live updates: [`supabase/schema.sql`](supabase/schema.sql).
- **Gastenlijst**: alleen de twee e-mailadressen in `private.allowed_emails` hebben een account. Andere aanmeldingen worden geweigerd (getest).
- **Inloggen met e-mail en wachtwoord.** Beide accounts zijn aangemaakt met een tijdelijk wachtwoord. Bij de eerste keer inloggen kies je een eigen wachtwoord. Er wordt geen e-mail verstuurd, dus er is geen e-mailinstelling nodig.
- De app is gekoppeld via [`config.js`](config.js) (Project URL en publishable key; die mogen openbaar zijn).
- Getest tegen het echte project: inloggen werkt, een fout wachtwoord en een vreemde aanmelding worden geweigerd, iedereen schrijft alleen in zijn eigen rij, niemand kan swipes wissen, en wie niet is ingelogd ziet niets.

## Nog te doen: de app online zetten (2 klikken, alleen mogelijk door de eigenaar van de repo)
1. GitHub → deze repo → **Settings → General → Danger Zone → Change visibility → Public**.
2. **Settings → Pages** → Source: *Deploy from a branch* → branch `claude/adoring-allen-xnlqx3`, map `/ (root)` → **Save**.

Na een paar minuten staat de app op **https://driezell.github.io/Babyname-Tinder/**.

## Op jullie telefoons
1. Open de link en log in met je e-mailadres en het tijdelijke wachtwoord.
2. Kies een eigen wachtwoord en vul je naam in.
3. Zet de app op je beginscherm. iPhone: Safari → deelknop → *Zet op beginscherm*. Android: Chrome → ⋮ → *Toevoegen aan startscherm*.
4. Je blijft ingelogd. Rechtsboven staat **live** als jullie gekoppeld zijn. Een wachtwoord wijzigen kan onder *Delen*.

## Beheer (Claude kan dit via de Supabase-connector)
**Wachtwoord vergeten:** zet een nieuw tijdelijk wachtwoord in Supabase → **SQL Editor**:
```sql
update auth.users
set encrypted_password = extensions.crypt('nieuw-tijdelijk-wachtwoord', extensions.gen_salt('bf')),
    raw_user_meta_data = raw_user_meta_data || '{"must_change": true}'
where email = 'adres@example.com';
```
De app vraagt dan bij het inloggen om een nieuw eigen wachtwoord.

**Iemand toegang geven:** zet het adres op de gastenlijst (`insert into private.allowed_emails ...`) en maak een account aan zoals hierboven, of laat het Claude doen.

## Goed om te weten
- **Pauze bij niet gebruiken:** op het gratis plan pauzeert Supabase een project na ongeveer een week zonder activiteit. De app meldt dan dat de database niet bereikbaar is. Zet het weer aan in het dashboard (*Restore project*), of vraag het Claude via de connector. De gegevens blijven bewaard, en swipes die je in de tussentijd doet staan veilig op je telefoon.
- **Gratis plan:** maximaal twee actieve projecten. Je project *groceries* is gepauzeerd en telt niet mee.
- **Niets gaat verloren:** de database heeft geen regel om swipes of eigen namen te verwijderen, en de app bewaart swipes per naam.
