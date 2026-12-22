-- Kör hela skriptet i Supabase Dashboard > SQL Editor > New query.
create table if not exists public.calendar_docs (
  user_id uuid not null references auth.users(id) on delete cascade,
  id text not null,
  data jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

alter table public.calendar_docs enable row level security;

-- En inloggad användare kan bara läsa och ändra sina egna kalenderposter.
drop policy if exists "Users can read own calendar docs" on public.calendar_docs;
create policy "Users can read own calendar docs"
  on public.calendar_docs for select to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can insert own calendar docs" on public.calendar_docs;
create policy "Users can insert own calendar docs"
  on public.calendar_docs for insert to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update own calendar docs" on public.calendar_docs;
create policy "Users can update own calendar docs"
  on public.calendar_docs for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

drop policy if exists "Users can delete own calendar docs" on public.calendar_docs;
create policy "Users can delete own calendar docs"
  on public.calendar_docs for delete to authenticated
  using (auth.uid() = user_id);

-- Realtime behövs för att uppdateringar på andra enheter ska visas direkt.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'calendar_docs'
  ) then
    alter publication supabase_realtime add table public.calendar_docs;
  end if;
end $$;
