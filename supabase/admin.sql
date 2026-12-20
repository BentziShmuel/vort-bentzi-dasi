-- ניהול קיר הברכות: מחיקת ברכות ופתיחה/סגירה של ההקלטה.
-- לפני ההרצה: לשנות את הקוד בשורה שמסומנת ב-!!! לקוד סודי משלכם (לפחות 8 תווים).
-- מדביקים את כל הקובץ ב-Supabase: SQL Editor ← New query ← Run.

create extension if not exists pgcrypto with schema extensions;

-- הגדרות האתר: האם ההקלטה פתוחה
create table if not exists public.site_settings (
  id int primary key default 1 check (id = 1),
  recording_open boolean not null default true
);
insert into public.site_settings (id) values (1) on conflict (id) do nothing;
alter table public.site_settings enable row level security;
drop policy if exists "read settings" on public.site_settings;
create policy "read settings" on public.site_settings for select to anon using (true);
revoke all on public.site_settings from anon, authenticated;
grant select on public.site_settings to anon;

-- הקוד של המנהל, שמור מוצפן. אף אחד מבחוץ לא יכול לקרוא אותו.
create table if not exists public.admin_secret (
  id int primary key default 1 check (id = 1),
  pin_hash text not null
);
alter table public.admin_secret enable row level security;
revoke all on public.admin_secret from anon, authenticated;

-- !!! כאן כותבים את הקוד הסודי במקום  CHANGE-ME  (בין הגרשיים)
insert into public.admin_secret (id, pin_hash)
values (1, extensions.crypt('CHANGE-ME', extensions.gen_salt('bf', 10)))
on conflict (id) do update set pin_hash = excluded.pin_hash;

create or replace function public.is_admin(pin text) returns boolean
language sql security definer stable set search_path = public, extensions as $$
  select coalesce(pin, '') <> 'CHANGE-ME' and char_length(coalesce(pin, '')) >= 6
     and exists (select 1 from public.admin_secret s where s.pin_hash = extensions.crypt(pin, s.pin_hash));
$$;

create or replace function public.recording_is_open() returns boolean
language sql security definer stable set search_path = public as $$
  select coalesce((select recording_open from public.site_settings where id = 1), true);
$$;

create or replace function public.admin_login(pin text) returns boolean
language sql security definer stable set search_path = public as $$
  select public.is_admin(pin);
$$;

create or replace function public.admin_delete_blessing(pin text, bid uuid) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin(pin) then raise exception 'not allowed' using errcode = '42501'; end if;
  delete from public.voice_blessings where id = bid;
  return found;
end $$;

create or replace function public.admin_set_recording(pin text, open boolean) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin(pin) then raise exception 'not allowed' using errcode = '42501'; end if;
  update public.site_settings set recording_open = open where id = 1;
  return open;
end $$;

revoke all on function public.is_admin(text) from public, anon, authenticated;
revoke all on function public.admin_login(text) from public;
revoke all on function public.admin_delete_blessing(text, uuid) from public;
revoke all on function public.admin_set_recording(text, boolean) from public;
grant execute on function public.admin_login(text) to anon;
grant execute on function public.admin_delete_blessing(text, uuid) to anon;
grant execute on function public.admin_set_recording(text, boolean) to anon;
grant execute on function public.recording_is_open() to anon;

-- כשההקלטה סגורה, השרת עצמו חוסם ברכות חדשות והעלאת קבצים
drop policy if exists "add a blessing" on public.voice_blessings;
create policy "add a blessing" on public.voice_blessings
  for insert to anon with check (hidden = false and public.recording_is_open());

drop policy if exists "upload a blessing" on storage.objects;
create policy "upload a blessing" on storage.objects
  for insert to anon
  with check (bucket_id = 'blessings'
              and name ~ '^[0-9a-f-]{36}\.(m4a|webm|ogg|mp3|aac)$'
              and public.recording_is_open());
