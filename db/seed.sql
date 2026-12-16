-- Seed data for the NZ hike planner.
-- my_notes is NULL for wishlist hikes and gets filled in after doing them.

INSERT INTO hikes (name, region, distance_km, duration_min_hours, duration_max_hours, difficulty, track_type, status, description, my_notes, source_url)
VALUES
    (
        'Puhinui Stream Forest Trail',
        'Auckland',
        4.0,
        1.0, 
        1.5, 
        'easy', 
        'loop', 
        'wishlist',
        'Easy loop through native bush beside a stream that links Tōtara Park and the Auckland Botanic Gardens.',
        NULL,
     'https://www.aucklandcouncil.govt.nz/en/parks-recreation/get-outdoors/find-a-walk/puhinui-stream-forest-trail.html'
     ),
    ('Mercer Bay Loop Track', 'Auckland', 2.7, 1.0, 1.0, 'easy', 'loop', 'done',
     'Short, steep coastal loop above Piha and Karekare with cliff-top views over the Tasman Sea. Open 6am to 9pm.',
     'I''ve been here. So beautiful: wind, sea, waves crashing on the rocks below. Great for sunset. The walk up was challenging but the viewpoint is amazing, surreal.',
     'https://www.aucklandnz.com/explore/mercer-bay-loop-track'),

    ('Te Henga Walkway (to Tirikohua Point)', 'Auckland', 3.6, 2.0, 2.0, 'moderate', 'return', 'done',
     'Coastal walk with a steady incline to cliff-top views over the beach; narrow sections along the top.',
     'I''ve been here. Nice incline, beautiful sea, close to the beach. Stunning views of the whole beach from the top. Some narrow path along the top.',
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/auckland/places/muriwai-and-te-henga-area/tracks/te-henga-walkway/'),

    ('Rangitoto Summit Track', 'Auckland', 7.0, 2.0, 2.0, 'moderate', 'return', 'done',
     'Ferry to Rangitoto Island, then a climb from the wharf over volcanic rock and lava fields to 360-degree views of the Hauraki Gulf. Timed by the ferry: check the last departure from the island before you go.',
     'Done it. The boat ride is part of the fun. Walk over volcanic rock and lava fields. On a hot sunny day the top is really bright and exposed.',
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/auckland/places/rangitoto-island/tracks/rangitoto-summit-track/'),

    ('Omanawanui Track', 'Auckland', 6.0, 2.0, 3.0, 'moderate', 'return', 'done',
     'Steep coastal ridge walk in the Waitākere Ranges with many stairs and views over the Manukau Heads; one short rock section has a chain to hold.',
     'People say it''s easy, but my calves have never burned so much. Lots of stairs, good sweat, amazing view. Would do it again. There''s a short rock section with no rails or steps where you climb using a chain and the rock edges.',
     'https://ourauckland.aucklandcouncil.govt.nz/news/2022/05/walk-the-wild-west-on-the-spectacular-omanawanui-track/'),

    ('Mt Tamahunga Track', 'Auckland', 10.0, 4.0, 5.0, 'hard', 'return', 'wishlist',
     'Forest climb with coastal views.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/auckland/places/warkworth-area/tracks/mt-tamahunga-walkway/'),

    ('Mangawhai Cliffs Walkway', 'Northland', 5.0, 2.0, 3.0, 'moderate', 'loop', 'wishlist',
     'Coastal cliff-top walk that returns along the beach; the sand can be hard going. Check tide times before going.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/northland/places/waipu-area/things-to-do/mangawhai-cliffs-walkway/'),

    ('Mount Manaia Track', 'Northland', 4.0, 2.0, 2.0, 'moderate', 'return', 'wishlist',
     'Steep bush climb with lots of stairs to jagged volcanic rock at the top, overlooking Whangārei Harbour.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/northland/places/whangarei-heads-area/things-to-do/mount-manaia-track/'),

    ('Te Whara (Bream Head) Track', 'Northland', 7.5, 5.0, 6.0, 'hard', 'one-way', 'wishlist',
     'Steep, stair-heavy coastal walk through native bush and rugged ridges, with narrow sections and big views. One-way, so plan transport at the end.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/northland/places/whangarei-heads-area/things-to-do/te-whara-track/'),

    ('Hakarimata Summit Track', 'Waikato', 4.0, 2.5, 3.0, 'moderate', 'return', 'wishlist',
     'Many stairs through dense bush to a summit lookout.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/waikato/places/hakarimata-scenic-reserve/tracks/hakarimata-summit-track/'),

    ('Wairēre Falls Track', 'Waikato', 5.0, 3.0, 4.0, 'moderate', 'return', 'wishlist',
     'Rocky, rooty track with steep steps to a lookout at a tall waterfall.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/bay-of-plenty/places/kaimai-mamaku-conservation-park/things-to-do/tracks/wairere-falls-track/'),

    ('Mautohe Cathedral Cove Track', 'Waikato', 5.0, 1.5, 1.5, 'easy', 'return', 'wishlist',
     'Coastal walk to the Cathedral Cove sea arch near Hahei.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/coromandel/places/hahei-area/tracks/mautohe-cathedral-cove-walk/'),

    ('The Pinnacles (Kauaeranga Kauri Trail)', 'Waikato', 14.0, 6.0, 8.0, 'hard', 'return', 'wishlist',
     'Hard climb on old stone steps, swing bridges and metal ladders up volcanic spires, with stunning views from the top.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/coromandel/places/coromandel-forest-park/things-to-do/kauaeranga-kauri-trail/'),

    ('Mount Karioi Track', 'Waikato', 7.9, 3.5, 4.0, 'hard', 'return', 'wishlist',
     'Steep, muddy bush climb with chains and ladders near the top, overlooking Raglan''s surf coast.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/waikato/places/karioi-area/tracks/karioi-track/'),

    ('Mount Te Aroha Summit Track', 'Waikato', 7.4, 3.0, 4.0, 'hard', 'return', 'wishlist',
     'Steep gravel and root climb to 360-degree views over the surrounding land.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/bay-of-plenty/places/kaimai-mamaku-conservation-park/things-to-do/tracks/te-aroha-summit-track/'),

    ('Taranaki Falls Walk', 'Manawatū-Whanganui', 6.0, 2.0, 2.0, 'easy', 'loop', 'wishlist',
     'Easy loop on gravel and through forest to a waterfall.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/central-north-island/places/tongariro-national-park/things-to-do/tracks/taranaki-falls-walking-track/'),

    ('Tongariro Alpine Crossing', 'Manawatū-Whanganui', 19.4, 6.0, 8.0, 'hard', 'one-way', 'done',
     'One-way volcanic alpine crossing past steaming craters and coloured lakes, with loose scree slopes; needs a shuttle. Outside summer it is an alpine trip needing proper gear or a guide.',
     'I''ve been here. Did it in the snow with a guide. Tough but the sulphur lakes were stunning. Would do it again in summer with friends and proper gear. The loose scree slopes are hard going.',
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/central-north-island/places/tongariro-national-park/things-to-do/tracks/tongariro-alpine-crossing/'),

    ('Pouākai Crossing', 'Taranaki', 19.0, 7.5, 9.5, 'hard', 'one-way', 'wishlist',
     'One-way volcanic walk across scree and boardwalks past tarns that reflect Taranaki Maunga.',
     NULL,
     'https://www.doc.govt.nz/parks-and-recreation/places-to-go/taranaki/places/egmont-national-park/things-to-do/tracks/pouakai-crossing/')
ON CONFLICT (name) DO NOTHING;