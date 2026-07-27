-- Execute este arquivo no SQL Editor do projeto Supabase exclusivo do QG TAF.

create table if not exists public.taf_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  app_data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.taf_user_data enable row level security;

drop policy if exists "Usuário lê os próprios dados" on public.taf_user_data;
create policy "Usuário lê os próprios dados"
on public.taf_user_data
for select
to authenticated
using ((select auth.uid()) = user_id);

drop policy if exists "Usuário cria os próprios dados" on public.taf_user_data;
create policy "Usuário cria os próprios dados"
on public.taf_user_data
for insert
to authenticated
with check ((select auth.uid()) = user_id);

drop policy if exists "Usuário atualiza os próprios dados" on public.taf_user_data;
create policy "Usuário atualiza os próprios dados"
on public.taf_user_data
for update
to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

drop policy if exists "Usuário apaga os próprios dados" on public.taf_user_data;
create policy "Usuário apaga os próprios dados"
on public.taf_user_data
for delete
to authenticated
using ((select auth.uid()) = user_id);

create or replace function public.set_taf_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists set_taf_user_data_updated_at on public.taf_user_data;
create trigger set_taf_user_data_updated_at
before update on public.taf_user_data
for each row execute function public.set_taf_updated_at();
