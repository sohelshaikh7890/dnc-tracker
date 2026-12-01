-- BranchAudit V4: run this entire script in the SQL Editor of a NEW Supabase project.
-- All rows are private to the authenticated user. This does not alter V3 tables.
create extension if not exists pgcrypto;
create table if not exists public.audit_v4_checkpoints (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 unit_name text not null, process text not null check(process in ('Disbursement','Collection')),
 checkpoint_code text not null, checkpoint_name text not null,
 status text not null default 'Pending' check(status in ('Pending','In Progress','Completed','Not Applicable')),
 due_date date, remarks text default '', created_at timestamptz not null default now(), updated_at timestamptz not null default now(),
 unique(user_id,unit_name,checkpoint_code));
create table if not exists public.audit_v4_samples (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 sample_ref text not null, process text not null, unit_name text not null, checkpoint_code text,
 evidence_status text not null default 'Pending', notes text default '', created_at timestamptz not null default now());
create table if not exists public.audit_v4_followups (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 title text not null, unit_name text not null, owner text default '', due_date date,
 status text not null default 'Pending', notes text default '', created_at timestamptz not null default now());
create table if not exists public.audit_v4_activity_log (
 id uuid primary key default gen_random_uuid(), user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
 action text not null, details text default '', created_at timestamptz not null default now());
 do $$ declare t text; begin foreach t in array array['audit_v4_checkpoints','audit_v4_samples','audit_v4_followups','audit_v4_activity_log'] loop
 execute format('alter table public.%I enable row level security',t);
 execute format('drop policy if exists "v4 owner access" on public.%I',t);
 execute format('create policy "v4 owner access" on public.%I for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid())',t);
 end loop; end $$;
create index if not exists audit_v4_checkpoints_user_idx on public.audit_v4_checkpoints(user_id,unit_name,process);
create index if not exists audit_v4_samples_user_idx on public.audit_v4_samples(user_id,created_at desc);
create index if not exists audit_v4_followups_user_idx on public.audit_v4_followups(user_id,due_date);
