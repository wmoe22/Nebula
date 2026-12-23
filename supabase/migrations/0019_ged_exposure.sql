-- Account-owned, append-only exposure. A duplicate from another device is harmless.
create table public.ged_exposure (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  exposure_key text not null check (length(exposure_key) between 1 and 500),
  primary key (user_id, exposure_key)
);
alter table public.ged_exposure enable row level security;
revoke all on public.ged_exposure from public, anon, authenticated;
grant select, insert on public.ged_exposure to authenticated;
create policy own_ged_exposure_read on public.ged_exposure for select
  to authenticated using (user_id = (select auth.uid()));
create policy own_ged_exposure_insert on public.ged_exposure for insert
  to authenticated with check (user_id = (select auth.uid()));
