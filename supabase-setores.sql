-- Cole no Supabase: SQL Editor > New query > Run
alter table public.workspace_members add column if not exists sector text;
create table if not exists public.sector_data(
  owner uuid not null references auth.users(id) on delete cascade,
  sector text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key(owner,sector)
);
alter table public.sector_data enable row level security;
grant select,insert,update,delete on public.sector_data to authenticated;
drop policy if exists "dono gerencia setores" on public.sector_data;
drop policy if exists "membro le setor" on public.sector_data;
drop policy if exists "lider cria setor" on public.sector_data;
drop policy if exists "lider atualiza setor" on public.sector_data;
create policy "dono gerencia setores" on public.sector_data for all using (auth.uid()=owner) with check (auth.uid()=owner);
create policy "membro le setor" on public.sector_data for select using (exists(select 1 from public.workspace_members m where m.workspace=sector_data.owner and lower(m.email)=lower(auth.jwt()->>'email') and (m.sector=sector_data.sector or sector_data.sector='*')));
create policy "lider cria setor" on public.sector_data for insert with check (exists(select 1 from public.workspace_members m where m.workspace=sector_data.owner and m.role='LIDER' and m.sector=sector_data.sector and lower(m.email)=lower(auth.jwt()->>'email')));
create policy "lider atualiza setor" on public.sector_data for update
  using (exists(select 1 from public.workspace_members m where m.workspace=sector_data.owner and m.role='LIDER' and m.sector=sector_data.sector and lower(m.email)=lower(auth.jwt()->>'email')))
  with check (exists(select 1 from public.workspace_members m where m.workspace=sector_data.owner and m.role='LIDER' and m.sector=sector_data.sector and lower(m.email)=lower(auth.jwt()->>'email')));
-- fecha o acesso antigo: so o dono le a tabela workspaces
drop policy if exists "dono ou equipe le" on public.workspaces;
drop policy if exists "dono ou lider atualiza" on public.workspaces;
drop policy if exists "dono le" on public.workspaces;
drop policy if exists "dono atualiza" on public.workspaces;
create policy "dono le" on public.workspaces for select using (auth.uid()=owner);
create policy "dono atualiza" on public.workspaces for update using (auth.uid()=owner) with check (auth.uid()=owner);
