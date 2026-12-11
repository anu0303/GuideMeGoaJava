USE guideme_goa;

-- ------------------------------------------------------------
-- categories
-- ------------------------------------------------------------
INSERT INTO categories (name, icon, description) VALUES
('Beaches',   'waves',    'Coastline stretches for sunbathing, watersports and sunsets'),
('Heritage',  'landmark', 'Churches, forts and Indo-Portuguese architecture'),
('Nature',    'leaf',     'Waterfalls, sanctuaries and spice plantations'),
('Nightlife', 'moon',     'Beach shacks, clubs and flea markets'),
('Food',      'utensils', 'Goan cafes, seafood shacks and local markets');

-- ------------------------------------------------------------
-- places
-- ------------------------------------------------------------
INSERT INTO places (name, category_id, region, latitude, longitude, description, best_time, entry_fee, rating, image_url) VALUES
('Baga Beach', 1, 'North Goa', 15.5553, 73.7517,
 'Lively beach known for water sports, beach shacks and nightlife along the shore.',
 'Nov–Feb, evening', 'Free', 4.3, 'https://commons.wikimedia.org/wiki/Special:FilePath/Baga_Beach-Goa_India-Andres_Larin.jpg?width=800'),
('Palolem Beach', 1, 'South Goa', 15.0100, 74.0233,
 'Crescent-shaped, calmer beach popular for kayaking and quiet stays.',
 'Nov–Mar, morning', 'Free', 4.6, 'https://commons.wikimedia.org/wiki/Special:FilePath/Palolem_Beach_India.jpg?width=800'),
('Basilica of Bom Jesus', 2, 'North Goa', 15.5009, 73.9114,
 'UNESCO World Heritage church in Old Goa holding the relics of St. Francis Xavier.',
 'Sep–Mar, morning', 'Free', 4.7, 'https://commons.wikimedia.org/wiki/Special:FilePath/Basilica_of_Bom_Jesus,_Goa_2.jpg?width=800'),
('Fort Aguada', 2, 'North Goa', 15.4925, 73.7738,
 '17th-century Portuguese fort overlooking the Arabian Sea, with a lighthouse.',
 'Oct–Mar, sunset', '₹25', 4.5, 'https://commons.wikimedia.org/wiki/Special:FilePath/Fort_Aguada_Goa.JPG?width=800'),
('Dudhsagar Falls', 3, 'South Goa', 15.3144, 74.3144,
 'Four-tiered waterfall on the Goa–Karnataka border, reachable by jeep safari or trek.',
 'Jun–Sep (monsoon flow)', '₹400 (jeep safari)', 4.6, 'https://commons.wikimedia.org/wiki/Special:FilePath/Dudhsagar_Waterfalls.jpg?width=800'),
('Anjuna Flea Market', 4, 'North Goa', 15.5738, 73.7405,
 'Weekly Wednesday market with handicrafts, clothes and live music.',
 'Nov–Apr, Wednesday afternoon', 'Free entry', 4.2, 'https://commons.wikimedia.org/wiki/Special:FilePath/Anjuna,_Goa,_India,_Anjuna_Flea_Market.jpg?width=800'),
('Chorao Island Bird Sanctuary', 3, 'North Goa', 15.5167, 73.8833,
 'Mangrove sanctuary reached by ferry, home to herons, kingfishers and crocodiles.',
 'Nov–Feb, early morning', '₹50', 4.1, 'https://commons.wikimedia.org/wiki/Special:FilePath/Dr_Salim_Ali_Bird_Sanctuary.jpg?width=800'),
('Se Cathedral', 2, 'North Goa', 15.5033, 73.9122,
 'Largest church in Asia, built in Portuguese-Gothic style in Old Goa.',
 'Sep–Mar, morning', 'Free', 4.5, 'https://commons.wikimedia.org/wiki/Special:FilePath/Se_Cathedral_Old_Goa._North_Goa_District_Goa.jpg?width=800'),
