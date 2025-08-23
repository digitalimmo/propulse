export const ROLES = {
  owner: 4,
  manager: 3,
  member: 2,
  property_hunter: 1,
} as const;

export const ROLE_LABELS = {
  owner: 'Owner',
  manager: 'Manager',
  member: 'Internal Agent',
  property_hunter: 'Property Hunter',
} as const;

export const PERMISSIONS = [
  'leads.read',
  'leads.write',
  'properties.read',
  'properties.write',
  'deals.read',
  'deals.write',
  'viewings.read',
  'viewings.manage',
  'offers.read',
  'offers.approve',
  'members.manage',
  'billing.manage',
  'settings.manage',
] as const;

export type AppPermission = (typeof PERMISSIONS)[number];


