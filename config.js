// Koppeling met Supabase. Vul hier de Project URL en de publishable (of anon) key in,
// uit Supabase: Project Settings → API (of: Connect).
// Deze sleutel mag openbaar zijn: de beveiliging zit in de toegangsregels van de database
// (zie supabase/schema.sql). Zet hier NOOIT de service_role- of secret-key.
// Laat je ze leeg, dan werkt de app zonder inloggen en koppel je via een code.
window.ZOEY_CONFIG = {
  supabaseUrl: '',
  supabaseKey: ''
};
