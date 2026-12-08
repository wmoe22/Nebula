-- Billing can update subscription fields without touching free-session completion.
create function public.apply_billing_entitlement(
  p_user_id uuid,
  p_plan_tier text,
  p_expires_at timestamptz,
  p_billing_provider text,
  p_product_id text,
  p_external_customer_id text,
  p_verified_at timestamptz
) returns jsonb
language plpgsql
security invoker
set search_path = ''
as $$
begin
  insert into public.user_entitlements as entitlement (
    user_id, plan_tier, expires_at, billing_provider, product_id,
    external_customer_id, last_verified_at
  ) values (
    p_user_id, p_plan_tier, p_expires_at, p_billing_provider, p_product_id,
    p_external_customer_id, p_verified_at
  )
  on conflict (user_id) do update set
    plan_tier = excluded.plan_tier,
    expires_at = excluded.expires_at,
    billing_provider = excluded.billing_provider,
    product_id = excluded.product_id,
    external_customer_id = excluded.external_customer_id,
    last_verified_at = excluded.last_verified_at,
    updated_at = now()
  where entitlement.last_verified_at is null
    or excluded.last_verified_at > entitlement.last_verified_at
    or (
      excluded.last_verified_at = entitlement.last_verified_at
      and excluded.plan_tier = 'free' and entitlement.plan_tier = 'pro'
    );

  return (
    select to_jsonb(entitlement) from public.user_entitlements as entitlement
    where entitlement.user_id = p_user_id
  );
end;
$$;

revoke execute on function public.apply_billing_entitlement(
  uuid, text, timestamptz, text, text, text, timestamptz
) from public, anon, authenticated;
grant execute on function public.apply_billing_entitlement(
  uuid, text, timestamptz, text, text, text, timestamptz
) to service_role;
