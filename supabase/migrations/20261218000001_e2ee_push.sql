-- E2EE sonrası mesaj bildirimi (2026-12-18)
-- Sunucu mesaj metnini artık okuyamaz (şifreli): bildirim metni tür ve love_kind
-- üzerinden üretilir, içerik sunucuya açık gitmez.

create or replace function private.on_message_insert()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  partner uuid := private.partner_of(new.couple_id, new.sender_id);
  sender text := private.first_name((select name from public.profiles where id = new.sender_id));
  body text;
begin
  if partner is null then return new; end if;
  if new.type = 'love' then
    perform private.enqueue_push(partner, 'love', 'love', 'VISAL',
      sender || ' ' || case new.love_kind
        when 'miss' then 'seni özledi.'
        when 'kiss' then 'sana bir öpücük gönderdi.'
        when 'home' then 'eve geliyor.'
        when 'coffee' then 'kahve içmek istiyor.'
        when 'call' then 'müsait misin diye soruyor.'
        else 'seni düşünüyor.' end,
      '/chat', 'Yeni mesaj', false, 'chat');
    return new;
  end if;
  body := case new.type
    when 'image' then '📷 Fotoğraf'
    when 'video' then '🎬 Video'
    when 'voice' then '🎤 Sesli mesaj'
    when 'file' then '📎 ' || coalesce(new.media ->> 'name', 'Dosya')
    when 'gif' then 'GIF'
    else 'Yeni mesaj' end;
  perform private.enqueue_push(partner, 'messages', 'message', sender, body, '/chat', 'Yeni mesaj', false, 'chat');
  return new;
end;
$$;
