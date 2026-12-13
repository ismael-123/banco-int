-- INTBAN: tabla de solicitudes de prueba.
-- Ejecutar en Supabase > SQL Editor. No concede acceso administrativo a otros usuarios.
create table if not exists public.assistance_applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  full_name text not null check (char_length(full_name) between 1 and 100),
  phone text not null check (char_length(phone) between 3 and 30),
  country text not null check (char_length(country) between 1 and 80),
  state text not null check (char_length(state) between 1 and 80),
  help_type text not null check (char_length(help_type) between 1 and 100),
  details text not null default '' check (char_length(details) <= 1200),
  status text not null default 'recibida' check (status in ('recibida','en_revision','cerrada')),
  created_at timestamptz not null default now()
);
alter table public.assistance_applications enable row level security;
revoke all on public.assistance_applications from anon;
grant select, insert on public.assistance_applications to authenticated;
drop policy if exists "Applicants can view their own applications" on public.assistance_applications;
create policy "Applicants can view their own applications"
on public.assistance_applications for select to authenticated
using (auth.uid() = user_id);
drop policy if exists "Applicants can submit their own applications" on public.assistance_applications;
create policy "Applicants can submit their own applications"
on public.assistance_applications for insert to authenticated
with check (auth.uid() = user_id);
