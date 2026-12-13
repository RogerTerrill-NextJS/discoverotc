begin;

alter table public.favorites
  drop constraint favorites_favorite_type_check,
  add constraint favorites_favorite_type_check
    check (favorite_type in ('clubs', 'cfis', 'museums', 'restaurants', 'websites')),
  alter column city drop not null,
  alter column state drop not null,
  add constraint favorites_location_required
    check (favorite_type = 'websites' or (city is not null and state is not null)),
  add constraint favorites_website_url_required
    check (favorite_type <> 'websites' or url is not null);

commit;
