-- Jalankan sekali di Supabase: menu SQL Editor → New query → tempel → Run.
-- Membuat tabel nilai try out. Siapa pun boleh MEMBACA dan MENAMBAH hasil,
-- tetapi tidak ada yang bisa mengubah atau menghapus hasil orang lain dari halaman web.

create table if not exists public.skd_scores (
  id          bigint generated always as identity primary key,
  device_id   text not null check (char_length(device_id) between 8 and 64),
  nama        text not null check (char_length(nama) between 1 and 40),
  jk          text not null check (jk in ('umum','cumlaude','disabilitas')),
  twk         int  not null check (twk between 0 and 150 and twk % 5 = 0),
  tiu         int  not null check (tiu between 0 and 175 and tiu % 5 = 0),
  tkp         int  not null check (tkp between 0 and 225),
  total       int  not null,
  lulus       boolean not null,
  dur         int  not null check (dur between 0 and 7800000),      -- maks 130 menit (ms)
  created_at  timestamptz not null default now(),
  constraint total_cocok check (total = twk + tiu + tkp)
);

create index if not exists skd_scores_total_idx on public.skd_scores (total desc);

alter table public.skd_scores enable row level security;

drop policy if exists "baca semua" on public.skd_scores;
create policy "baca semua" on public.skd_scores
  for select to anon, authenticated using (true);

drop policy if exists "tambah hasil" on public.skd_scores;
create policy "tambah hasil" on public.skd_scores
  for insert to anon, authenticated with check (true);

grant select, insert on public.skd_scores to anon, authenticated;

-- Untuk menghapus data uji coba atau nama yang tidak pantas, gunakan Table Editor di dashboard Supabase.
-- Untuk mengosongkan peringkat (mis. ganti angkatan):  truncate public.skd_scores;
