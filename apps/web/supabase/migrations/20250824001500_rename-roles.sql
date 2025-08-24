begin;

-- Create destination roles with temporary hierarchy levels to avoid unique constraint conflicts
insert into public.roles(name, hierarchy_level)
values ('manager', 999)
on conflict (name) do nothing;

insert into public.roles(name, hierarchy_level)
values ('agent', 998)
on conflict (name) do nothing;

-- Update references in accounts_memberships
update public.accounts_memberships set account_role = 'manager' where account_role = 'member';
update public.accounts_memberships set account_role = 'agent' where account_role = 'Agent';

-- Update references in invitations
update public.invitations set role = 'manager' where role = 'member';
update public.invitations set role = 'agent' where role = 'Agent';

-- Copy role_permissions to new role names
insert into public.role_permissions(role, permission)
select 'manager', permission from public.role_permissions where role = 'member'
on conflict (role, permission) do nothing;

insert into public.role_permissions(role, permission)
select 'agent', permission from public.role_permissions where role = 'Agent'
on conflict (role, permission) do nothing;

-- Remove old role names
delete from public.role_permissions where role in ('member', 'Agent');
delete from public.roles where name in ('member', 'Agent');

-- Set final hierarchy levels
update public.roles set hierarchy_level = 2 where name = 'manager';
update public.roles set hierarchy_level = 3 where name = 'agent';

commit;


