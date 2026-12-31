create table public.sections (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null check (name in ('about','evidence','quiz','interview','trial','report','radar','results')),
  data jsonb not null default '{}'::jsonb check (octet_length(data::text) < 1000000),
  updated_at timestamptz not null default now(),
  primary key (user_id, name)
);
alter table public.sections enable row level security;
alter table public.sections force row level security;
revoke all on public.sections from anon, authenticated;
grant select, insert, update, delete on public.sections to authenticated;
create policy "read own" on public.sections for select to authenticated using ((select auth.uid()) = user_id);
create policy "add own" on public.sections for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "change own" on public.sections for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "delete own" on public.sections for delete to authenticated using ((select auth.uid()) = user_id);

-- Lets a signed-in person remove their own account; their sections go with it.
create function public.delete_my_account() returns void language sql security definer set search_path = '' as $$
  delete from auth.users where id = (select auth.uid());
$$;
revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
