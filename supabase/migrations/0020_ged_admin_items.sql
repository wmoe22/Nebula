create table public.ged_admin_items (
  id text primary key check (length(id) between 1 and 200),
  item jsonb not null check (
    jsonb_typeof(item) = 'object'
    and coalesce(item->>'status', '') in ('draft', 'in_review', 'approved', 'retired')
  ),
  source_key text unique check (length(source_key) between 1 and 200),
  revision integer not null default 1,
  updated_at timestamptz not null default now(),
  updated_by uuid
);

create table public.ged_admin_specs (
  id text primary key check (length(id) between 1 and 200),
  spec jsonb not null check (jsonb_typeof(spec) = 'object'),
  revision integer not null default 1,
  updated_at timestamptz not null default now(),
  updated_by uuid
);

create function public.set_ged_admin_audit()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if tg_op = 'INSERT' then
    new.revision := 1;
  else
    new.revision := old.revision + 1;
  end if;
  new.updated_at := now();
  new.updated_by := auth.uid();
  return new;
end;
$$;

create function public.check_ged_admin_item_workflow()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
  actor text := auth.uid()::text;
  item_status text := new.item->>'status';
begin
  if tg_op = 'INSERT' then
    if actor is null or new.item->>'authorId' is distinct from actor
       or item_status is distinct from 'draft' then
      raise exception 'New items must be drafts owned by the signed-in author' using errcode = '23514';
    end if;
    return new;
  end if;

  if new.item->>'authorId' is distinct from old.item->>'authorId' then
    raise exception 'The original author cannot be changed' using errcode = '23514';
  end if;
  if item_status = 'approved' then
    if old.item->>'status' = 'approved' then
      if new.item is distinct from old.item or new.source_key is distinct from old.source_key then
        raise exception 'Reopen the approved item before editing it' using errcode = '23514';
      end if;
    else
      if old.item->>'status' is distinct from 'in_review'
         or actor is null or actor = new.item->>'authorId'
         or new.item->>'reviewerId' is distinct from actor
         or coalesce(btrim(new.item->>'independentAnswer'), '') = '' then
        raise exception 'Approval requires an item in review, an independent reviewer and their answer' using errcode = '23514';
      end if;
      if (new.item - array['status', 'reviewerId', 'independentAnswer', 'reviewer'])
          is distinct from (old.item - array['status', 'reviewerId', 'independentAnswer', 'reviewer'])
         or new.source_key is distinct from old.source_key then
        raise exception 'Reopen the item to change the reviewed content' using errcode = '23514';
      end if;
      if new.item->>'format' = 'short' then
        if not coalesce((new.item#>'{solution,accepted}') ? (new.item->>'independentAnswer'), false) then
          raise exception 'The independent answer must match an accepted answer' using errcode = '23514';
        end if;
      elsif new.item->>'format' is distinct from 'essay'
            and new.item->>'independentAnswer' is distinct from new.item#>>'{solution,answer}' then
        raise exception 'The independent answer must match the answer key' using errcode = '23514';
      end if;
    end if;
  end if;
  return new;
end;
$$;

create trigger ged_admin_items_audit
before insert or update on public.ged_admin_items
for each row execute function public.set_ged_admin_audit();

create trigger ged_admin_items_workflow
before insert or update on public.ged_admin_items
for each row execute function public.check_ged_admin_item_workflow();

create trigger ged_admin_specs_audit
before insert or update on public.ged_admin_specs
for each row execute function public.set_ged_admin_audit();

alter table public.ged_admin_items enable row level security;
alter table public.ged_admin_specs enable row level security;
revoke all on public.ged_admin_items, public.ged_admin_specs from public, anon, authenticated;
grant select on public.ged_admin_items, public.ged_admin_specs to authenticated;
grant insert (id, item, source_key), update (item, source_key)
on public.ged_admin_items to authenticated;
grant insert (id, spec), update (spec) on public.ged_admin_specs to authenticated;

create policy ged_admin_items_read on public.ged_admin_items
  for select to authenticated using ((select public.is_admin()));
create policy ged_admin_items_insert on public.ged_admin_items
  for insert to authenticated with check ((select public.is_admin()));
create policy ged_admin_items_update on public.ged_admin_items
  for update to authenticated using ((select public.is_admin()))
  with check ((select public.is_admin()));

create policy ged_admin_specs_read on public.ged_admin_specs
  for select to authenticated using ((select public.is_admin()));
create policy ged_admin_specs_insert on public.ged_admin_specs
  for insert to authenticated with check ((select public.is_admin()));
create policy ged_admin_specs_update on public.ged_admin_specs
  for update to authenticated using ((select public.is_admin()))
  with check ((select public.is_admin()));

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('ged-admin-figures', 'ged-admin-figures', false, 5242880, array['image/png']);

create policy ged_admin_figures_read on storage.objects
  for select to authenticated using (
    bucket_id = 'ged-admin-figures' and (select public.is_admin())
  );
create policy ged_admin_figures_insert on storage.objects
  for insert to authenticated with check (
    bucket_id = 'ged-admin-figures' and (select public.is_admin())
  );
