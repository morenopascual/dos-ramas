-- Pega todo esto en Supabase > SQL Editor > Run. Se ejecuta una sola vez.

create table if not exists public.aportaciones (
  id uuid primary key default gen_random_uuid(),
  creado timestamptz not null default now(),
  nombre text not null check (char_length(nombre) between 1 and 120),
  contacto text check (contacto is null or char_length(contacto) <= 200),
  personas text[] not null default '{}',
  otra_persona text check (otra_persona is null or char_length(otra_persona) <= 200),
  tipo text check (tipo is null or char_length(tipo) <= 40),
  texto text check (texto is null or char_length(texto) <= 8000),
  archivos text[] not null default '{}',
  revisado boolean not null default false
);

alter table public.aportaciones enable row level security;

-- Cualquiera con el enlace puede ENVIAR, pero nadie sin sesión puede LEER.
create policy "la familia puede enviar" on public.aportaciones
  for insert to anon with check (true);
create policy "solo el administrador lee" on public.aportaciones
  for select to authenticated using (true);
create policy "solo el administrador marca revisado" on public.aportaciones
  for update to authenticated using (true) with check (true);

-- Carpeta privada de archivos, con límite de 10 MB y tipos permitidos.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('aportaciones', 'aportaciones', false, 10485760,
  array['image/jpeg','image/png','image/webp','image/heic','application/pdf',
        'application/msword',
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
        'text/plain'])
on conflict (id) do nothing;

create policy "la familia puede subir archivos" on storage.objects
  for insert to anon with check (bucket_id = 'aportaciones');
create policy "solo el administrador lee archivos" on storage.objects
  for select to authenticated using (bucket_id = 'aportaciones');
