-- ============================================================
-- Festival lineup update (generated 2026-12-07). Additive and idempotent: new artists are
-- inserted only when missing (case-insensitive), links are added after the existing
-- ones with `on conflict do nothing`, editions with >= 3 artists are flagged published.
-- Every lineup below was read from the organizer own site and passed a carry-over check.
-- ============================================================

insert into public.artists (name)
select v.name from (values ('Simina Grigoriu'), ('Perfect Timing'), ('Padre El Ferenco'), ('Adio F'), ('Marius Lehnert'), ('Winterwald'), ('Gloria'), ('Nikkush'), ('Mike Smile'), ('Tommy'), ('Michael Nowak'), ('Steve Looney'), ('Unusual'), ('Alex Hövelmann'), ('Marcello'), ('Sebastian Reich'), ('Heartleader'), ('Kalua Royal'), ('Fla_ker'), ('Dee Rider'), ('Palmfax'), ('Christian Klenner'), ('Patz'), ('Adnan Veron x HBRP'), ('ALZENA'), ('Angger Dimas'), ('Anton Wirjono b2b Hogi Wirjono'), ('Aprilia Sky'), ('ARIA'), ('Aristo b2b Tanner'), ('BANK'), ('Broertjes'), ('Christina Novelli'), ('DEOKEYZ'), ('Devarra'), ('Ditto'), ('Downey'), ('East Blake'), ('Echobee'), ('Gil Glaze'), ('GISH'), ('HALO'), ('Heru'), ('HRT'), ('Jody MHR'), ('Josiah'), ('Karty b2b Yao'), ('KYA'), ('LTN'), ('Lyonne'), ('Mandy'), ('Marshall'), ('Mayo'), ('Mezty Mezz'), ('Nathalie'), ('Nenshin'), ('Nikki Frazetta b2b Nico Cranxx'), ('Onfaya'), ('Oschie'), ('Pixiee'), ('Rey Putra'), ('Ride x Misslee'), ('Sihk b2b Jourdy Cox'), ('Six Pratama b2b Arief Ayip'), ('Syber'), ('Tristan'), ('W.W'), ('Whisnu Santika'), ('Leveltronics'), ('Basstripper'), ('Coop'), ('Noise Mafia b2b Afem Syko'), ('&friends'), ('Baggi'), ('Barbara Lago'), ('Hanky'), ('Kamiko'), ('Nghtshift'), ('OMNOM'), ('Nakadia'), ('Supergloss'), ('Jaidee'), ('ChaseWest'), ('Alpha 9'), ('Kanine b2b Sota'), ('Space 92 x Popof'), ('Thanac'), ('Kikie'), ('OMRI.'), ('Green Velvet b2b Steve Angello'), ('FIFI'), ('Osmosis Jones'), ('Max Styler'), ('Bella Claxton b2b Kyle Starkey'), ('Mr. Sour b2b Sachi Moki'), ('SundaySundae'), ('Sihk'), ('Omar+'), ('Afem Syko b2b Funk Tribu'), ('Caleb Jackson'), ('Chaos in the CBD'), ('DAMEEEELA'), ('Drifting Clouds'), ('Flava D'), ('Harry Hayes'), ('Hot Dub Time Machine'), ('James Pepper'), ('Baron Von Trax'), ('Loods'), ('Luuk van Dijk'), ('Memphis LK'), ('Ned Bennett'), ('Not Without Friends'), ('Pretty Girl'), ('Stacie Fields'), ('Willo'), ('Anxhela'), ('Apashe b2b VLADIMIR CAUCHEMAR'), ('blk.'), ('BYORN b2b Negitiv'), ('Creeds b2b Todiefor'), ('Deadly Guns vs Miss K8'), ('Dimitri K vs Lekkerfaces'), ('Dr Donk vs Russian Village Boys'), ('DRS vs Sandy Warez'), ('El Desperado'), ('Hysta b2b Yoshiko'), ('IMHAPPY b2b DIKKE BAAP'), ('KARAH b2b KLOFAMA'), ('Kotorri'), ('LunaKorpz vs Sandy Warez'), ('N-Vitral'), ('Part Time Killer b2b L.zwo'), ('Partyraiser b2b BULLETPROOF'), ('Samuel Moriero b2b Vortek''s'), ('SCHLASS'), ('So Juice'), ('Spitnoise vs Dither'), ('TerrorClown'), ('Unicorn On K vs Noiseflow'), ('Vernex vs Revenja'), ('Von Bikräv b2b Todiefor'), ('William Luck b2b NØNAME'), ('Łaszewo'), ('MAD.DAY'), ('Cassette'), ('Fried Pork Chop'), ('Jawbreakers'), ('Latifa Tee'), ('Loosie Grind'), ('Tiddalicious'), ('Deerock'), ('D.O.D'), ('DANSYN'), ('Distant Matter'), ('Eskuche'), ('Gravagerz'), ('Leah Loredo'), ('Maesic'), ('Marco Straus'), ('New Girl'), ('Okayval'), ('Quackson'), ('Ragie Ban'), ('Rinaly'), ('Roddy Lima'), ('Sad Bois'), ('Sloane Motion'), ('Space 92'), ('Tini Gessler'), ('Tinykvt'), ('Wes Mills'), ('Akira'), ('Blofeld'), ('Decoy b2b Headquarter'), ('Dozikur'), ('Eska b2b Kamcza'), ('Fly Lies b2b Impra'), ('Furious Freaks'), ('Im Cyber'), ('Magenta'), ('Marvi'), ('Mind:Freqnz'), ('Pixie'), ('Schwan'), ('Shmidoo'), ('Sofiqa'), ('Spill'), ('Thiew'), ('Tian'), ('Bifidus Aktif'), ('Ceeya'), ('Deadly Viperz'), ('Derrick'), ('Drawn Moon'), ('Fallen Gemini b2b Gesiman'), ('Ghonzales'), ('Kan-Jacca'), ('M4Y4'), ('Madface'), ('N:Force'), ('PRDK'), ('Prolix b2b Pythius'), ('Snookey'), ('Stanzim'), ('Tony Terra'), ('X.Morph'), ('Zigi SC'), ('Adame Twins'), ('Avello'), ('Bardo'), ('BOLO'), ('Casey Club'), ('Close Friends Only'), ('Cole Knight'), ('Cole Terrazas'), ('Costa'), ('DISCIP'), ('Elvis Guetta'), ('ERO808'), ('Greg 99'), ('Hershe'), ('HNTR'), ('Jai Wolf'), ('Jon Casey'), ('JUOS'), ('Justin Martin'), ('Kaleena Zanders'), ('KinAhau'), ('KOMPANY'), ('Mary Droppinz'), ('Mellizos'), ('Mindchatter'), ('NOCAPZ.'), ('Trouble'), ('TAPE B'), ('UNIIQU3'), ('Gryffin b2b Odd Mob'), ('Laidback Luke'), ('Deborah De Luca b2b Eli Brown'), ('Sasha & Digweed'), ('Surf Mesa'), ('DJ Sash!'), ('Silver Panda'), ('Alyssa Jolee'), ('Philou'), ('Ben UFO b2b Four Tet'), ('BadWolf'), ('Chloé Caillet b2b Job Jobse'), ('DJ Harvey'), ('John Askew + Simon Patterson'), ('Luciano'), ('Zombies In Miami'), ('Ben Klock b2b SHDW'), ('Damian Lazarus'), ('Dusky'), ('Lost Kings'), ('Bad Boombox b2b Mija'), ('OMNOM b2b Walker & Royce'), ('GUDFELLA'), ('3BallMTY'), ('Complex'), ('D-Charged'), ('Dark-E'), ('Deepack'), ('Exproz'), ('Holy Priest vs Sub Zero Project'), ('Jason Payne'), ('Jay Reeve'), ('Kemal'), ('Kili'), ('Mark With A K & MC Chucky'), ('MC Nolz'), ('Minus Militia'), ('Miss Puss'), ('Missy'), ('Refuzion'), ('Regain'), ('Ruthless'), ('Satirized'), ('Serzo'), ('T.M.O.'), ('Zelecter'), ('Adiel & Quest'), ('Ben Klock & MARRØN'), ('SAIDAH & Skin on Skin'), ('Bambounou & Isaac Carter'), ('Bella Claxton & Tjade'), ('Kolter'), ('Yanamaste'), ('Alison Wonderland b2b Tiffany Day'), ('Boris Brejcha b2b Eric Prydz'), ('DJ Pee .Wee'), ('It''s Murph'), ('Marshmello b2b Subtronics'), ('Nico Moreno b2b Novah'), ('2High aka Adrián Mills'), ('Adiel b2b Quest'), ('Ahmed Spins'), ('Alarico b2b Chlär b2b Yanamaste'), ('Beltran b2b Ben Sterling'), ('Ben Klock b2b Rødhåd'), ('Ben UFO b2b Enzo Siragusa'), ('Carlita b2b Rossi.'), ('CIRILLO'), ('Cloudy b2b KI/KI'), ('Dennis Cruz'), ('fumi b2b ÜBERKIKZ'), ('Kevin de Vries b2b Maceo Plex'), ('Mischluft b2b Serafina'), ('Seebase'), ('CC:DISCO!'), ('Chloë Robinson'), ('Ella Knight'), ('Erol Alkan'), ('Harriet Jaxxon'), ('Kara'), ('Laidlaw'), ('Locky'), ('Marlie'), ('Reeshy'), ('Ross From Friends'), ('Woody Cook'), ('Ueberrest b2b Azzel 447'), ('Ogazón'), ('Paramida'), ('Automatic Writing'), ('Emma B'), ('Gabrielle Kwarteng'), ('Iman Janes'), ('Maco Maria'), ('Pureblast'), ('Two Dots'), ('Vel'), ('Worakls'), ('Eshka'), ('Meyem'), ('Parallelle'), ('Thelma'), ('Yenkov'), ('Nachtigaller b2b Kotorri'), ('Saika'), ('Teletimmy'), ('5 Seconds of Summer'), ('Ally Nicholas'), ('Ando San'), ('ASAVA'), ('Basement'), ('Better Lovers'), ('Big Ass Truck I.E.'), ('Bilmuri'), ('blink-182'), ('Body Count'), ('Bodysnatcher'), ('breakkaway'), ('Cage Fight'), ('Cancer Bats'), ('Carcass'), ('Carpenter Brut'), ('Cenobia'), ('Clutch'), ('Comastatic'), ('Comeback Kid'), ('Currents'), ('Dayseeker'), ('Deaf Havana'), ('DeathbyRomy'), ('Dexter and The Moonrocks'), ('Dogma'), ('DOWN'), ('Dragged Under'), ('EMNW'), ('Evanescence'), ('Fit For A King'), ('Ghostemane'), ('grandson'), ('Guilt Trip'), ('HANABIE.'), ('Hawthorne Heights'), ('HEALTH'), ('Heaven''s Basement'), ('Highly Suspect'), ('Holding Absence'), ('Hollow Pact'), ('Honey Revenge'), ('Hot Mulligan'), ('I Prevail'), ('Jinjer'), ('Ladrones'), ('Locked Shut'), ('Malevolence'), ('Maple''s Pet Dinosaur'), ('Murderdolls'), ('Nails'), ('Napalm Death'), ('Nasty'), ('never easy'), ('Orbit Culture'), ('Pain Of Truth'), ('Paledusk'), ('Parkway Drive'), ('Pierce The Veil'), ('Point North'), ('PRESIDENT'), ('Primus'), ('PVRIS'), ('Reclus.É'), ('Riff Wood'), ('sace6'), ('Senses Fail'), ('Showing Teeth'), ('SKYND'), ('Soft Play'), ('Soil'), ('SPEED'), ('Split Chain'), ('Split Dogs'), ('Static Dress'), ('Static-X'), ('Terror'), ('The Dark.FM'), ('The Devil Wears Prada'), ('The Howling'), ('The Raven Age'), ('Trash Talk'), ('Villanelle'), ('Violent Vira'), ('Waterparks'), ('Windwaker'), ('Winona Fighter'), ('XCOMM'), ('Gojira'), ('Marilyn Manson'), ('Simple Plan'), ('Bullet For My Valentine'), ('Lorna Shore'), ('Slash'), ('Motionless In White'), ('Europe'), ('Mass Hysteria'), ('Billy Talent'), ('Sevendust'), ('Killswitch Engage'), ('Daughtry'), ('Bruce Dickinson'), ('Tom Morello'), ('Staind'), ('Body Count feat. Ice-T'), ('Sick of It All'), ('Agnostic Front'), ('Madball'), ('Bad Religion'), ('Millencolin'), ('The Exploited'), ('GBH'), ('Discharge'), ('Rival Sons'), ('Blue Öyster Cult'), ('Fu Manchu'), ('Earth'), ('Monolord'), ('The Mars Volta'), ('Boris'), ('Failure'), ('Anna von Hausswolff'), ('Emma Ruth Rundle'), ('Death To All'), ('Arch Enemy'), ('Children Of Bodom'), ('Cryptopsy'), ('Nile'), ('Incantation'), ('Therion'), ('Symphony X'), ('Overkill'), ('Destruction'), ('Michael Schenker'), ('U.D.O.'), ('Grave Digger'), ('Dimmu Borgir'), ('Cradle Of Filth'), ('Pig Destroyer'), ('Insomnium'), ('Brujeria'), ('Benediction'), ('Coroner'), ('Nailbomb'), ('Metal Church'), ('Adriana Lopez'), ('Busy P b2b Girl Ultra'), ('Collabs3000'), ('Cornelius'), ('Donato Dozzy & Batu'), ('Drizzyclare'), ('Ehua & Flore'), ('Kaitlyn Aurelia Smith'), ('Kristina'), ('Opal Sunn'), ('Tash LC'), ('TK MAMI'), ('Harry Styles'), ('Cher'), ('Kraftwerk'), ('Crowded House'), ('Ellie Goulding'), ('Fat Freddy''s Drop'), ('Flo'), ('Getdown Services'), ('Hot Chip'), ('Jamie T'), ('Josh Baker b2b Kettama b2b Prospa'), ('Leon Bridges'), ('Lianne La Havas'), ('Mike D 5D'), ('Moonchild Sanelly'), ('NAO'), ('Primal Scream'), ('Saint Etienne'), ('Sienna Spiro'), ('Skye Newman'), ('Thee Sacred Souls'), ('The Streets'), ('Texas'), ('Thundercat'), ('The Womack Sisters'), ('Wunderhorse'), ('Young Fathers'), ('Placebo'), ('Vitalic'), ('Royal Blood'), ('RnBoi'), ('Two Door Cinema Club'), ('Chalk'), ('Vianney'), ('16 Horsepower'), ('Jalen Ngonda'), ('French 79'), ('Sébastien Tellier'), ('Revnoir'), ('Fantom 243'), ('Makala'), ('(D)Juno'), ('Kyo'), ('Dominique A'), ('Miimii KDS'), ('Gurriers'), ('Violet Grohl'), ('Caesaria'), ('Froukje'), ('Kaleo'), ('mgk'), ('Myles Smith'), ('Pommelien Thijs'), ('Pond'), ('Sofia Isella'), ('Wilco'), ('Willow'), ('Busta Rhymes'), ('Stand High Patrol'), ('Anthony B'), ('BEN plg'), ('Hatebreed'), ('Hugo TSR'), ('Igorrr'), ('Iseo & Dodosound'), ('Rise Of The Northstar'), ('Sköne b2b Le Wanski'), ('ZEP'), ('Tokio Hotel'), ('Zazie'), ('MC Solaar & Youssoupha'), ('Hubert Félix Thiéfaine'), ('Camille'), ('Eva'), ('Chilly Gonzales'), ('Pierre de Maere'), ('Juste Shani'), ('Ben Harper & The Innocent Criminals'), ('Ibeyi'), ('Triangle des Bermudes'), ('Suzanne Vega'), ('Alex Warren'), ('Paula Hartmann'), ('SSIO'), ('Saint Levant'), ('PA69'), ('Filow'), ('White Lies'), ('Between Friends'), ('Mariybu')) as v(name)
where not exists (select 1 from public.artists a where lower(a.name) = lower(v.name));

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Simina Grigoriu', 0), ('Perfect Timing', 1), ('Padre El Ferenco', 2), ('Adio F', 3), ('Marius Lehnert', 4), ('Winterwald', 5), ('Gloria', 6), ('Nikkush', 7), ('Mike Smile', 8), ('Tommy', 9), ('Michael Nowak', 10), ('Steve Looney', 11), ('Unusual', 12), ('Alex Hövelmann', 13), ('Marcello', 14), ('Sebastian Reich', 15), ('Heartleader', 16), ('Kalua Royal', 17), ('Fla_ker', 18), ('Dee Rider', 19), ('Palmfax', 20), ('Christian Klenner', 21), ('Patz', 22)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'rave-on-snow' and fe.year = 2026
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'rave-on-snow' and fe.year = 2026;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Adnan Veron x HBRP', 0), ('Agents Of Time', 1), ('ALZENA', 2), ('Angger Dimas', 3), ('Anton Wirjono b2b Hogi Wirjono', 4), ('Aprilia Sky', 5), ('ARIA', 6), ('Aristo b2b Tanner', 7), ('ARTBAT', 8), ('BANK', 9), ('Broertjes', 10), ('Christina Novelli', 11), ('DEOKEYZ', 12), ('Devarra', 13), ('Ditto', 14), ('Downey', 15), ('East Blake', 16), ('Echobee', 17), ('Ely Oaks', 18), ('Gil Glaze', 19), ('GISH', 20), ('HALO', 21), ('Heru', 22), ('HRT', 23), ('Ian Asher', 24), ('Jody MHR', 25), ('Josiah', 26), ('Karty b2b Yao', 27), ('KYA', 28), ('LTN', 29), ('Lyonne', 30), ('Mandy', 31), ('Marshall', 32), ('Mayo', 33), ('Mezty Mezz', 34), ('Nathalie', 35), ('Nenshin', 36), ('Nikki Frazetta b2b Nico Cranxx', 37), ('Onfaya', 38), ('Oschie', 39), ('Pixiee', 40), ('PlastiK Funk', 41), ('Rey Putra', 42), ('Ride x Misslee', 43), ('Sihk b2b Jourdy Cox', 44), ('Six Pratama b2b Arief Ayip', 45), ('Syber', 46), ('Tristan', 47), ('W.W', 48), ('Whisnu Santika', 49)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'djakarta-warehouse-project' and fe.year = 2026
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'djakarta-warehouse-project' and fe.year = 2026;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('ATLiens', 0), ('CamelPhat', 1), ('Odd Mob', 2), ('WhoMadeWho', 3), ('Leveltronics', 4), ('Korolova', 5), ('KREAM', 6), ('Basstripper', 7), ('Coop', 8), ('Noise Mafia b2b Afem Syko', 9), ('&friends', 10), ('Baggi', 11), ('Barbara Lago', 12), ('Hanky', 13), ('Kamiko', 14), ('Nghtshift', 15), ('OMNOM', 16), ('PETERBLUE', 17), ('Kaskade', 18), ('Andrew Rayel', 19), ('Giuseppe Ottaviani', 20), ('Marlo', 21), ('I Hate Models', 22), ('Restricted', 23), ('Nakadia', 24), ('Subtronics', 25), ('Supergloss', 26), ('Jaidee', 27), ('ChaseWest', 28), ('Alpha 9', 29), ('Kanine b2b Sota', 30), ('Space 92 x Popof', 31), ('Thanac', 32), ('VTSS', 33), ('Kikie', 34), ('OMRI.', 35), ('Taiki Nulight', 36), ('Jamie Jones', 37), ('Green Velvet b2b Steve Angello', 38), ('Miss Monique', 39), ('Showtek', 40), ('Sickmode', 41), ('Coone', 42), ('Da Tweekaz', 43), ('Darren Styles', 44), ('FIFI', 45), ('Hamdi', 46), ('Dean Turnley', 47), ('Osmosis Jones', 48), ('Max Styler', 49), ('Lil Texas', 50), ('Bella Claxton b2b Kyle Starkey', 51), ('Mr. Sour b2b Sachi Moki', 52), ('Clara Cuvé', 53), ('Quest', 54), ('RØZ', 55), ('SundaySundae', 56), ('Sihk', 57), ('Omar+', 58), ('Afem Syko b2b Funk Tribu', 59)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'edc-thailand' and fe.year = 2026
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'edc-thailand' and fe.year = 2026;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Benwal', 0), ('Caleb Jackson', 1), ('Chaos in the CBD', 2), ('DAMEEEELA', 3), ('DART', 4), ('Dean Turnley', 5), ('DJ Seinfeld', 6), ('Drifting Clouds', 7), ('Flava D', 8), ('Hamdi', 9), ('Harry Hayes', 10), ('Helena Lauwaert', 11), ('Jamback', 12), ('Hot Dub Time Machine', 13), ('James Pepper', 14), ('Baron Von Trax', 15), ('Jayda G', 16), ('Job Jobse', 17), ('The Jungle Giants', 18), ('Kyle Starkey', 19), ('Loods', 20), ('Luuk van Dijk', 21), ('Mella Dee', 22), ('Memphis LK', 23), ('Ned Bennett', 24), ('Not Without Friends', 25), ('Osmosis Jones', 26), ('Pretty Girl', 27), ('Riordan', 28), ('Saint Ludo', 29), ('salute', 30), ('Soul Mass Transit System', 31), ('Stacie Fields', 32), ('Supergloss', 33), ('Tommy Holohan', 34), ('TWOFACED', 35), ('Willo', 36)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'lost-paradise' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'lost-paradise' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('2HOT2PLAY', 0), ('A.N.I.', 1), ('Alignment', 2), ('Angerfist', 3), ('Anxhela', 4), ('Apashe b2b VLADIMIR CAUCHEMAR', 5), ('Ascendant Vierge', 6), ('Bardix Le Gaulois', 7), ('Bassjackers', 8), ('Bekar', 9), ('Billx', 10), ('blk.', 11), ('Bou', 12), ('BYORN b2b Negitiv', 13), ('Caravel', 14), ('Creeds b2b Todiefor', 15), ('Davyboi', 16), ('Deadly Guns vs Miss K8', 17), ('Dimitri K vs Lekkerfaces', 18), ('DJ Gigola', 19), ('Schnake', 20), ('Dr Donk vs Russian Village Boys', 21), ('Dr. Peacock', 22), ('DRS vs Sandy Warez', 23), ('Eczodia', 24), ('El Desperado', 25), ('GPF', 26), ('Guy2Bezbar', 27), ('Hard Driver', 28), ('Hedex', 29), ('Holy Priest', 30), ('Hysta b2b Yoshiko', 31), ('IMHAPPY b2b DIKKE BAAP', 32), ('K Motionz', 33), ('Kaaris', 34), ('Kalash Criminel', 35), ('KARAH b2b KLOFAMA', 36), ('Kobosil', 37), ('Kotorri', 38), ('Krowdexx', 39), ('Kruelty', 40), ('KX CHR', 41), ('L2B', 42), ('LB aka Labat', 43), ('LESSSS', 44), ('Leto', 45), ('Lil Texas', 46), ('LunaKorpz vs Sandy Warez', 47), ('Mandidextrous', 48), ('Mandragora', 49), ('Martin Vachiery', 50), ('N-Vitral', 51), ('Natte Visstick', 52), ('Neek', 53), ('Nikolina', 54), ('Niska', 55), ('Nono La Grinta', 56), ('Omaks', 57), ('Onlynumbers', 58), ('Part Time Killer b2b L.zwo', 59), ('Partyraiser b2b BULLETPROOF', 60), ('Pawlowski b2b The Rocketman', 61), ('Perceval', 62), ('PLK', 63), ('Prada2000', 64), ('Protokseed', 65), ('RDØ', 66), ('Rebelion', 67), ('Restricted', 68), ('Rooler', 69), ('Samuel Moriero b2b Vortek''s', 70), ('SCHLASS', 71), ('Showtek', 72), ('Sickmode', 73), ('Sköne', 74), ('SLVL', 75), ('So Juice', 76), ('Somewhen', 77), ('Spitnoise vs Dither', 78), ('TerrorClown', 79), ('The Dark Horror', 80), ('Théa', 81), ('TITI', 82), ('Toxic Machinery', 83), ('Toza', 84), ('Trym', 85), ('Ueberrest', 86), ('Unicorn On K vs Noiseflow', 87), ('Uphoria', 88), ('Urumi', 89), ('USH', 90), ('Vald x Vladimir Cauchemar x Todiefor', 91), ('Vendex', 92), ('Vernex vs Revenja', 93), ('Vieze Asbak', 94), ('Von Bikräv b2b Todiefor', 95), ('William Luck b2b NØNAME', 96), ('WINSON', 97), ('ZAPRAVKA', 98)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'fcknye-festival' and fe.year = 2026
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'fcknye-festival' and fe.year = 2026;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Mall Grab', 0), ('Łaszewo', 1), ('nimino', 2), ('MAD.DAY', 3), ('Tiff Cornish', 4), ('Funk Tribu', 5), ('Julian Fijma', 6), ('MPH', 7), ('Oppidan', 8), ('Southstar', 9), ('WOLTERS', 10), ('Cassette', 11), ('Stacie Fields', 12), ('2charm', 13), ('Fried Pork Chop', 14), ('Jawbreakers', 15), ('Latifa Tee', 16), ('Loosie Grind', 17), ('Tiddalicious', 18)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'field-day-sydney' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'field-day-sydney' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('&friends', 0), ('Deerock', 1), ('D.O.D', 2), ('DANSYN', 3), ('Distant Matter', 4), ('Eskuche', 5), ('Fallon', 6), ('Gravagerz', 7), ('Łaszewo', 8), ('Leah Loredo', 9), ('Maesic', 10), ('Marco Faraone', 11), ('Marco Straus', 12), ('Marie Vaunt', 13), ('MPH', 14), ('New Girl', 15), ('Okayval', 16), ('Quackson', 17), ('Ragie Ban', 18), ('Rinaly', 19), ('Roddy Lima', 20), ('Sad Bois', 21), ('Silva Bumpa', 22), ('Sloane Motion', 23), ('Space 92', 24), ('Tini Gessler', 25), ('Tinykvt', 26), ('Wes Mills', 27)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'groove-cruise' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'groove-cruise' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Akira', 0), ('DJ Bea', 1), ('Blofeld', 2), ('Decoy b2b Headquarter', 3), ('Dozikur', 4), ('Eska b2b Kamcza', 5), ('Fly Lies b2b Impra', 6), ('Furious Freaks', 7), ('Im Cyber', 8), ('Magenta', 9), ('Marvi', 10), ('Mind:Freqnz', 11), ('Pixie', 12), ('Schwan', 13), ('Shmidoo', 14), ('Sofiqa', 15), ('Spill', 16), ('Thiew', 17), ('Tian', 18), ('Bifidus Aktif', 19), ('Ceeya', 20), ('Deadly Viperz', 21), ('Derrick', 22), ('Drawn Moon', 23), ('Fallen Gemini b2b Gesiman', 24), ('Ghonzales', 25), ('Kan-Jacca', 26), ('M4Y4', 27), ('Madface', 28), ('N:Force', 29), ('PRDK', 30), ('Prolix b2b Pythius', 31), ('Snookey', 32), ('Stanzim', 33), ('Tony Terra', 34), ('X.Morph', 35), ('Zigi SC', 36)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'let-it-roll-winter' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'let-it-roll-winter' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('ACRAZE', 0), ('Adame Twins', 1), ('Adrián Mills', 2), ('Avello', 3), ('Bardo', 4), ('BOLO', 5), ('Bou', 6), ('Boys Noize', 7), ('Casey Club', 8), ('Chris Lorenzo', 9), ('Clara Cuvé', 10), ('Close Friends Only', 11), ('Cole Knight', 12), ('Cole Terrazas', 13), ('Costa', 14), ('Crankdat', 15), ('Devault', 16), ('Diplo', 17), ('DISCIP', 18), ('DJ Guestlist', 19), ('Elvis Guetta', 20), ('ERO808', 21), ('Fatboy Slim', 22), ('Friction', 23), ('Greg 99', 24), ('Hershe', 25), ('HNTR', 26), ('Jai Wolf', 27), ('Jon Casey', 28), ('JUOS', 29), ('Justin Martin', 30), ('Kaleena Zanders', 31), ('KinAhau', 32), ('KOMPANY', 33), ('KREAM', 34), ('Lavern', 35), ('Layton Giordani', 36), ('Mary Droppinz', 37), ('Matroda', 38), ('Max Styler', 39), ('Mellizos', 40), ('Mindchatter', 41), ('NGHTMRE', 42), ('NOCAPZ.', 43), ('Osmosis Jones', 44), ('Rommii', 45), ('Salome', 46), ('San Holo', 47), ('San Pacho', 48), ('Serafina', 49), ('SLANDER', 50), ('Trouble', 51), ('TAPE B', 52), ('TroyBoi', 53), ('UNIIQU3', 54), ('VTSS', 55), ('Walker & Royce', 56), ('Wooli', 57)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'edsea' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'edsea' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Illenium', 0), ('Martin Garrix', 1), ('Cassian', 2), ('Cloonee', 3), ('FISHER', 4), ('Gryffin b2b Odd Mob', 5), ('Hannah Laing', 6), ('Kayzo', 7), ('Kettama', 8), ('Korolova', 9), ('Laidback Luke', 10), ('Dash Berlin', 11), ('Coone', 12), ('Da Tweekaz', 13), ('Deborah De Luca b2b Eli Brown', 14), ('BLOND:ISH', 15), ('NGHTMRE', 16), ('Ray Volpe', 17), ('Sasha & Digweed', 18), ('Surf Mesa', 19), ('SVDDEN DEATH', 20), ('DJ Sash!', 21), ('Silver Panda', 22), ('Alyssa Jolee', 23), ('Philou', 24), ('Dom Dolla', 25), ('Fatboy Slim', 26), ('Ben UFO b2b Four Tet', 27), ('Apashe', 28), ('BadWolf', 29), ('Brennan Heart', 30), ('Carlita', 31), ('Chloé Caillet b2b Job Jobse', 32), ('DJ Harvey', 33), ('I Hate Models', 34), ('John Askew + Simon Patterson', 35), ('Mandragora', 36), ('Mella Dee', 37), ('Nico Moreno', 38), ('Luciano', 39), ('Paul van Dyk', 40), ('SLANDER', 41), ('Sub Zero Project', 42), ('Vintage Culture', 43), ('Zack Fox', 44), ('Zombies In Miami', 45), ('Jamback', 46), ('Alpha 9', 47), ('Devault', 48), ('Rommii', 49), ('DØMINA', 50), ('Marie Vaunt', 51), ('Tiësto', 52), ('Adriatique', 53), ('Ben Klock b2b SHDW', 54), ('Damian Lazarus', 55), ('Dax J', 56), ('Don Diablo', 57), ('Dusky', 58), ('Galantis', 59), ('Kungs', 60), ('Michael Bibi', 61), ('Richie Hawtin', 62), ('WhoMadeWho', 63), ('Wooli', 64), ('Lost Kings', 65), ('Mary Droppinz', 66), ('Łaszewo', 67), ('Jackie Hollander', 68), ('Fatima Hajji', 69), ('Bad Boombox b2b Mija', 70), ('Ranger Trucco', 71), ('OMNOM b2b Walker & Royce', 72), ('ChaseWest', 73), ('Close Friends Only', 74), ('Discip', 75), ('GUDFELLA', 76), ('3BallMTY', 77)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'edc-mexico' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'edc-mexico' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Adaro', 0), ('Adrenalize', 1), ('Anderex', 2), ('Angerfist', 3), ('Atmozfears', 4), ('Aversion', 5), ('B-Front', 6), ('Brennan Heart', 7), ('Complex', 8), ('Coone', 9), ('D-Charged', 10), ('D-Sturb', 11), ('Da Tweekaz', 12), ('Dark-E', 13), ('Deepack', 14), ('Digital Punk', 15), ('E-Force', 16), ('Exproz', 17), ('Hard Driver', 18), ('Holy Priest vs Sub Zero Project', 19), ('Jason Payne', 20), ('Jay Reeve', 21), ('Kemal', 22), ('Kili', 23), ('Krowdexx', 24), ('Mark With A K & MC Chucky', 25), ('MC Nolz', 26), ('Minus Militia', 27), ('Miss Puss', 28), ('Missy', 29), ('Mutilator', 30), ('Noisecontrollers', 31), ('Outsiders', 32), ('Pat B', 33), ('Paul Elstak', 34), ('Phuture Noize', 35), ('Radical Redemption', 36), ('Ran-D', 37), ('Rebelion', 38), ('Refuzion', 39), ('Regain', 40), ('Revelation', 41), ('Rooler', 42), ('Ruthless', 43), ('Satirized', 44), ('Serzo', 45), ('T.M.O.', 46), ('The Purge', 47), ('The Saints', 48), ('The Smiler', 49), ('The Straikerz', 50), ('Unresolved', 51), ('Vertile', 52), ('Villain', 53), ('Warface', 54), ('Wildstylez', 55), ('Yoshiko', 56), ('Zelecter', 57)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'reverze' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'reverze' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Adiel & Quest', 0), ('Amelie Lens', 1), ('Ben Klock & MARRØN', 2), ('Club Angel', 3), ('Lammer', 4), ('Niiomi', 5), ('Olive F', 6), ('SAIDAH & Skin on Skin', 7), ('Bambounou & Isaac Carter', 8), ('Bella Claxton & Tjade', 9), ('Faster Horses', 10), ('Future.666', 11), ('Helena Lauwaert', 12), ('Kolter', 13), ('Shanti Celeste', 14), ('Yanamaste', 15)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'dgtl' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'dgtl' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Adam Beyer', 0), ('Afrojack', 1), ('Alison Wonderland b2b Tiffany Day', 2), ('Armin van Buuren', 3), ('Boris Brejcha b2b Eric Prydz', 4), ('Boys Noize', 5), ('BUNT.', 6), ('Calvin Harris', 7), ('DJ Pee .Wee', 8), ('Dom Dolla', 9), ('Holy Priest', 10), ('I Hate Models', 11), ('Indira Paganotto', 12), ('It''s Murph', 13), ('KlangKuenstler', 14), ('Liquid Stranger', 15), ('Marshmello b2b Subtronics', 16), ('Martin Garrix', 17), ('Mau P', 18), ('Michael Bibi', 19), ('Miss Monique', 20), ('Nico Moreno b2b Novah', 21), ('Sara Landry', 22), ('SOFI TUKKER', 23), ('Steve Aoki', 24)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'ultra-miami' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'ultra-miami' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('2High aka Adrián Mills', 0), ('Adiel b2b Quest', 1), ('Ahmed Spins', 2), ('Alarico b2b Chlär b2b Yanamaste', 3), ('Beltran b2b Ben Sterling', 4), ('Ben Klock b2b Rødhåd', 5), ('Ben UFO b2b Enzo Siragusa', 6), ('Biia', 7), ('Carlita b2b Rossi.', 8), ('Charlotte de Witte', 9), ('Cinthie', 10), ('CIRILLO', 11), ('Cloudy b2b KI/KI', 12), ('Dennis Cruz', 13), ('Enrico Sangiuliano', 14), ('fumi b2b ÜBERKIKZ', 15), ('Funk Tribu', 16), ('I Hate Models', 17), ('Indira Paganotto', 18), ('Jane Fitz', 19), ('Joseph Capriati', 20), ('Josh Baker', 21), ('Kalte Liebe', 22), ('Kevin de Vries b2b Maceo Plex', 23), ('Loco Dice', 24), ('Mau P', 25), ('Mischluft b2b Serafina', 26), ('Nina Kraviz', 27), ('Novah', 28), ('Pan-Pot', 29), ('Rhadoo', 30), ('Richie Hawtin', 31), ('Sama'' Abdulhadi', 32), ('Seebase', 33), ('Seth Troxler', 34), ('Sven Väth', 35), ('Ueberrest', 36), ('WhoMadeWho', 37)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'time-warp' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'time-warp' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Jayda G', 0), ('Max Dean', 1), ('Badger', 2), ('CC:DISCO!', 3), ('Chloë Robinson', 4), ('Dan Shake', 5), ('Ella Knight', 6), ('Erol Alkan', 7), ('Luke Una', 8), ('Flava D', 9), ('Harriet Jaxxon', 10), ('Kara', 11), ('Laidlaw', 12), ('Locky', 13), ('Marlie', 14), ('Reeshy', 15), ('Ross From Friends', 16), ('Voltage', 17), ('Woody Cook', 18)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'snowbombing' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'snowbombing' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Amelie Lens', 0), ('Dr. Peacock', 1), ('Neelix', 2), ('Ueberrest b2b Azzel 447', 3)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'mayday' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'mayday' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Creeds', 0), ('Fakear', 1), ('LB aka Labat', 2), ('NTO', 3), ('Ogazón', 4), ('Paramida', 5), ('Vendex', 6), ('25ème Heure', 7), ('Agathe Mougin', 8), ('Automatic Writing', 9), ('Bella Claxton', 10), ('Emma B', 11), ('Gabrielle Kwarteng', 12), ('Iman Janes', 13), ('Maco Maria', 14), ('Pureblast', 15), ('Two Dots', 16), ('Vel', 17), ('Eczodia', 18), ('Étienne de Crécy', 19), ('Kobosil', 20), ('Schrotthagen', 21), ('Somewhen', 22), ('Worakls', 23), ('2HOT2PLAY', 24), ('Alycia Bezgo', 25), ('Bérou', 26), ('Schnake', 27), ('Eshka', 28), ('Meyem', 29), ('NYCO', 30), ('Parallelle', 31), ('Piazza', 32), ('Thelma', 33), ('Urumi', 34), ('Yenkov', 35)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'marvellous-island' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'marvellous-island' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('KlangKuenstler', 0), ('Davyboi', 1), ('DJ Dreckisch', 2), ('Johannes Schuster', 3), ('Kobosil', 4), ('Kuko', 5), ('Lola Cerise', 6), ('Nachtigaller b2b Kotorri', 7), ('Paraçek', 8), ('Prada2000', 9), ('Saika', 10), ('Schrotthagen', 11), ('Teletimmy', 12), ('WINSON', 13)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'world-club-dome' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'world-club-dome' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('5 Seconds of Summer', 0), ('Ally Nicholas', 1), ('Ando San', 2), ('ASAVA', 3), ('Basement', 4), ('Better Lovers', 5), ('Big Ass Truck I.E.', 6), ('Bilmuri', 7), ('blink-182', 8), ('Body Count', 9), ('Bodysnatcher', 10), ('breakkaway', 11), ('Bring Me the Horizon', 12), ('Cage Fight', 13), ('Cancer Bats', 14), ('Carcass', 15), ('Carpenter Brut', 16), ('Castle Rat', 17), ('Cenobia', 18), ('Clutch', 19), ('Comastatic', 20), ('Comeback Kid', 21), ('Converge', 22), ('Currents', 23), ('Dayseeker', 24), ('Deaf Havana', 25), ('DeathbyRomy', 26), ('Dexter and The Moonrocks', 27), ('Dogma', 28), ('DOWN', 29), ('Dragged Under', 30), ('EMNW', 31), ('Evanescence', 32), ('Faith No More', 33), ('Fit For A King', 34), ('Ghostemane', 35), ('grandson', 36), ('Guilt Trip', 37), ('GWAR', 38), ('HANABIE.', 39), ('Hawthorne Heights', 40), ('HEALTH', 41), ('Heaven''s Basement', 42), ('High Vis', 43), ('Highly Suspect', 44), ('Holding Absence', 45), ('Hollow Pact', 46), ('Honey Revenge', 47), ('Hot Mulligan', 48), ('I Prevail', 49), ('Jinjer', 50), ('Karen Dió', 51), ('Kreator', 52), ('Ladrones', 53), ('Locked Shut', 54), ('Malevolence', 55), ('Maple''s Pet Dinosaur', 56), ('Mötley Crüe', 57), ('Murderdolls', 58), ('Nails', 59), ('Napalm Death', 60), ('Nasty', 61), ('never easy', 62), ('Orbit Culture', 63), ('Pain Of Truth', 64), ('Paledusk', 65), ('Parkway Drive', 66), ('Pierce The Veil', 67), ('Point North', 68), ('PRESIDENT', 69), ('Primus', 70), ('PVRIS', 71), ('Reclus.É', 72), ('Riff Wood', 73), ('sace6', 74), ('Senses Fail', 75), ('Showing Teeth', 76), ('SKYND', 77), ('Soft Play', 78), ('Soil', 79), ('SPEED', 80), ('Split Chain', 81), ('Split Dogs', 82), ('Static Dress', 83), ('Static-X', 84), ('Terror', 85), ('The Dark.FM', 86), ('The Devil Wears Prada', 87), ('The Hives', 88), ('The Howling', 89), ('The Prodigy', 90), ('The Raven Age', 91), ('Trash Talk', 92), ('Turnstile', 93), ('Villanelle', 94), ('Violent Vira', 95), ('Waterparks', 96), ('Windwaker', 97), ('Winona Fighter', 98), ('XCOMM', 99)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'download-festival' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'download-festival' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Gojira', 0), ('blink-182', 1), ('Faith No More', 2), ('Evanescence', 3), ('Parkway Drive', 4), ('Mötley Crüe', 5), ('Judas Priest', 6), ('Marilyn Manson', 7), ('The Prodigy', 8), ('Turnstile', 9), ('LANDMVRKS', 10), ('Simple Plan', 11), ('Bullet For My Valentine', 12), ('Lorna Shore', 13), ('Slash', 14), ('Motionless In White', 15), ('Europe', 16), ('Mass Hysteria', 17), ('Billy Talent', 18), ('The Interrupters', 19), ('I Prevail', 20), ('Down', 21), ('Primus', 22), ('Sevendust', 23), ('Carpenter Brut', 24), ('Killswitch Engage', 25), ('Ghostemane', 26), ('Static-X', 27), ('Daughtry', 28), ('Bruce Dickinson', 29), ('Tom Morello', 30), ('Staind', 31), ('Body Count feat. Ice-T', 32), ('Sick of It All', 33), ('Agnostic Front', 34), ('Madball', 35), ('Terror', 36), ('Converge', 37), ('Bad Religion', 38), ('Millencolin', 39), ('IDLES', 40), ('Viagra Boys', 41), ('The Exploited', 42), ('GBH', 43), ('Discharge', 44), ('King Gizzard & the Lizard Wizard', 45), ('Dinosaur Jr.', 46), ('Rival Sons', 47), ('Blue Öyster Cult', 48), ('Clutch', 49), ('Fu Manchu', 50), ('Earth', 51), ('Monolord', 52), ('The Mars Volta', 53), ('Neurosis', 54), ('Boris', 55), ('Failure', 56), ('Anna von Hausswolff', 57), ('Emma Ruth Rundle', 58), ('Death To All', 59), ('Napalm Death', 60), ('Arch Enemy', 61), ('Children Of Bodom', 62), ('Cryptopsy', 63), ('Nile', 64), ('Incantation', 65), ('Therion', 66), ('Symphony X', 67), ('Kreator', 68), ('Overkill', 69), ('Destruction', 70), ('GWAR', 71), ('Michael Schenker', 72), ('U.D.O.', 73), ('Grave Digger', 74), ('Dimmu Borgir', 75), ('Cradle Of Filth', 76), ('Pig Destroyer', 77), ('Insomnium', 78), ('Brujeria', 79), ('Benediction', 80), ('Coroner', 81), ('Nailbomb', 82), ('Metal Church', 83)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'hellfest' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'hellfest' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Adriana Lopez', 0), ('Aurora Halal', 1), ('Busy P b2b Girl Ultra', 2), ('Collabs3000', 3), ('Cornelius', 4), ('Donato Dozzy & Batu', 5), ('Drizzyclare', 6), ('Ehua & Flore', 7), ('Frost Children', 8), ('Funk Assault', 9), ('Goldie', 10), ('Honey Dijon', 11), ('Job Jobse', 12), ('Kaitlyn Aurelia Smith', 13), ('KI/KI', 14), ('Kristina', 15), ('Opal Sunn', 16), ('Oscar Mulero', 17), ('Salome', 18), ('Tash LC', 19), ('TK MAMI', 20), ('Tokischa', 21), ('Yu Su', 22), ('Yung Lean', 23)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'sonar' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'sonar' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Sam Fender', 0), ('Harry Styles', 1), ('Billie Eilish', 2), ('Cher', 3), ('Massive Attack', 4), ('Sombr', 5), ('Little Simz', 6), ('Chase & Status', 7), ('The xx', 8), ('Lily Allen', 9), ('Ezra Collective', 10), ('Kraftwerk', 11), ('ADÉLA', 12), ('Angine de Poitrine', 13), ('Atarashii Gakko!', 14), ('The Avalanches', 15), ('Basement Jaxx', 16), ('Blood Orange', 17), ('Bonobo', 18), ('Christine and the Queens', 19), ('CHVRCHES', 20), ('Confidence Man', 21), ('Crowded House', 22), ('De La Soul', 23), ('Dinosaur Jr.', 24), ('Ecca Vandal', 25), ('Ellie Goulding', 26), ('Fat Freddy''s Drop', 27), ('FKA Twigs', 28), ('Flo', 29), ('Florence Road', 30), ('Getdown Services', 31), ('Hot Chip', 32), ('Jamie T', 33), ('Josh Baker b2b Kettama b2b Prospa', 34), ('Kacey Musgraves', 35), ('Keo', 36), ('Kingfishr', 37), ('King Gizzard & the Lizard Wizard', 38), ('Leon Bridges', 39), ('Lianne La Havas', 40), ('Lola Young', 41), ('Mike D 5D', 42), ('Moonchild Sanelly', 43), ('NAO', 44), ('Nia Archives', 45), ('Primal Scream', 46), ('Robyn', 47), ('Saint Etienne', 48), ('Sammy Virji', 49), ('Sienna Spiro', 50), ('Skye Newman', 51), ('Thee Sacred Souls', 52), ('The Streets', 53), ('Teddy Swims', 54), ('Texas', 55), ('Thundercat', 56), ('Tinariwen', 57), ('Underscores', 58), ('Underworld', 59), ('The War on Drugs', 60), ('Westside Cowboy', 61), ('The Womack Sisters', 62), ('Wunderhorse', 63), ('Young Fathers', 64)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'glastonbury' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'glastonbury' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Placebo', 0), ('Angèle', 1), ('Vald x Vladimir Cauchemar x Todiefor', 2), ('BUNT.', 3), ('Skip The Use', 4), ('Ultra Vomit', 5), ('Vitalic', 6), ('PLK', 7), ('Theodora', 8), ('Kneecap', 9), ('Nico Moreno', 10), ('Trinix', 11), ('David Guetta', 12), ('Ino Casablanca', 13), ('Yuston XIII', 14)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'garorock' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'garorock' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('The Chemical Brothers', 0), ('5 Seconds of Summer', 1), ('ADÉLA', 2), ('Bleachers', 3), ('Ellie Goulding', 4), ('Foals', 5), ('Robyn', 6), ('Royal Blood', 7), ('Suki Waterhouse', 8)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'opener-festival' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'opener-festival' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Ninho', 0), ('Placebo', 1), ('Jain', 2), ('Novah', 3), ('RnBoi', 4), ('Two Door Cinema Club', 5), ('Chalk', 6), ('Vianney', 7), ('Dimitri Vegas', 8), ('Foals', 9), ('I Hate Models', 10), ('16 Horsepower', 11), ('Adèle Castillon', 12), ('Jalen Ngonda', 13), ('La Rvfleuze', 14), ('Angèle', 15), ('Tiakola', 16), ('Angine de Poitrine', 17), ('Royal Blood', 18), ('Boys Noize', 19), ('DIIV', 20), ('Dub Inc', 21), ('French 79', 22), ('Nono La Grinta', 23), ('Sam Sauvage', 24), ('The Strokes', 25), ('Mike D 5D', 26), ('Ofenbach', 27), ('Suzane', 28), ('La Fève', 29), ('Oscar and the Wolf', 30), ('Sébastien Tellier', 31)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'beauregard' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'beauregard' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('PLK', 0), ('La Fouine', 1), ('Angine de Poitrine', 2), ('Théa', 3), ('Perceval', 4), ('Revnoir', 5), ('LESSSS', 6), ('Danyl', 7), ('Boko Yout', 8), ('Fantom 243', 9), ('Placebo', 10), ('Turnstile', 11), ('Interpol', 12), ('Cassius', 13), ('16 Horsepower', 14), ('Makala', 15), ('Westside Cowboy', 16), ('High Vis', 17), ('Jersey', 18), ('LinLin', 19), ('(D)Juno', 20), ('Martin Garrix', 21), ('Editors', 22), ('Kyo', 23), ('Jain', 24), ('Dominique A', 25), ('Novah', 26), ('Paledusk', 27), ('Miimii KDS', 28), ('The Womack Sisters', 29), ('Gurriers', 30), ('Darlingchouchou', 31), ('Muse', 32), ('Violet Grohl', 33), ('Caesaria', 34)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'les-eurockeennes' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'les-eurockeennes' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('ADÉLA', 0), ('Amelie Lens', 1), ('Angèle', 2), ('Bleech', 3), ('Bonobo', 4), ('Boys Noize', 5), ('DIIV', 6), ('Dinosaur Jr.', 7), ('Froukje', 8), ('Gurriers', 9), ('Interpol', 10), ('James Blake', 11), ('Jungle', 12), ('Kaleo', 13), ('Keo', 14), ('Massive Attack', 15), ('mgk', 16), ('Muse', 17), ('Myles Smith', 18), ('The Neighbourhood', 19), ('Nothing But Thieves', 20), ('Pommelien Thijs', 21), ('Pond', 22), ('Royal Blood', 23), ('Sam Fender', 24), ('Sofia Isella', 25), ('Sombr', 26), ('Suki Waterhouse', 27), ('Tame Impala', 28), ('Tricky', 29), ('Turnstile', 30), ('Warhaus', 31), ('Wilco', 32), ('Willow', 33), ('5 Seconds of Summer', 34)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'rock-werchter' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'rock-werchter' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Limp Bizkit', 0), ('Busta Rhymes', 1), ('Holy Priest', 2), ('Kettama', 3), ('KI/KI', 4), ('La Fève', 5), ('Netsky', 6), ('Novah', 7), ('Paul Kalkbrenner', 8), ('Pegassi', 9), ('PLK', 10), ('Stand High Patrol', 11), ('Teddybear', 12), ('Angerfist', 13), ('Anthony B', 14), ('BEN plg', 15), ('Bou', 16), ('Camo & Krooked', 17), ('Channel Tres', 18), ('Davyboi', 19), ('Folamour', 20), ('Guilt Trip', 21), ('Hatebreed', 22), ('Hugo TSR', 23), ('Igorrr', 24), ('Iseo & Dodosound', 25), ('Lil Texas', 26), ('Natte Visstick', 27), ('Nikolina', 28), ('NTO', 29), ('Onlynumbers', 30), ('Prada2000', 31), ('Rise Of The Northstar', 32), ('Roland Cristal', 33), ('Sköne b2b Le Wanski', 34), ('Sniper', 35), ('Ueberrest', 36), ('Vieze Asbak', 37), ('VTSS', 38), ('Yoshiko', 39), ('ZAPRAVKA', 40), ('ZEP', 41), ('Ziak', 42)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'dour-festival' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'dour-festival' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('David Guetta', 0), ('Paul Kalkbrenner', 1), ('Tokio Hotel', 2), ('Kyo', 3), ('Ino Casablanca', 4), ('Mosimann', 5), ('Teddybear', 6), ('Theodora', 7)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'musilac' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'musilac' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Theodora', 0), ('Vianney', 1), ('Soprano', 2), ('Christophe Maé', 3), ('Tiakola', 4), ('Mosimann', 5), ('Grand Corps Malade', 6), ('Zazie', 7), ('MC Solaar & Youssoupha', 8), ('Fatal Bazooka', 9), ('Rnboi', 10), ('Teddybear', 11), ('Adèle Castillon', 12), ('Hubert Félix Thiéfaine', 13), ('Camille', 14), ('Eva', 15), ('Chilly Gonzales', 16), ('Pierre de Maere', 17), ('Juste Shani', 18)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'francofolies-la-rochelle' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'francofolies-la-rochelle' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Muse', 0), ('MC Solaar & Youssoupha', 1), ('16 Horsepower', 2), ('Angèle', 3), ('Ben Harper & The Innocent Criminals', 4), ('Timmy Trumpet', 5), ('Eva', 6), ('Ino Casablanca', 7), ('Teddybear', 8), ('Ghinzu', 9), ('Theodora', 10), ('SDM', 11), ('Kraftwerk', 12), ('Jain', 13), ('Marguerite', 14), ('The Avener', 15), ('Ibeyi', 16), ('Sam Sauvage', 17), ('Placebo', 18), ('Vianney', 19), ('Meryl', 20), ('Triangle des Bermudes', 21), ('Suzanne Vega', 22)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'les-vieilles-charrues' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'les-vieilles-charrues' and fe.year = 2027;

