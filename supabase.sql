-- Запустите этот SQL в Supabase → SQL Editor.
create table if not exists public.invitations (
  slug text primary key,
  title text not null default 'Wedding invitation',
  content jsonb not null,
  owner_id uuid not null references auth.users(id) on delete cascade,
  published boolean not null default false,
  updated_at timestamptz not null default now()
);

alter table public.invitations enable row level security;

-- Публично доступны только опубликованные приглашения.
create policy "Anyone can read published invitations"
on public.invitations for select
using (published = true);

-- Авторизованный пользователь может создавать свои приглашения.
create policy "Owners can insert invitations"
on public.invitations for insert to authenticated
with check (auth.uid() = owner_id);

-- Редактировать и снимать с публикации может только владелец.
create policy "Owners can update invitations"
on public.invitations for update to authenticated
using (auth.uid() = owner_id)
with check (auth.uid() = owner_id);

create policy "Owners can delete invitations"
on public.invitations for delete to authenticated
using (auth.uid() = owner_id);

-- Важно: в Supabase Authentication создайте пользователя вручную
-- (Authentication → Users → Add user), используя email и пароль.
