/* Pengaturan papan peringkat.
   Isi dua nilai di bawah dari Supabase: Project Settings → API (atau "API Keys").
   - SUPABASE_URL : Project URL, contoh https://abcdxyz.supabase.co
   - SUPABASE_KEY : publishable key (sb_publishable_...) atau anon public key.
   JANGAN pernah memasukkan "service_role" / "secret" key di sini.
   Jika dibiarkan kosong, aplikasi tetap jalan dan peringkat hanya tersimpan di perangkat masing-masing. */
window.TRYOUT_CONFIG = {
  SUPABASE_URL: "",
  SUPABASE_KEY: "",
  TABLE: "skd_scores"
};