('Martin''s Corner', 5, 'South Goa', 15.2831, 73.9169,
 'Famous Goan seafood restaurant in Betalbatim, known for crab xec xec and prawn curry.',
 'Nov–Mar, dinner', '₹₹ (mid-range)', 4.4, 'https://commons.wikimedia.org/wiki/Special:FilePath/Goan_Fish_Thali.jpg?width=800'),
('Fisherman''s Wharf', 5, 'South Goa', 15.1667, 73.9333,
 'Waterside restaurant in Cavelossim known for Goan-Portuguese seafood and river views.',
 'Nov–Mar, evening', '₹₹ (mid-range)', 4.3, 'https://commons.wikimedia.org/wiki/Special:FilePath/Goan_Fish_Curry.jpg?width=800');

-- ------------------------------------------------------------
-- general guidelines (place_id = NULL applies to all of Goa)
-- ------------------------------------------------------------
INSERT INTO guidelines (place_id, type, text) VALUES
(NULL, 'do',   'Carry a valid photo ID; some beach shacks and hotels ask for it at check-in.'),
(NULL, 'do',   'Wear reef-safe sunscreen and stay hydrated, especially between Nov and Mar.'),
(NULL, 'do',   'Negotiate auto/taxi fares before starting the ride, or use a ride app where available.'),
(NULL, 'dont', 'Avoid swimming past flagged safety zones; Goa''s undertows can be strong.'),
(NULL, 'dont', 'Don''t wear swimwear away from the beach — cover up in markets, churches and villages.'),
(NULL, 'dont', 'Avoid plastic bags and bottles on beaches; several panchayats have banned single-use plastic.');

