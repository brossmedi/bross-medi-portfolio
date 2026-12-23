create table if not exists public.site_settings (
  id integer primary key default 1 check (id = 1),
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
insert into public.site_settings (id, data) values (1, '{
  "name":"Ede David","brand":"Bross Medi","role":"Filmmaker · Cinematographer · Creative Director",
  "headline":"I turn ideas into images that move people.",
  "intro":"I am Ede David, professionally known as Bross Medi — a Nigerian filmmaker and creative media professional working across film, cinematography, editing, design and visual storytelling.",
  "email":"dreamlinevisualsltd@gmail.com","phone":"+234 903 809 2952",
  "accent":"#d6b36a","background":"#08090b","theme":"dark"
}'::jsonb) on conflict (id) do nothing;
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(), title text not null, category text not null default 'Film',
  description text default '', media_url text default '', media_type text not null default 'image',
  year text default '', featured boolean not null default false, sort_order integer not null default 0,
  created_at timestamptz not null default now()
);
alter table public.site_settings enable row level security;
alter table public.projects enable row level security;
create policy "Public can read settings" on public.site_settings for select using (true);
create policy "Authenticated admins manage settings" on public.site_settings for all to authenticated using (true) with check (true);
create policy "Public can read projects" on public.projects for select using (true);
create policy "Authenticated admins manage projects" on public.projects for all to authenticated using (true) with check (true);
insert into storage.buckets (id, name, public, file_size_limit)
values ('portfolio-media', 'portfolio-media', true, 52428800) on conflict (id) do nothing;
create policy "Public can view portfolio media" on storage.objects for select using (bucket_id = 'portfolio-media');
create policy "Authenticated admins upload portfolio media" on storage.objects for insert to authenticated with check (bucket_id = 'portfolio-media');
create policy "Authenticated admins update portfolio media" on storage.objects for update to authenticated using (bucket_id = 'portfolio-media') with check (bucket_id = 'portfolio-media');
create policy "Authenticated admins delete portfolio media" on storage.objects for delete to authenticated using (bucket_id = 'portfolio-media');