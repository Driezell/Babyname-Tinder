# Zusje voor Zoey

Tinder-achtige babynamen-app voor twee telefoons. Swipe rechts (ja), links (nee) of omhoog (topfavoriet). Namen die jullie allebei leuk vinden worden een match.

- `index.html`: de app, zonder build-stap.
- `names.js`: 1029 meisjesnamen. 705 klinken in het Nederlands en Engels gelijk; 324 hebben een klein verschil (klinker, klemtoon, u, eind-e, V/W of th), dat op de kaart staat. In de app kun je de tweede groep uitzetten.

## Gebruiken
- **Als Claude-pagina:** de swipes van iedereen die de gedeelde pagina opent worden live vergeleken.
- **Als losse website (GitHub Pages, vereist een publieke repo of GitHub Pro):** Settings → Pages → deploy from branch. Swipes blijven op je telefoon bewaard; koppelen gaat via een code of link die je per WhatsApp stuurt.

## Namen toevoegen zonder dat matches verdwijnen
- **In de app:** Matches → "Zelf een naam bedacht?". De naam komt bij je favorieten en bovenaan de stapel van je partner (live, of via de code).
- **In de lijst:** zet nieuwe regels in `names.js` (`Naam|Herkomst|Betekenis`, plus `|code` bij een klein uitspraakverschil). Swipes worden per naam bewaard, niet per positie, en namen die uit de lijst verdwijnen blijven in je favorieten en matches staan. Volgorde, toevoegen of corrigeren kan dus veilig.

