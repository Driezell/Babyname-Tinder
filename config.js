// Koppeling met Supabase. Vul hier de Project URL en de publishable (of anon) key in,
// uit Supabase: Project Settings → API (of: Connect).
// Deze sleutel mag openbaar zijn: de beveiliging zit in de toegangsregels van de database
// (zie supabase/schema.sql). Zet hier NOOIT de service_role- of secret-key.
// Laat je ze leeg, dan werkt de app zonder inloggen en koppel je via een code.
// Wie mag inloggen, staat in de gastenlijst private.allowed_emails (zie supabase/schema.sql).
window.ZOEY_CONFIG = {
  supabaseUrl: 'https://kkpkdkatfwgrgoqeuxne.supabase.co',
  supabaseKey: 'sb_publishable_t8aVuVNZBCnL9c0dX6C7_g_swzG46Gs'
};