insert into public.edition_artists (edition_id, artist_id, order_index)
select e.id, a.id, e.base + v.ord
from (values ('Robbie Williams', 0), ('The Strokes', 1), ('The Neighbourhood', 2), ('Sombr', 3), ('Alex Warren', 4), ('Ellie Goulding', 5), ('5 Seconds of Summer', 6), ('Paula Hartmann', 7), ('SSIO', 8), ('Saint Levant', 9), ('PA69', 10), ('Angèle', 11), ('Filow', 12), ('White Lies', 13), ('A.N.I.', 14), ('Serafina', 15), ('Florence Road', 16), ('Between Friends', 17), ('Idiotape', 18), ('Mcr-T', 19), ('Mariybu', 20)) as v(name, ord)
join public.artists a on lower(a.name) = lower(v.name)
cross join (
  select fe.id, coalesce((select max(ea.order_index) from public.edition_artists ea where ea.edition_id = fe.id), -1) + 1 as base
  from public.festival_editions fe join public.festivals f on f.id = fe.festival_id
  where f.slug = 'lollapalooza-berlin' and fe.year = 2027
) e
on conflict (edition_id, artist_id) do nothing;
update public.festival_editions fe set lineup_published = true
from public.festivals f where f.id = fe.festival_id and f.slug = 'lollapalooza-berlin' and fe.year = 2027;

-- Les Eurockéennes 2027: official programmation page prints "2, 3, 4 et 5 juillet 2027"
-- (vendredi 2 -> lundi 5); the catalog had 1-4 July. Same 4-day length, shifted one day.
update public.festival_editions fe set start_date = '2027-07-02', end_date = '2027-07-05'
from public.festivals f where f.id = fe.festival_id and f.slug = 'les-eurockeennes' and fe.year = 2027;
