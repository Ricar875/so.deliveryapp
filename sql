create table if not exists corridas(
  id bigint generated always as identity primary key,
  nome text, fone text, orig text, olat float8, olng float8, dest text,
  status text, moto text, mfone text, mlat float8, mlng float8,
  criado timestamptz default now());
alter table corridas
  add column if not exists dlat float8, add column if not exists dlng float8,
  add column if not exists km float8, add column if not exists mins int,
  add column if not exists valor numeric, add column if not exists pgto text,
  add column if not exists nota int;
alter table corridas enable row level security;
drop policy if exists "tudo" on corridas;
create policy "tudo" on corridas for all using (true) with check (true);
