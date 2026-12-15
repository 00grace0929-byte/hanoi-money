-- 在 Supabase SQL Editor 執行一次
create table if not exists public.trip_state (
  id text primary key,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.trip_state enable row level security;

drop policy if exists "authenticated read trip state" on public.trip_state;
drop policy if exists "authenticated insert trip state" on public.trip_state;
drop policy if exists "authenticated update trip state" on public.trip_state;
create policy "authenticated read trip state" on public.trip_state
  for select to authenticated using (true);
create policy "authenticated insert trip state" on public.trip_state
  for insert to authenticated with check (true);
create policy "authenticated update trip state" on public.trip_state
  for update to authenticated using (true) with check (true);

-- 私有收據照片儲存空間（單張上限 10 MB）
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('receipts', 'receipts', false, 10485760,
        array['image/jpeg','image/png','image/webp','image/heic'])
on conflict (id) do update set public = false, file_size_limit = 10485760;

drop policy if exists "shared user read receipts" on storage.objects;
drop policy if exists "shared user upload receipts" on storage.objects;
drop policy if exists "shared user delete receipts" on storage.objects;
create policy "shared user read receipts" on storage.objects
  for select to authenticated using (bucket_id = 'receipts');
create policy "shared user upload receipts" on storage.objects
  for insert to authenticated with check (bucket_id = 'receipts');
create policy "shared user delete receipts" on storage.objects
  for delete to authenticated using (bucket_id = 'receipts');

-- 啟用 trip_state 即時更新；若已加入 publication，略過。
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'trip_state'
  ) then
    alter publication supabase_realtime add table public.trip_state;
  end if;
end $$;
