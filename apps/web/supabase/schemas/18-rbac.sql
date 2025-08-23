/*
 * -------------------------------------------------------
 * Section: RBAC scaffold extension
 * - Extend app_permissions enum with placeholders for upcoming entities
 * - Upsert roles with hierarchy
 * - Seed role_permissions idempotently
 * -------------------------------------------------------
 */

-- 1) Extend public.app_permissions enum (idempotent)
do $$
begin
  -- Leads
  alter type public.app_permissions add value if not exists 'leads.read';
  alter type public.app_permissions add value if not exists 'leads.write';

  -- Properties
  alter type public.app_permissions add value if not exists 'properties.read';
  alter type public.app_permissions add value if not exists 'properties.write';

  -- Deals
  alter type public.app_permissions add value if not exists 'deals.read';
  alter type public.app_permissions add value if not exists 'deals.write';

  -- Viewings
  alter type public.app_permissions add value if not exists 'viewings.read';
  alter type public.app_permissions add value if not exists 'viewings.manage';

  -- Offers
  alter type public.app_permissions add value if not exists 'offers.read';
  alter type public.app_permissions add value if not exists 'offers.approve';
exception
  when others then null; -- make script re-runnable
end $$;

-- 2) Upsert roles with desired hierarchy
insert into public.roles as r (name, hierarchy_level)
values
  ('owner', 4),
  ('manager', 3),
  ('member', 2), -- Internal Agent (UI label only)
  ('property_hunter', 1)
on conflict (name)
do update set hierarchy_level = excluded.hierarchy_level
where r.hierarchy_level is distinct from excluded.hierarchy_level;

-- 3) Seed role_permissions (idempotent)

-- 3.1 Owner: all permissions in enum
insert into public.role_permissions(role, permission)
select 'owner' as role, unnest(enum_range(null::public.app_permissions))::public.app_permissions as permission
on conflict (role, permission) do nothing;

-- 3.2 Manager: all feature perms + members.manage (no billing.manage)
insert into public.role_permissions(role, permission)
values
  ('manager', 'leads.read'),
  ('manager', 'leads.write'),
  ('manager', 'properties.read'),
  ('manager', 'properties.write'),
  ('manager', 'deals.read'),
  ('manager', 'deals.write'),
  ('manager', 'viewings.read'),
  ('manager', 'viewings.manage'),
  ('manager', 'offers.read'),
  ('manager', 'offers.approve'),
  ('manager', 'members.manage')
on conflict (role, permission) do nothing;

-- 3.3 Member (Internal Agent): feature perms only (no admin, no offers.approve)
insert into public.role_permissions(role, permission)
values
  ('member', 'leads.read'),
  ('member', 'leads.write'),
  ('member', 'properties.read'),
  ('member', 'properties.write'),
  ('member', 'deals.read'),
  ('member', 'deals.write'),
  ('member', 'viewings.read'),
  ('member', 'viewings.manage'),
  ('member', 'offers.read')
on conflict (role, permission) do nothing;

-- 3.4 Property Hunter: read/write on leads/properties, read-only for viewings
insert into public.role_permissions(role, permission)
values
  ('property_hunter', 'leads.read'),
  ('property_hunter', 'leads.write'),
  ('property_hunter', 'properties.read'),
  ('property_hunter', 'properties.write'),
  ('property_hunter', 'viewings.read')
on conflict (role, permission) do nothing;


