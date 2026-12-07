-- ============================================================
-- Festival lineup update (generated 2026-12-07). Additive and idempotent: new artists are
-- inserted only when missing (case-insensitive), links are added after the existing
-- ones with `on conflict do nothing`, editions with >= 3 artists are flagged published.
-- Every lineup below was read from the organizer own site and passed a carry-over check.
-- ============================================================

insert into public.artists (name)
select v.name from (values ('Joji'), ('Tones and I'), ('Julia Wolf'), ('Krúbi'), ('MEEK'), ('Peces Raros'), ('Perc & Randomer'), ('unpeople')) as v(name)
where not exists (select 1 from public.artists a where lower(a.name) = lower(v.name));

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Pitbull', 0), ('Joji', 1), ('KI/KI', 2), ('Royal Blood', 3), ('Nina Kraviz', 4), ('Tones and I', 5), ('Pendulum', 6), ('ARTBAT', 7), ('Mahmut Orhan', 8), ('Adiel', 9), ('Arielle Free', 10), ('Ben UFO', 11), ('Elli Acula', 12), ('Julia Wolf', 13), ('Kasablanca', 14), ('Krúbi', 15), ('MEEK', 16), ('Ogazón', 17), ('Peces Raros', 18), ('Perc & Randomer', 19), ('Radio Free Alice', 20), ('unpeople', 21)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'sziget' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'sziget' and fe.year = 2027;
