-- Paani Alert cloud tables compatible with the existing six-table database.
-- This deliberately uses pa_cloud_* names to avoid changing existing tables.

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create or replace function public.is_paani_admin()
returns boolean language sql stable security definer set search_path = public
as $$ select exists (select 1 from public.admin_users where user_id = auth.uid()); $$;

create table if not exists public.pa_cloud_reports (
  id text primary key,
  payload jsonb not null,
  created_at timestamptz not null default now()
);
create table if not exists public.pa_cloud_tanker_requests (
  id text primary key,
  payload jsonb not null,
  created_at timestamptz not null default now()
);
create table if not exists public.pa_cloud_quality_reports (
  id text primary key,
  payload jsonb not null,
  created_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;
alter table public.pa_cloud_reports enable row level security;
alter table public.pa_cloud_tanker_requests enable row level security;
alter table public.pa_cloud_quality_reports enable row level security;

drop policy if exists "admin can read own membership" on public.admin_users;
create policy "admin can read own membership" on public.admin_users
  for select to authenticated using (user_id = auth.uid());

do $$ begin
  if not exists(select 1 from pg_policies where schemaname='public' and tablename='pa_cloud_reports' and policyname='public submit pa reports') then
    create policy "public submit pa reports" on public.pa_cloud_reports for insert to anon, authenticated with check (true);
  end if;
  if not exists(select 1 from pg_policies where schemaname='public' and tablename='pa_cloud_reports' and policyname='admin manage pa reports') then
    create policy "admin manage pa reports" on public.pa_cloud_reports for all to authenticated using (public.is_paani_admin()) with check (public.is_paani_admin());
  end if;
  if not exists(select 1 from pg_policies where schemaname='public' and tablename='pa_cloud_tanker_requests' and policyname='public submit pa tanker requests') then
    create policy "public submit pa tanker requests" on public.pa_cloud_tanker_requests for insert to anon, authenticated with check (true);
  end if;
  if not exists(select 1 from pg_policies where schemaname='public' and tablename='pa_cloud_tanker_requests' and policyname='admin manage pa tanker requests') then
    create policy "admin manage pa tanker requests" on public.pa_cloud_tanker_requests for all to authenticated using (public.is_paani_admin()) with check (public.is_paani_admin());
  end if;
  if not exists(select 1 from pg_policies where schemaname='public' and tablename='pa_cloud_quality_reports' and policyname='public submit pa quality reports') then
    create policy "public submit pa quality reports" on public.pa_cloud_quality_reports for insert to anon, authenticated with check (true);
  end if;
  if not exists(select 1 from pg_policies where schemaname='public' and tablename='pa_cloud_quality_reports' and policyname='admin manage pa quality reports') then
    create policy "admin manage pa quality reports" on public.pa_cloud_quality_reports for all to authenticated using (public.is_paani_admin()) with check (public.is_paani_admin());
  end if;
end $$;

-- Private photo bucket. Existing bucket is retained if already configured.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('complaint-photos', 'complaint-photos', false, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public=false, file_size_limit=5242880;

drop policy if exists "citizens upload complaint photos" on storage.objects;
create policy "citizens upload complaint photos" on storage.objects for insert to anon, authenticated
  with check (bucket_id = 'complaint-photos');
drop policy if exists "admins read complaint photos" on storage.objects;
create policy "admins read complaint photos" on storage.objects for select to authenticated
  using (bucket_id = 'complaint-photos' and public.is_paani_admin());
drop policy if exists "admins update complaint photos" on storage.objects;
create policy "admins update complaint photos" on storage.objects for update to authenticated
  using (bucket_id = 'complaint-photos' and public.is_paani_admin())
  with check (bucket_id = 'complaint-photos' and public.is_paani_admin());
drop policy if exists "admins delete complaint photos" on storage.objects;
create policy "admins delete complaint photos" on storage.objects for delete to authenticated
  using (bucket_id = 'complaint-photos' and public.is_paani_admin());
