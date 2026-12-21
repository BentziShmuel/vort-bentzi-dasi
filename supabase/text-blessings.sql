-- קיר הברכות הכתובות.
-- מריצים פעם אחת: SQL Editor ← New query ← Run. אין צורך לשנות כלום בקובץ.

create table if not exists public.text_blessings (
  id         uuid primary key default gen_random_uuid(),
  name       text not null check (char_length(btrim(name)) between 2 and 40
                                  and name !~* '(https?:|www\.|<|>)'),
  message    text not null check (char_length(btrim(message)) between 2 and 600
                                  and message !~* '(https?:|www\.)'),
  style      smallint not null default 0 check (style between 0 and 3),
  hidden     boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.text_blessings enable row level security;
revoke all on public.text_blessings from anon, authenticated;
grant select (id, name, message, style, created_at) on public.text_blessings to anon;
grant insert (name, message, style) on public.text_blessings to anon;

drop policy if exists "read text blessings" on public.text_blessings;
create policy "read text blessings" on public.text_blessings
  for select to anon using (hidden = false);

-- כשהכתיבה סגורה (בכפתור במצב ניהול), השרת עצמו חוסם ברכות חדשות
drop policy if exists "add a text blessing" on public.text_blessings;
create policy "add a text blessing" on public.text_blessings
  for insert to anon with check (hidden = false and public.recording_is_open());

-- מחיקת ברכה, רק עם הקוד של המנהל
create or replace function public.admin_delete_text_blessing(pin text, bid uuid) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin(pin) then raise exception 'not allowed' using errcode = '42501'; end if;
  delete from public.text_blessings where id = bid;
  return found;
end $$;
revoke all on function public.admin_delete_text_blessing(text, uuid) from public;
grant execute on function public.admin_delete_text_blessing(text, uuid) to anon;
