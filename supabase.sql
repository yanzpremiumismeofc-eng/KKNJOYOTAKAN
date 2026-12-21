-- =====================================================================
-- SKEMA DATABASE SUPABASE - DENAH LIVE KKN JOYONTAKAN
-- Jalankan seluruh script ini di Supabase Dashboard -> SQL Editor
-- =====================================================================

-- 1. Tabel Posisi & Status Anggota Real-time
create table if not exists public.map_positions (
  nim text primary key,
  nama text not null,
  x double precision not null default 50,
  y double precision not null default 80,
  status text not null default 'Di Posko',
  note text not null default '',
  updated_at timestamptz not null default now()
);

-- 2. Tabel Chat Koordinasi KKN Real-time
create table if not exists public.map_messages (
  id bigint generated always as identity primary key,
  nim text not null,
  nama text not null,
  message text not null,
  x double precision not null default 50,
  y double precision not null default 80,
  is_sos boolean not null default false,
  created_at timestamptz not null default now()
);

-- 3. Tabel Penanda Lokasi Penting (Rumah Warga, Posko, dll.)
create table if not exists public.map_landmarks (
  id bigint generated always as identity primary key,
  title text not null,
  category text not null default 'Rumah Warga',
  note text not null default '',
  x double precision not null,
  y double precision not null,
  created_by text not null,
  created_at timestamptz not null default now()
);

-- 4. Aktifkan Row Level Security (RLS) & Policy untuk anon key
alter table public.map_positions enable row level security;
alter table public.map_messages enable row level security;
alter table public.map_landmarks enable row level security;

drop policy if exists "Allow public read positions" on public.map_positions;
drop policy if exists "Allow public insert positions" on public.map_positions;
drop policy if exists "Allow public update positions" on public.map_positions;
create policy "Allow public read positions" on public.map_positions for select using (true);
create policy "Allow public insert positions" on public.map_positions for insert with check (true);
create policy "Allow public update positions" on public.map_positions for update using (true);

drop policy if exists "Allow public read messages" on public.map_messages;
drop policy if exists "Allow public insert messages" on public.map_messages;
create policy "Allow public read messages" on public.map_messages for select using (true);
create policy "Allow public insert messages" on public.map_messages for insert with check (true);

drop policy if exists "Allow public read landmarks" on public.map_landmarks;
drop policy if exists "Allow public insert landmarks" on public.map_landmarks;
drop policy if exists "Allow public delete landmarks" on public.map_landmarks;
create policy "Allow public read landmarks" on public.map_landmarks for select using (true);
create policy "Allow public insert landmarks" on public.map_landmarks for insert with check (true);
create policy "Allow public delete landmarks" on public.map_landmarks for delete using (true);

-- 5. Aktifkan Supabase Realtime
alter publication supabase_realtime add table public.map_positions;
alter publication supabase_realtime add table public.map_messages;
alter publication supabase_realtime add table public.map_landmarks;

-- 6. Seed Lokasi Utama & Patokan Awal (Berdasarkan Denah Joyontakan)
insert into public.map_landmarks (title, category, note, x, y, created_by)
values
  ('Basecamp KKN', 'Basecamp', 'Titik utama merah - Basecamp kelompok KKN', 30, 46, 'Sistem'),
  ('Rumah Pak RT', 'Rumah Pak RT', 'Titik utama hijau - Rumah Pak RT', 25, 59, 'Sistem'),
  ('Rumah Ibu Kader', 'Rumah Ibu Kader', 'Titik utama biru - Rumah Ibu Kader', 86, 26, 'Sistem'),
  ('Taman Cerdas Joyontakan', 'Titik Kumpul', 'Titik awal / kumpul tim KKN', 50, 82, 'Sistem'),
  ('Lapangan Jambon', 'Area Kegiatan', 'Area kegiatan warga & olahraga', 62, 81, 'Sistem'),
  ('Tambal Ban Pak Bibit', 'Patokan', 'Patokan jalan barat', 11, 27, 'Sistem')
on conflict do nothing;
