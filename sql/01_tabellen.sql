-- Tabelle für alle Stempel (Start, Pause, Weiter, Ende)
create table public.stempel (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  zeitpunkt timestamptz not null default now(),
  art text not null check (art in ('start', 'pause', 'weiter', 'ende')),
  ort text,
  gps_lat double precision,
  gps_lng double precision,
  gps_genauigkeit real,
  gps_ort text,
  notiz text,
  reise_anrechnen boolean not null default false,
  erstellt_am timestamptz not null default now()
);
create index stempel_user_zeit on public.stempel (user_id, zeitpunkt);

-- Tabelle für deine Orte (Büro, Brugg, Baden ...)
create table public.orte (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  sortierung int not null default 0,
  unique (user_id, name)
);

-- Schutz: jeder sieht nur seine eigenen Daten
alter table public.stempel enable row level security;
alter table public.orte enable row level security;

create policy "eigene stempel" on public.stempel for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
create policy "eigene orte" on public.orte for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
