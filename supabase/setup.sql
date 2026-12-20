-- קיר הברכות הקוליות – הגדרה חד-פעמית.
-- מדביקים את כל הקובץ ב-Supabase: SQL Editor ← New query ← Run.

create table if not exists public.voice_blessings (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(name) between 2 and 40 and name !~* '(https?://|www\.|<)'),
  path text not null unique check (path ~ '^[0-9a-f-]{36}\.(m4a|webm|ogg|mp3|aac)$'),
  mime text not null check (char_length(mime) <= 40),
  duration int not null check (duration between 1 and 75),
  hidden boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.voice_blessings enable row level security;

drop policy if exists "read visible blessings" on public.voice_blessings;
create policy "read visible blessings" on public.voice_blessings
  for select to anon using (hidden = false);

drop policy if exists "add a blessing" on public.voice_blessings;
create policy "add a blessing" on public.voice_blessings
  for insert to anon with check (hidden = false);

revoke all on public.voice_blessings from anon;
grant select (id, name, path, duration, created_at) on public.voice_blessings to anon;
grant insert (name, path, mime, duration) on public.voice_blessings to anon;

-- תיקיית אחסון להקלטות: ציבורית להאזנה, עד 3MB לקובץ, אודיו בלבד
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('blessings', 'blessings', true, 3145728,
        array['audio/mp4','audio/webm','audio/ogg','audio/mpeg','audio/aac'])
on conflict (id) do update set public = true, file_size_limit = 3145728,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "upload a blessing" on storage.objects;
create policy "upload a blessing" on storage.objects
  for insert to anon
  with check (bucket_id = 'blessings' and name ~ '^[0-9a-f-]{36}\.(m4a|webm|ogg|mp3|aac)$');
