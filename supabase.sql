-- Cole no Supabase: SQL Editor > New query > Run
create table if not exists public.workspaces(
  owner uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.workspaces enable row level security;
create policy "dono le" on public.workspaces for select using (auth.uid()=owner);
create policy "dono cria" on public.workspaces for insert with check (auth.uid()=owner);
create policy "dono atualiza" on public.workspaces for update using (auth.uid()=owner) with check (auth.uid()=owner);
