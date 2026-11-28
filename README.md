# Zusje voor Zoey

Tinder-achtige babynamen-app voor twee telefoons, in het Nederlands en het Engels. Swipe rechts (ja), links (nee) of omhoog (topfavoriet). Namen die jullie allebei leuk vinden worden een match.

- 1029 meisjesnamen. 705 klinken in het Nederlands en Engels gelijk; 324 hebben een klein verschil (klinker, klemtoon, u, eind-e, V/W of th), dat op de kaart staat. In de app kun je de tweede groep uitzetten.

## Gebruiken
- **Met inloggen (aanbevolen):** jullie loggen allebei in met e-mailadres en wachtwoord en zien elkaars matches live. Het Supabase-project staat klaar; de resterende stappen staan in [SETUP.md](SETUP.md).
- **Zonder inloggen:** laat `config.js` leeg. Swipes blijven op je telefoon en jullie koppelen via een code in WhatsApp.

## Bestanden
- `index.html`: de app.
- `names.js`: de namenlijst.
- `names-en.js`: Engelse vertaling van herkomst en betekenis. Een ontbrekende vertaling valt terug op het Nederlands.
- `names-zh.js`: Chinese schrijfwijze (vereenvoudigde karakters) per naam; de pinyin wordt per teken uit een tabel opgebouwd.
- `config.js`: Supabase-adres en publieke sleutel.
- `supabase/schema.sql`: database en toegangsregels.

## Namen toevoegen zonder dat matches verdwijnen
- **In de app:** Matches → "Zelf een naam bedacht?". De naam komt bij je favorieten en bovenaan de stapel van je partner (live, of via de code).
- **In de lijst:** zet nieuwe regels in `names.js` (`Naam|Herkomst|Betekenis`, plus `|code` bij een klein uitspraakverschil). Swipes worden per naam bewaard, niet per positie, en namen die uit de lijst verdwijnen blijven in je favorieten en matches staan. Volgorde, toevoegen of corrigeren kan dus veilig.

