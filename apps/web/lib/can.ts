import { getSupabaseServerClient } from '@kit/supabase/server-client';
import { Database } from '@kit/supabase/database';

import { AppPermission } from './permissions';

export async function can(
  userId: string,
  accountId: string,
  perm: AppPermission,
): Promise<boolean> {
  const client = getSupabaseServerClient<Database>();

  const { data, error } = await client.rpc('has_permission', {
    user_id: userId,
    account_id: accountId,
    permission_name: perm as Database['public']['Enums']['app_permissions'],
  });

  if (error) {
    // Fail closed
    return false;
  }

  return Boolean(data);
}


