-- Uçtan uca şifreleme açık anahtarları (2026-12-17)
-- Özel anahtarlar cihazda kalır; burada yalnızca HERKESE AÇIK anahtarlar tutulur.
-- Eşleşen iki partner birbirinin açık anahtarını görür, çift anahtarı otomatik türetilir.

create table if not exists public.e2ee_public_keys (
  user_id uuid primary key references auth.users (id) on delete cascade,
  public_key text not null,
  updated_at timestamptz not null default now()
);

alter table public.e2ee_public_keys enable row level security;
revoke all on public.e2ee_public_keys from anon;
grant select, insert, update on public.e2ee_public_keys to authenticated;

-- Herkes yalnızca kendi satırını yazar; partnerinin satırını okuyabilir.
drop policy if exists "e2ee_kendi_yaz" on public.e2ee_public_keys;
create policy "e2ee_kendi_yaz" on public.e2ee_public_keys
  for insert to authenticated
  with check (user_id = (select auth.uid()));

drop policy if exists "e2ee_kendi_guncelle" on public.e2ee_public_keys;
create policy "e2ee_kendi_guncelle" on public.e2ee_public_keys
  for update to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "e2ee_oku" on public.e2ee_public_keys;
create policy "e2ee_oku" on public.e2ee_public_keys
  for select to authenticated
  using (
    user_id = (select auth.uid())
    or exists (
      select 1
      from public.couples c
      where c.id = (
        select p.couple_id from public.profiles p where p.id = (select auth.uid())
      )
      and e2ee_public_keys.user_id = any (c.members)
    )
  );
