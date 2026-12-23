-- The home screen needs selection metadata only. Keep numbering stable
-- across the index, individual passages and timed tests.
create view private.ged_numbered_items as
select *, row_number() over (partition by subject order by group_key, id) as n
from private.ged_practice_items
where auth.uid() is not null;

revoke all on private.ged_numbered_items from public, anon, authenticated;

create function public.ged_practice_index()
returns jsonb language sql stable security definer set search_path = ''
as $$
  select coalesce(jsonb_agg(jsonb_strip_nulls(jsonb_build_object(
    'id', id, 'subject', subject, 'skill', item->>'skill',
    'number', case when item->>'format' <> 'essay' then n end,
    'format', item->>'format', 'diagnostic', item->>'placement' = 'diagnostic',
    'expectedSeconds', item->'expectedSeconds', 'variantGroup', item->>'variantGroup',
    'passageGroup', case when nullif(item->>'passage', '') is not null
      then subject || '.' || group_key else nullif(item->>'passageGroup', '') end,
    'scored', item->>'format' in ('choice','dropdown','select-area') or
      case when jsonb_typeof(item#>'{solution,accepted}') = 'array'
        then jsonb_array_length(item#>'{solution,accepted}') > 0 else false end
  )) order by subject, n), '[]'::jsonb)
  from private.ged_numbered_items
$$;

-- Share the approved learner projection with older installed app versions.
create function private.ged_question_sets(requested_ids text[])
returns jsonb language sql stable set search_path = ''
as $$
  with sets as (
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
          'wrongReasons', (select jsonb_object_agg(reason.key, reason.value)
            from jsonb_each(case when jsonb_typeof(item#>'{solution,wrongReasons}') = 'object'
              then item#>'{solution,wrongReasons}' else '{}'::jsonb end) reason
            where item->>'format' in ('choice','dropdown','select-area')
              and (item->'choices') ? reason.key and reason.key <> item#>>'{solution,answer}'
              and jsonb_typeof(reason.value) = 'string'),
          'explanation', item#>>'{solution,explanation}', 'accepted', item#>'{solution,accepted}')
      )) order by n)
    ) as payload from private.ged_numbered_items
    where requested_ids is null or id = any(requested_ids)
    group by subject
  )
  select coalesce(jsonb_agg(payload order by subject), '[]'::jsonb) from sets
$$;

revoke all on function private.ged_question_sets(text[]) from public, anon, authenticated;

create or replace function public.ged_practice_sets()
returns jsonb language sql stable security definer set search_path = ''
as $$ select private.ged_question_sets(null) $$;

create function public.ged_practice_questions(question_ids text[])
returns jsonb language sql stable security definer set search_path = ''
as $$ select private.ged_question_sets(coalesce(question_ids, '{}'::text[])) $$;

revoke execute on function public.ged_practice_index(), public.ged_practice_questions(text[])
  from public, anon;
grant execute on function public.ged_practice_index(), public.ged_practice_questions(text[])
  to authenticated;
