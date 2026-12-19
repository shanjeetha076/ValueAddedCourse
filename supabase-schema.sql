-- Run once in the Supabase SQL Editor for the ResearchPilot project.
create table if not exists public.research_workspaces (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.research_workspaces enable row level security;
revoke all on public.research_workspaces from anon;
grant select, insert, update on public.research_workspaces to authenticated;
drop policy if exists "Owners can read their workspace" on public.research_workspaces;
drop policy if exists "Owners can create their workspace" on public.research_workspaces;
drop policy if exists "Owners can update their workspace" on public.research_workspaces;
create policy "Owners can read their workspace" on public.research_workspaces for select to authenticated using ((select auth.uid()) = user_id);
create policy "Owners can create their workspace" on public.research_workspaces for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Owners can update their workspace" on public.research_workspaces for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
