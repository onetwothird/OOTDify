-- Conversations: `conversations_update` only asks whether the caller is a
-- participant, so any participant could rewrite `created_by` (and thereby take
-- over or delete the room) or flip `is_public` (turning a private DM into a
-- discoverable room anyone may join). Title, icon and theme already have
-- guards; the identity columns had none.
--
-- The row's identity is fixed once created. Only the creator may change who
-- can discover the room. Backend/trigger writes run as a privileged role and
-- are exempt — including `_touch_conversation`, which keeps `updated_at` fresh.

create or replace function private.guard_conversation_identity()
returns trigger language plpgsql set search_path = '' as $$
begin
  if current_user in ('service_role', 'postgres', 'supabase_admin') then
    return new;
  end if;

  if new.id is distinct from old.id
     or new.created_by is distinct from old.created_by
     or new.created_at is distinct from old.created_at then
    raise exception 'A conversation keeps its creator and creation time'
      using errcode = '42501';
  end if;

  if new.is_public is distinct from old.is_public
     and old.created_by is distinct from (select auth.uid()) then
    raise exception 'Only the room creator can change who can discover it'
      using errcode = '42501';
  end if;

  return new;
end;
$$;

drop trigger if exists conversations_guard_identity on public.conversations;
create trigger conversations_guard_identity
  before update on public.conversations
  for each row execute function private.guard_conversation_identity();

-- Trigger functions never run as invokers (same rule as the other guards).
revoke execute on function private.guard_conversation_identity() from public, anon, authenticated;
