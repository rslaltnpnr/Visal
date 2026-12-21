-- Eski düz metin mesajların şifrelenebilmesi için göç RPC'si (2026-12-21)
-- Mesajlar istemciden doğrudan güncellenemediği için bu fonksiyon gerekir.
-- Kurallar:
--   * Yalnızca mesajın göndereni kendi mesajını güncelleyebilir.
--   * Metin zaten şifreliyse ("e2e:" öneki) hiçbir şey yapılmaz.
--   * Yeni metin şifreli biçimde olmalıdır (istemci cihazda şifreler).
create or replace function public.migrate_message_text(p_id uuid, p_text text)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  m public.messages;
begin
  if auth.uid() is null then raise exception 'Giriş yapmalısınız.' using errcode = '28000'; end if;
  select * into m from public.messages where id = p_id for update;
  if m is null or m.sender_id <> auth.uid() then
    raise exception 'Bu mesaj size ait değil.' using errcode = '42501';
  end if;
  -- Yalnızca henüz şifrelenmemiş metin taşınır.
  if m.text is not null and m.text like 'e2e:%' then return; end if;
  if p_text is null or p_text not like 'e2e:%' then
    raise exception 'Göç verisi şifreli olmalı.' using errcode = 'P0001';
  end if;
  update public.messages set text = p_text where id = p_id;
end;
$$;

grant execute on function public.migrate_message_text(uuid, text) to authenticated;
