begin;

create table public.favorites (
  id uuid primary key default gen_random_uuid(),
  favorite_type text not null check (favorite_type in ('clubs', 'cfis', 'museums', 'restaurants')),
  name text not null check (name ~ '[^[:space:]]'),
  airport text check (airport ~ '[^[:space:]]'),
  city text not null check (city ~ '[^[:space:]]'),
  state text not null check (state ~ '[^[:space:]]'),
  url text check (url ~* '^https?://[^/?#[:space:]]+[^[:space:]]*$'),
  why_we_love_it text not null check (why_we_love_it ~ '[^[:space:]]'),
  active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.favorites enable row level security;
revoke all on public.favorites from public, anon, authenticated;
grant select on public.favorites to anon, authenticated;
grant all on public.favorites to service_role;

create policy "Public can read active favorites"
  on public.favorites for select to anon, authenticated
  using (active = true);

commit;
