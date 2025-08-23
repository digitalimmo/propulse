export const ROLE_LABELS = {
  owner: 'Owner',
  manager: 'Manager',
  member: 'Internal Agent',
  property_hunter: 'Property Hunter',
} as const;

export type RoleName = keyof typeof ROLE_LABELS;

export const ROLE_OPTIONS: Array<{ value: RoleName; label: string }> = (
  Object.keys(ROLE_LABELS) as RoleName[]
).map((key) => ({ value: key, label: ROLE_LABELS[key] }));


