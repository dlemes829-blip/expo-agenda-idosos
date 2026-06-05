-- Supabase schema for Expo agenda idosos
create extension if not exists pgcrypto;

create table if not exists public.expo_agenda_idosos_workspaces (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid,
  name text not null,
  status text not null default 'active',
  created_at timestamptz not null default now()
);

create table if not exists public.expo_agenda_idosos_items (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.expo_agenda_idosos_workspaces(id) on delete cascade,
  title text not null,
  description text,
  status text not null default 'todo',
  amount numeric,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.expo_agenda_idosos_activity (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.expo_agenda_idosos_workspaces(id) on delete cascade,
  actor text not null default 'Agent Nexus',
  event text not null,
  created_at timestamptz not null default now()
);

alter table public.expo_agenda_idosos_workspaces enable row level security;
alter table public.expo_agenda_idosos_items enable row level security;
alter table public.expo_agenda_idosos_activity enable row level security;

create policy "expo_agenda_idosos_workspaces_read" on public.expo_agenda_idosos_workspaces for select using (true);
create policy "expo_agenda_idosos_items_read" on public.expo_agenda_idosos_items for select using (true);
create policy "expo_agenda_idosos_activity_read" on public.expo_agenda_idosos_activity for select using (true);
