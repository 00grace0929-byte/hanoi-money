-- 在 Supabase SQL Editor 執行
create table if not exists public.trip_state (
  id text primary key,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.trip_state enable row level security;
drop policy if exists "authenticated read trip state" on public.trip_state;
drop policy if exists "authenticated insert trip state" on public.trip_state;
drop policy if exists "authenticated update trip state" on public.trip_state;
create policy "authenticated read trip state" on public.trip_state for select to authenticated using (true);
create policy "authenticated insert trip state" on public.trip_state for insert to authenticated with check (true);
create policy "authenticated update trip state" on public.trip_state for update to authenticated using (true) with check (true);

insert into storage.buckets (id,name,public,file_size_limit,allowed_mime_types)
values ('receipts','receipts',false,10485760,array['image/jpeg','image/png','image/webp','image/heic'])
on conflict (id) do nothing;

drop policy if exists "shared user read receipts" on storage.objects;
drop policy if exists "shared user upload receipts" on storage.objects;
drop policy if exists "shared user delete receipts" on storage.objects;
create policy "shared user read receipts" on storage.objects for select to authenticated using (bucket_id='receipts');
create policy "shared user upload receipts" on storage.objects for insert to authenticated with check (bucket_id='receipts');
create policy "shared user delete receipts" on storage.objects for delete to authenticated using (bucket_id='receipts');

-- Realtime：在 Dashboard > Database > Publications 將 public.trip_state 加入 supabase_realtime。
