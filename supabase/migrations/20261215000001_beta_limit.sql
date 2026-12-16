-- Kapalı beta sınırı: en fazla 7 aktif çift (2026-12-15)
-- Eşleşme isteği oluşturulurken ve kabul edilirken kontrol edilir.
-- Arşivlenmiş (ayrılmış) çiftler sayılmaz; verileri 30 gün içinde silinir.

create or replace function public.request_pairing(p_code text)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
  inv private.invites;
  me public.profiles;
  inviter public.profiles;
  req_id uuid;
  norm text := upper(trim(coalesce(p_code, '')));
begin
  if uid is null then raise exception 'Giriş yapmalısınız.' using errcode = '28000'; end if;

  -- Kapalı beta sınırı (7 çift)
  if (select count(*) from public.couples where status = 'active') >= 7 then
    raise exception 'Beta doldu: şu an yeni çift kabul etmiyoruz.' using errcode = 'P0001';
  end if;

  if norm !~ '^VISAL-[A-HJ-NP-Z2-9]{5}$' then
    raise exception 'Kod geçersiz.' using errcode = 'P0001';
  end if;
  select * into inv from private.invites where code = norm;
  if inv is null or inv.used or inv.expires_at < now() then
    raise exception 'Bu kod geçersiz veya süresi dolmuş.' using errcode = 'P0001';
  end if;
  if inv.user_id = uid then raise exception 'Kendi kodunuzu giremezsiniz.' using errcode = 'P0001'; end if;
  select * into me from public.profiles where id = uid;
  select * into inviter from public.profiles where id = inv.user_id;
  if me.couple_id is not null then raise exception 'Zaten bir partnerle eşleşmişsiniz.' using errcode = 'P0001'; end if;
  if inviter.couple_id is not null then
    raise exception 'Bu kullanıcı başka biriyle eşleşmiş.' using errcode = 'P0001';
  end if;

  update public.pair_requests set status = 'cancelled', updated_at = now()
    where from_uid = uid and status = 'pending';
  insert into public.pair_requests (from_uid, from_name, from_photo, to_uid, to_name, code)
    values (uid, me.name, me.photo_url, inviter.id, inviter.name, norm)
    returning id into req_id;

  perform private.enqueue_push(inviter.id, 'pairing', 'pairing', 'Eşleşme isteği',
    private.first_name(me.name) || ' sizinle VISAL''da eşleşmek istiyor.',
    '/pairing/request/' || req_id, 'Yeni bir eşleşme isteği', true);

  return jsonb_build_object('requestId', req_id, 'inviterName', inviter.name);
end;
$$;

create or replace function public.respond_pairing(p_request_id uuid, p_accept boolean)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
  r public.pair_requests;
  a public.profiles;
  b public.profiles;
  cid uuid;
begin
  if uid is null then raise exception 'Giriş yapmalısınız.' using errcode = '28000'; end if;
  select * into r from public.pair_requests where id = p_request_id for update;
  if r is null or r.to_uid <> uid then raise exception 'Bu istek size ait değil.' using errcode = '42501'; end if;
  if r.status <> 'pending' then raise exception 'Bu istek artık geçerli değil.' using errcode = 'P0001'; end if;

  if not coalesce(p_accept, false) then
    update public.pair_requests set status = 'rejected', updated_at = now() where id = r.id;
    perform private.enqueue_push(r.from_uid, 'pairing', 'pairing', 'Eşleşme isteği',
      private.first_name(r.to_name) || ' isteğinizi kabul etmedi.', '/pairing', null, true);
    return jsonb_build_object('ok', true);
  end if;

  -- İki profili sabit sırayla kilitle (kilitlenme olmaması için).
  perform 1 from public.profiles where id in (r.to_uid, r.from_uid) order by id for update;
  select * into a from public.profiles where id = r.to_uid;
  select * into b from public.profiles where id = r.from_uid;
  if a.couple_id is not null or b.couple_id is not null then
    update public.pair_requests set status = 'expired', updated_at = now() where id = r.id;
    raise exception 'Taraflardan biri zaten eşleşmiş.' using errcode = 'P0001';
  end if;

  -- Kapalı beta sınırı (7 çift)
  if (select count(*) from public.couples where status = 'active') >= 7 then
    update public.pair_requests set status = 'expired', updated_at = now() where id = r.id;
    raise exception 'Beta doldu: şu an yeni çift kabul etmiyoruz.' using errcode = 'P0001';
  end if;

  insert into public.couples (members) values (array[a.id, b.id]) returning id into cid;
  insert into public.couple_members (couple_id, user_id, name, photo_url, birthday, mood_visible)
  values
    (cid, a.id, a.name, a.photo_url, a.birthday, coalesce((a.settings -> 'privacy' ->> 'moodVisible')::boolean, true)),
    (cid, b.id, b.name, b.photo_url, b.birthday, coalesce((b.settings -> 'privacy' ->> 'moodVisible')::boolean, true));
  update public.profiles set couple_id = cid where id in (a.id, b.id);
  update public.pair_requests set status = 'accepted', couple_id = cid, updated_at = now() where id = r.id;
  update private.invites set used = true where code = r.code;
  update public.pair_requests set status = 'expired', updated_at = now()
    where status = 'pending' and (to_uid in (a.id, b.id) or from_uid in (a.id, b.id));

  perform private.enqueue_push(b.id, 'pairing', 'pairing', 'Artık burası ikinize ait 💞',
    private.first_name(a.name) || ' eşleşme isteğinizi kabul etti.', '/home', null, true);
  return jsonb_build_object('coupleId', cid);
end;
$$;
