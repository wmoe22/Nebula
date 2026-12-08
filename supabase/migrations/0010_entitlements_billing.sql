-- Harden user_entitlements RLS and add server-verified billing metadata

alter table public.user_entitlements
  add column if not exists billing_provider text,
  add column if not exists product_id text,
  add column if not exists external_customer_id text,
  add column if not exists last_verified_at timestamptz;

drop policy if exists "Users can update own diagnostic flag" on public.user_entitlements;
create policy "Users can update own diagnostic flag"
  on public.user_entitlements for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create or replace function public.prevent_client_entitlement_escalation()
returns trigger
language plpgsql
security definer
as $$
begin
  if auth.role() = 'authenticated' then
    new.plan_tier := old.plan_tier;
    new.expires_at := old.expires_at;
    new.billing_provider := old.billing_provider;
    new.product_id := old.product_id;
    new.external_customer_id := old.external_customer_id;
    new.last_verified_at := old.last_verified_at;
  end if;
  return new;
end;
$$;

drop trigger if exists trg_prevent_client_entitlement_escalation on public.user_entitlements;
create trigger trg_prevent_client_entitlement_escalation
  before update on public.user_entitlements
  for each row
  execute function public.prevent_client_entitlement_escalation();
