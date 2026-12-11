-- Cole no Supabase: SQL Editor > New query > Run
create table if not exists public.workspace_members(
  id uuid primary key default gen_random_uuid(),
  workspace uuid not null references auth.users(id) on delete cascade,
  email text not null,
  role text not null check (role in ('LIDER','COLAB')),
  created_at timestamptz not null default now(),
  unique(workspace,email)
);
alter table public.workspace_members enable row level security;
drop policy if exists "dono gerencia equipe" on public.workspace_members;
drop policy if exists "membro ve o proprio convite" on public.workspace_members;
create policy "dono gerencia equipe" on public.workspace_members for all using (auth.uid()=workspace) with check (auth.uid()=workspace);
create policy "membro ve o proprio convite" on public.workspace_members for select using (lower(email)=lower(auth.jwt()->>'email'));
grant select,insert,update,delete on public.workspace_members to authenticated;
drop policy if exists "dono le" on public.workspaces;
drop policy if exists "dono atualiza" on public.workspaces;
drop policy if exists "dono ou equipe le" on public.workspaces;
drop policy if exists "dono ou lider atualiza" on public.workspaces;
create policy "dono ou equipe le" on public.workspaces for select using (
  auth.uid()=owner or exists(select 1 from public.workspace_members m where m.workspace=workspaces.owner and lower(m.email)=lower(auth.jwt()->>'email')));
create policy "dono ou lider atualiza" on public.workspaces for update
  using (auth.uid()=owner or exists(select 1 from public.workspace_members m where m.workspace=workspaces.owner and m.role='LIDER' and lower(m.email)=lower(auth.jwt()->>'email')))
  with check (auth.uid()=owner or exists(select 1 from public.workspace_members m where m.workspace=workspaces.owner and m.role='LIDER' and lower(m.email)=lower(auth.jwt()->>'email')));
