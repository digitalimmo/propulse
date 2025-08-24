-- Add Agent role at hierarchy_level 3 and assign base permissions

-- Ensure hierarchy_level 3 is free; adjust if you previously used it
insert into public.roles (name, hierarchy_level)
values ('Agent', 3)
on conflict (name) do update set hierarchy_level = excluded.hierarchy_level;

-- Grant permissions to Agent. Adjust as needed.
insert into public.role_permissions (role, permission) values
  ('Agent', 'settings.manage'),
  ('Agent', 'invites.manage')
on conflict (role, permission) do nothing;


