create schema if not exists private;

create view private.ged_practice_items as
select id, item, item->>'subject' as subject,
       coalesce(nullif(item->>'passageGroup', ''), id) as group_key
from public.ged_admin_items
where item->>'status' = 'approved'
  and item->>'placement' in ('practice', 'diagnostic')
  and coalesce(item->>'missingComponent', '') = '';

revoke all on private.ged_practice_items from public, anon, authenticated;

create function public.ged_practice_available()
returns boolean language sql stable security definer set search_path = ''
as $$
  select auth.uid() is not null and exists (select from private.ged_practice_items)
$$;

create function public.ged_practice_sets()
returns jsonb language sql stable security definer set search_path = ''
as $$
  with numbered as (
    select *, row_number() over (partition by subject order by group_key, id) as n
    from private.ged_practice_items
    where auth.uid() is not null
  ), sets as (
    select subject, jsonb_build_object(
      'subject', subject,
      'stimuli', coalesce(jsonb_object_agg(group_key, item->>'passage')
        filter (where nullif(item->>'passage', '') is not null), '{}'::jsonb),
      'questions', jsonb_agg(jsonb_strip_nulls(jsonb_build_object(
        'id', id, 'topic', item->>'skill', 'skill', item->>'skill',
        'number', case when item->>'format' <> 'essay' then n end,
        'format', item->>'format', 'prompt', item->>'prompt',
        'diagnostic', item->>'placement' = 'diagnostic',
        'expectedSeconds', item->'expectedSeconds',
        'variantGroup', item->>'variantGroup',
        'passageGroup', nullif(item->>'passageGroup', ''),
        'stimulus', case when nullif(item->>'passage', '') is not null then group_key end,
        'choices', case when item->>'format' in ('choice','dropdown','select-area') then item->'choices' end,
        'regions', item->'regions', 'orderOptions', item->'orderOptions',
        'figure', case when item#>>'{figure,path}' is not null then jsonb_build_object(
          'asset', item#>>'{figure,path}', 'description', item#>>'{figure,description}') end,
        'solution', jsonb_build_object('answer', item#>>'{solution,answer}',
          'explanation', item#>>'{solution,explanation}', 'accepted', item#>'{solution,accepted}')
      )) order by n)
    ) as payload from numbered group by subject
  )
  select coalesce(jsonb_agg(payload order by subject), '[]'::jsonb) from sets
$$;

create function public.ged_practice_figure(object_name text)
returns boolean language sql stable security definer set search_path = ''
as $$
  select auth.uid() is not null and exists (
    select from private.ged_practice_items where item#>>'{figure,path}' = object_name
  )
$$;

revoke execute on function public.ged_practice_available(), public.ged_practice_sets(),
  public.ged_practice_figure(text) from public, anon;
grant execute on function public.ged_practice_available(), public.ged_practice_sets(),
  public.ged_practice_figure(text) to authenticated;

create policy ged_practice_figures_read on storage.objects for select to authenticated
  using (bucket_id = 'ged-admin-figures' and public.ged_practice_figure(name));