-- ------------------------------------------------------------
-- place-specific guidelines — 6 per place (3 do's, 3 don'ts)
-- ------------------------------------------------------------
INSERT INTO guidelines (place_id, type, text) VALUES
-- 1: Baga Beach
(1, 'do',   'Try a beach shack for sunset drinks — most line the shore and welcome walk-ins.'),
(1, 'do',   'Book water sports (parasailing, jet-ski) through a licensed operator with visible ID.'),
(1, 'do',   'Visit early morning if you want the beach without the crowds and vendors.'),
(1, 'dont', 'Don''t leave valuables unattended on the sand; it gets crowded fast in peak season.'),
(1, 'dont', 'Don''t swim right after eating or drinking — the currents here need full attention.'),
(1, 'dont', 'Don''t agree to a water sports price without confirming it in writing first.'),
-- 2: Palolem Beach
(2, 'do',   'Book a beach hut early if staying overnight — this stretch fills up in December.'),
(2, 'do',   'Try a sunset kayak trip to spot dolphins offshore in calmer months.'),
(2, 'do',   'Keep to the marked swimming zone near the lifeguard station.'),
(2, 'dont', 'Don''t rent a kayak without a life vest; currents pick up past the headland.'),
(2, 'dont', 'Don''t play loud music late at night — several huts enforce a quiet curfew.'),
(2, 'dont', 'Don''t leave litter on the sand; the local council fines offenders here.'),
-- 3: Basilica of Bom Jesus
(3, 'do',   'Dress modestly (shoulders and knees covered) before entering the Basilica.'),
(3, 'do',   'Visit on a weekday morning to avoid the tour-bus crowds.'),
(3, 'do',   'Check the exposition schedule — the relics are only opened to view periodically.'),
(3, 'dont', 'Don''t use flash photography near the saint''s tomb.'),
(3, 'dont', 'Don''t speak loudly inside; it remains an active place of worship.'),
(3, 'dont', 'Don''t bring food or drink inside the church grounds.'),
-- 4: Fort Aguada
(4, 'do',   'Visit near sunset for the best light over the Arabian Sea.'),
(4, 'do',   'Wear proper footwear — the fort''s paths are uneven laterite stone.'),
(4, 'do',   'Carry water; there''s little shade once you''re up on the ramparts.'),
(4, 'dont', 'Don''t climb on the fort ramparts — the laterite stone is worn and can crumble.'),
(4, 'dont', 'Don''t visit right after heavy rain; the stone paths get slippery.'),
(4, 'dont', 'Don''t feed the stray dogs near the lighthouse — it''s discouraged by staff.'),
-- 5: Dudhsagar Falls
(5, 'do',   'Book the jeep safari in advance during peak monsoon weekends.'),
(5, 'do',   'Wear grippy footwear — the rocks near the base are constantly wet.'),
(5, 'do',   'Carry a waterproof bag for phones and cameras near the falls.'),
(5, 'dont', 'Don''t attempt the trek alone in heavy monsoon; the trail floods quickly.'),
(5, 'dont', 'Don''t swim directly under the falls; the force and depth vary suddenly.'),
(5, 'dont', 'Don''t leave the marked jeep track without a guide — it borders a wildlife sanctuary.'),
-- 6: Anjuna Flea Market
(6, 'do',   'Bring cash — most stalls don''t accept cards, and bargaining is expected.'),
(6, 'do',   'Go in the late afternoon when the market is livelier but not yet packed.'),
(6, 'do',   'Check goods carefully before buying; most stalls don''t offer returns.'),
(6, 'dont', 'Don''t photograph stallholders or their goods without asking first.'),
(6, 'dont', 'Don''t flash large amounts of cash while browsing crowded aisles.'),
(6, 'dont', 'Don''t accept the very first price quoted — it''s set expecting negotiation.'),
-- 7: Chorao Island Bird Sanctuary
(7, 'do',   'Book the ferry crossing a day ahead in peak season; slots are limited.'),
(7, 'do',   'Bring binoculars — many birds stay well back from the boardwalk.'),
(7, 'do',   'Go early morning or late afternoon for the most bird activity.'),
(7, 'dont', 'Don''t use flash or loud calls near nesting birds — it scares them off.'),
(7, 'dont', 'Don''t stray off the boardwalk; the mangrove mud can be deceptively deep.'),
(7, 'dont', 'Don''t bring plastic bags onto the reserve; they''re not permitted past entry.'),
-- 8: Se Cathedral
(8, 'do',   'Check for special mass timings before visiting — access is limited during services.'),
(8, 'do',   'Look out for the Golden Bell, one of the largest in Asia.'),
(8, 'do',   'Combine the visit with the nearby Basilica — they''re a short walk apart.'),
(8, 'dont', 'Don''t enter the bell tower area; it''s closed to visitors for preservation.'),
(8, 'dont', 'Don''t wear beachwear or shorts inside — modest dress is expected.'),
(8, 'dont', 'Don''t touch or lean on the old frescoes near the altar.'),
-- 9: Martin's Corner
(9, 'do',   'Book ahead on weekends — it''s one of the busiest tables in South Goa.'),
(9, 'do',   'Ask for the daily catch; the seafood menu changes with what''s fresh.'),
(9, 'do',   'Try the crab xec xec if you like heat — it''s the dish they''re known for.'),
(9, 'dont', 'Don''t skip a reservation call during peak season (Dec–Jan).'),
(9, 'dont', 'Don''t expect a quick meal; service leans relaxed rather than fast.'),
(9, 'dont', 'Don''t assume all dishes are mild — many Goan curries run spicy by default.'),
-- 10: Fisherman's Wharf
(10, 'do',   'Ask for a table by the water for the best view, especially at sunset.'),
(10, 'do',   'Try the Goan sausage or bebinca if you want something distinctly local.'),
(10, 'do',   'Go early evening to avoid the dinner rush from nearby resorts.'),
(10, 'dont', 'Don''t skip carrying cash; card machines occasionally go down here.'),
(10, 'dont', 'Don''t leave food out — the riverside location attracts the odd curious crow.'),
(10, 'dont', 'Don''t rush the bill; larger groups should expect a slower settle-up.');
