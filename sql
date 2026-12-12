create table corridas(
  id bigint generated always as identity primary key,
  nome text, fone text, orig text, olat float8, olng float8, dest text,
  status text, moto text, mfone text, mlat float8, mlng float8,
  criado timestamptz default now());
alter table corridas enable row level security;
create policy "tudo" on corridas for all using (true) with check (true);
