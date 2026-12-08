-- Restore schema and table privileges for Supabase anon and authenticated roles.
-- Row Level Security policies on every table enforce per-row access control.

grant usage on schema public to anon, authenticated;

grant select, insert, update, delete on all tables in schema public to authenticated;
grant usage, select on all sequences in schema public to authenticated;

grant select on public.units, public.lessons, public.questions to anon;
grant insert on public.waitlist_entries to anon;
