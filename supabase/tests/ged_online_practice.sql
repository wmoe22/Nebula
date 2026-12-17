-- Run against an isolated test database with migrations 0020 and 0021.
begin;
set local request.jwt.claim.sub = '00000000-0000-4000-8000-000000000001';
insert into public.ged_admin_items(id, item)
select label, jsonb_build_object('authorId', auth.uid(), 'status', 'draft',
  'subject','math','skill','geometry','placement',placement,'format',kind,
  'choices',jsonb_build_array('1','2'),'prompt','Prompt','passage','Shared',
  'passageGroup','shared','notes','internal','figure',jsonb_build_object('path',label),
  'solution',jsonb_build_object('answer','1','explanation','Reason','accepted',jsonb_build_array('1')))
from (values ('draft','practice','choice'), ('reserved','reserve','choice'),
  ('numeric','practice','short'), ('diagnostic','diagnostic','choice')) as fixtures(label,placement,kind);
do $$
begin
  assert not public.ged_practice_available();
  assert public.ged_practice_sets() = '[]'::jsonb;
  assert not has_function_privilege('anon','public.ged_practice_sets()','execute');
end $$;
update public.ged_admin_items set item = item || '{"status":"in_review"}' where id in ('reserved','numeric','diagnostic');
set local request.jwt.claim.sub = '00000000-0000-4000-8000-000000000002';
update public.ged_admin_items set item = item || jsonb_build_object(
  'status','approved','reviewerId',auth.uid(),'independentAnswer','1')
where id in ('reserved','numeric','diagnostic');
set local role authenticated;
do $$
declare result jsonb := public.ged_practice_sets();
begin
  assert public.ged_practice_available();
  assert jsonb_array_length(result->0->'questions') = 2;
  assert result#>>'{0,stimuli,shared}' = 'Shared';
  assert result#>>'{0,questions,0,diagnostic}' = 'true';
  assert result#>>'{0,questions,1,id}' = 'numeric';
  assert not ((result#>'{0,questions,1}') ? 'choices');
  assert result::text !~ 'authorId|notes|reviewerId|independentAnswer';
  assert public.ged_practice_figure('numeric');
  assert not public.ged_practice_figure('draft');
  assert not public.ged_practice_figure('reserved');
  assert not exists(select from public.ged_admin_items);
end $$;
rollback;
