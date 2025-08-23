import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@kit/ui/select';
import { ROLE_LABELS } from '~/config/roles.config';

type Role = string;

export function MembershipRoleSelector({
  roles,
  value,
  currentUserRole,
  onChange,
  triggerClassName,
}: {
  roles: Role[];
  value: Role;
  currentUserRole?: Role;
  onChange: (role: Role) => unknown;
  triggerClassName?: string;
}) {
  return (
    <Select value={value} onValueChange={onChange}>
      <SelectTrigger
        className={triggerClassName}
        data-test={'role-selector-trigger'}
      >
        <SelectValue />
      </SelectTrigger>

      <SelectContent>
        {roles.map((role) => {
          const label = ROLE_LABELS[role as keyof typeof ROLE_LABELS] ?? role;
          return (
            <SelectItem
              key={role}
              data-test={`role-option-${role}`}
              disabled={currentUserRole === role}
              value={role}
            >
              <span className={'text-sm capitalize'}>{label}</span>
            </SelectItem>
          );
        })}
      </SelectContent>
    </Select>
  );
}
