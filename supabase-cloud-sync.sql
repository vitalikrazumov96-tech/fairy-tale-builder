-- Run this once in Supabase → SQL Editor after enabling cloud draft sync.
-- Allows each signed-in owner to read their own invitation draft.
drop policy if exists "Owners can read own invitations" on public.invitations;
create policy "Owners can read own invitations"
on public.invitations for select to authenticated
using (auth.uid() = owner_id);
