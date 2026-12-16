-- Kapalı beta davet kodları (2026-12-16)
-- Yalnızca geçerli bir davet koduyla hesap açılabilir. Her kod bir çift
-- içindir (en fazla 2 hesap: sen ve partnerin). Kodlar private şemada
-- durur; istemci okuyamaz veya değiştiremez.
--
-- Not: Panelden elle kullanıcı açarken kullanıcı metaverisine
--   {"beta_code": "BETA-..."} eklemek gerekir (kod kotasından düşer).
-- Yeni bir çift eklemek için: insert into private.beta_codes (code) values ('BETA-...');

create table if not exists private.beta_codes (
  code text primary key,
  max_uses int not null default 2,
  uses int not null default 0,
  note text,
  created_at timestamptz not null default now()
);

insert into private.beta_codes (code, max_uses, note) values
  ('BETA-SMQJ-EQWX', 2, 'çift 2'),
  ('BETA-SQTP-A8VR', 2, 'çift 3'),
  ('BETA-G4YE-3H6W', 2, 'çift 4'),
  ('BETA-ZMYT-6FSZ', 2, 'çift 5'),
  ('BETA-3U5R-DLF9', 2, 'çift 6'),
  ('BETA-5WHS-SH58', 2, 'çift 7'),
  ('BETA-MC3D-GN4A', 2, 'yedek kod')
on conflict (code) do nothing;

create or replace function private.check_beta_code()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  kod text := upper(trim(coalesce(new.raw_user_meta_data ->> 'beta_code', '')));
  k private.beta_codes;
begin
  if kod = '' then
    raise exception 'Beta davet kodu gerekli.' using errcode = 'P0001';
  end if;
  select * into k from private.beta_codes where code = kod for update;
  if k is null then
    raise exception 'Beta davet kodu geçersiz.' using errcode = 'P0001';
  end if;
  if k.uses >= k.max_uses then
    raise exception 'Bu beta davet kodu daha önce kullanılmış.' using errcode = 'P0001';
  end if;
  update private.beta_codes set uses = uses + 1 where code = kod;
  return new;
end;
$$;

drop trigger if exists beta_kodu_kontrol on auth.users;
create trigger beta_kodu_kontrol
  before insert on auth.users
  for each row execute function private.check_beta_code();
