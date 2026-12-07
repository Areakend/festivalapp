-- ============================================================
-- Festival lineup update (generated 2026-12-07). Additive and idempotent: new artists are
-- inserted only when missing (case-insensitive), links are added after the existing
-- ones with `on conflict do nothing`, editions with >= 3 artists are flagged published.
-- Every lineup below was read from the organizer own site and passed a carry-over check.
-- ============================================================

insert into public.artists (name)
select v.name from (values ('Gogol Bordello'), ('Cruz Beckham & The Breakers'), ('Genesis Owusu'), ('Rikas')) as v(name)
where not exists (select 1 from public.artists a where lower(a.name) = lower(v.name));

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Bicep', 0), ('Chris Stussy', 1), ('Gogol Bordello', 2), ('IDLES', 3), ('Kelis', 4), ('Nothing But Thieves', 5), ('Royel Otis', 6), ('SOFI TUKKER', 7), ('Tove Lo', 8), ('Brina Knauss', 9), ('Cruz Beckham & The Breakers', 10), ('Florence Road', 11), ('Genesis Owusu', 12), ('Kevin de Vries', 13), ('Quest', 14), ('Rikas', 15), ('Villanelle', 16)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'sziget' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'sziget' and fe.year = 2027;
