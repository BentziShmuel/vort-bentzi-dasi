-- אישורי הגעה: מי מגיע, מי אולי ומי לא יכול.
-- מריצים פעם אחת, אחרי setup.sql ו-admin.sql: SQL Editor ← New query ← Run.
-- אין צורך לשנות כלום בקובץ הזה.

create table if not exists public.rsvps (
  id         uuid primary key default gen_random_uuid(),
  device     uuid not null unique,
  name       text not null check (char_length(btrim(name)) between 2 and 40
                                  and name !~* '(https?:|www\.|<|>)'),
  status     text not null check (status in ('yes', 'maybe', 'no')),
  guests     int  not null default 1 check (guests between 0 and 20),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.rsvps enable row level security;
drop policy if exists "read rsvps" on public.rsvps;
create policy "read rsvps" on public.rsvps for select to anon using (true);
-- כולם רואים את הרשימה, אבל לא את מזהה המכשיר
revoke all on public.rsvps from anon, authenticated;
grant select (id, name, status, guests, created_at, updated_at) on public.rsvps to anon;

-- אישור או שינוי של אישור הגעה. כל מכשיר מעדכן רק את האישור שלו.
create or replace function public.rsvp_submit(device uuid, name text, status text, guests int)
returns uuid language plpgsql security definer set search_path = public as $$
#variable_conflict use_column
declare rid uuid;
begin
  insert into public.rsvps as r (device, name, status, guests)
  values (rsvp_submit.device, btrim(rsvp_submit.name), rsvp_submit.status,
          case when rsvp_submit.status = 'no' then 0 else greatest(1, least(20, coalesce(rsvp_submit.guests, 1))) end)
  on conflict (device) do update
    set name = excluded.name, status = excluded.status, guests = excluded.guests, updated_at = now()
  returning r.id into rid;
  return rid;
end $$;

-- מחיקת אישור הגעה מהרשימה, רק עם הקוד של המנהל
create or replace function public.admin_delete_rsvp(pin text, rid uuid) returns boolean
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin(pin) then raise exception 'not allowed' using errcode = '42501'; end if;
  delete from public.rsvps where id = rid;
  return found;
end $$;

revoke all on function public.rsvp_submit(uuid, text, text, int) from public;
revoke all on function public.admin_delete_rsvp(text, uuid) from public;
grant execute on function public.rsvp_submit(uuid, text, text, int) to anon;
grant execute on function public.admin_delete_rsvp(text, uuid) to anon;
