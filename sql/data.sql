-- =====================================================================
-- Disc Golf Bag Planner & Score Tracker: sample data (Phase 3)
--
-- Run after schema.sql. Everything here is real:
--   * courses: the 99 Utah courses in the PDGA course directory, plus Saddle Ridge (UDisc)
--   * holes: par and distance for 41 courses, from PDGA tournament layouts and UDisc
--   * disc_models: published flight numbers from each manufacturer
--   * rounds and hole_scores: my own rounds, imported from my UDisc export
--
-- IDs are written explicitly (overriding system value) so every foreign key
-- below can be checked by eye; the identity counters are reset at the end.
-- Personal rows (discs, rounds, scores, notes) belong to the first account
-- created in the app, so sign up once before running this file.
-- =====================================================================

begin;

-- ---------------------------------------------------------------------
-- Shared reference data
-- ---------------------------------------------------------------------
-- 100 courses: the 99 Utah courses in the PDGA directory, plus Saddle Ridge from UDisc
insert into public.courses (course_id, course_name, city, year_established, holes_count) overriding system value values
  (1, 'Allen Howell Disc Golf Course', 'Ephraim', 2014, 18),
  (2, 'Art Dye Disc Golf Park', 'American Fork', 2006, 18),
  (3, 'Bandits Cove', 'Hyrum', 2023, 18),
  (4, 'Base Camp Adventure Disc Golf Course', 'Moab', 2004, 18),
  (5, 'Beacon Hill Park Disc Golf', 'Highland', 2013, 18),
  (6, 'Beaver Mountain', 'Garden City', 2021, 18),
  (7, 'Beaverwood Disc Golf Course', 'St. George', 2023, 18),
  (8, 'Bicentennial Park', 'Provo', 1999, 9),
  (9, 'Bingham Creek', 'South Jordan', 2023, 18),
  (10, 'Blind Gully Disc Golf at Von Baer Park', 'Providence', 2011, 9),
  (11, 'Brian Head Resort Disc Golf Course', 'Brian Head', 2004, 18),
  (12, 'Brighton Resort - Crest 9', 'Brighton', 2022, 9),
  (13, 'Brighton Ski Resort - Majestic 18', 'Brighton', 2021, 18),
  (14, 'Cache County Fairgrounds', 'Logan', 2014, 18),
  (15, 'Cherry Peak Disc Golf Course', 'Richmond', 2017, 18),
  (16, 'Clinton Disc Golf Course', 'Clinton', 2019, 9),
  (17, 'Creekside Park', 'Salt Lake City', 1982, 18),
  (18, 'Davis Technical College Disc Golf', 'Kaysville', 2016, 15),
  (19, 'Disc on 6th', 'Midvale', 2025, 9),
  (20, 'Dow James Disc Golf Course', 'Tooele', 2025, 18),
  (21, 'Dragonfly', 'Lehi', 2021, 18),
  (22, 'Dry Creek Trail Park', 'Lehi', 2006, 12),
  (23, 'Eagle Point Disc Golf Course', 'Beaver', 2016, 9),
  (24, 'Eagle Rock Disc Golf Course', 'Mapleton City', 2014, 9),
  (25, 'Elk Ridge Meadows', 'Elk Ridge', 2015, 9),
  (26, 'Fairmont Park Disc Golf Course', 'Salt Lake City', 2006, 18),
  (27, 'Falcons Nest', 'Hill Air Force Base', 2005, 9),
  (28, 'Freedom Hills Park', 'Centerville', 2015, 9),
  (29, 'Goblin Valley State Park', 'Green River', 2016, 18),
  (30, 'Grandpa''s Pond Disc Golf Course', 'Hurricane', 2019, 18),
  (31, 'Green River State Park Disc Golf Course', 'Green River', 2015, 18),
  (32, 'Gunnison Park', 'Gunnison', 2016, 9),
  (33, 'Harrisville Disc Golf Course', 'Harrisville', 2014, 9),
  (34, 'Ideal Beach Resort', 'Garden City', 2017, 9),
  (35, 'Ironside Disc Golf Course', 'Cedar City', 2016, 18),
  (36, 'John Adams', 'Brigham City', 2005, 9),
  (37, 'Jolley''s Ranch Campground', 'Springville', 2012, 18),
  (38, 'Kanab Disc Golf', 'Kanab', 2018, 18),
  (39, 'Mathis Park', 'St. George', 2014, 9),
  (40, 'Mehraban (Baby Bottoms)', 'Draper', 2025, 9),
  (41, 'Mills Park', 'Woods Cross', 2015, 12),
  (42, 'Moose Hollow Disc Golf at Wolf Creek', 'Eden', 2015, 9),
  (43, 'Mulligans Creekside Golf Center', 'Ogden', 2014, 18),
  (44, 'Nephi Disc Golf Course', 'Nephi', 2016, 9),
  (45, 'Nordic Valley Ski Resort', 'Eden', 2016, 18),
  (46, 'North Fork Environmental Center', 'Eden', 2015, 9),
  (47, 'Ogden Weber Applied Tech College', 'Ogden', 2010, 5),
  (48, 'Old City Park Disc Golf Course', 'Moab', 2008, 18),
  (49, 'Parowan Canyon', 'Parowan', 2017, 27),
  (50, 'Payson Canyon Disc Golf Course', 'Payson', 2012, 18),
  (51, 'Pelican Beach Disc Golf Course at Willard Bay State Park', 'Willard', 2016, 9),
  (52, 'Pine View Park', 'Washington', 2014, 18),
  (53, 'Quail Creek State Park', 'Hurricane', 2025, 9),
  (54, 'Richfield Visitors Center', 'Richfield', 2018, 5),
  (55, 'River Bottoms Disc Golf Course', 'Draper', 2024, 18),
  (56, 'Riverpark Disc Golf Course', 'Riverdale', 2003, 27),
  (57, 'Riverview Park', 'Provo', 2006, 9),
  (58, 'Rock Canyon', 'Provo', 2002, 10),
  (59, 'Roosevelt City Golf Course', 'Roosevelt', 2024, 18),
  (60, 'Roots Disc Golf Course', 'Salt Lake City', 2014, 18),
  (61, 'Salt Hollow Park', 'Hyrum', 2014, 9),
  (62, 'Sand Hollow State Park', 'Hurricane', 2023, 9),
  (63, 'Saratoga Hills', 'Saratoga Springs', 2002, 9),
  (64, 'Scera Park Disc Golf Course', 'Orem', 2014, 9),
  (65, 'Schneiter''s Bluff - Back', 'West Point', 2020, 18),
  (66, 'Schneiter''s Bluff - Front', 'West Point', 2019, 18),
  (67, 'Sky View High School', 'Smithfield', 2015, 7),
  (68, 'Slate Canyon Disc Golf Course', 'Provo', 2015, 18),
  (69, 'Solitude Mountain Resort', 'Solitude', 2001, 18),
  (70, 'South Field Disc Golf Course', 'Heber City', 2017, 8),
  (71, 'Spring Acres Arts Park', 'Springville', 2010, 9),
  (72, 'Springdale Disc Golf Course', 'Springdale', 2016, 6),
  (73, 'Stansbury Park', 'Stansbury Park', 2014, 18),
  (74, 'Sugar Park', 'Amalga', 2015, 6),
  (75, 'Sunrise Meadows Park', 'Nibley', 2014, 9),
  (76, 'Teddy''s Playground', 'Roosevelt', 2025, 18),
  (77, 'Tetons 9-hole', 'West Jordan', 2025, 9),
  (78, 'The Arena', 'West Jordan', 2025, 18),
  (79, 'The Birdie', 'Woodland Hills', 2015, 9),
  (80, 'The Canyons Resort', 'Park City', 2006, 18),
  (81, 'The Fort Buenaventura', 'Ogden', 2018, 18),
  (82, 'The Fort Miles Goodyear', 'Ogden', 2017, 18),
  (83, 'The Observatory Park Disc Golf Course', 'Ogden', 2020, 19),
  (84, 'The Portal at Rose Park Golf Course', 'Salt Lake City', 2018, 18),
  (85, 'The Wasatch Wunder', 'Midway', 2022, 18),
  (86, 'Three Peaks Disc Golf Course', 'Cedar City', 2015, 18),
  (87, 'Thunderbird Gardens Disc Golf Course', 'Cedar City', 2018, 18),
  (88, 'Torrey Pines DGC', 'Torrey', 2022, 18),
  (89, 'Trailside Park', 'Park City', 2015, 9),
  (90, 'Uintah Basin Yacht Club', 'Roosevelt', 2000, 20),
  (91, 'Urban Forest at Spanish Fork', 'Spanish Fork', 2010, 18),
  (92, 'USU Aggies Bull Run', 'Blanding', 2023, 9),
  (93, 'USU Eastern Disc Golf Course', 'Price', 2013, 18),
  (94, 'Utah Lake State Park Disc Golf Course', 'Provo', 2017, 9),
  (95, 'Utah State Hospital Disc Golf Course', 'Provo', 2010, 18),
  (96, 'Utah Valley University', 'Orem', 2008, 9),
  (97, 'Valais Park', 'Midway', 2017, 9),
  (98, 'Valley Regional Park Disc Golf Course', 'Salt Lake City', 2002, 18),
  (99, 'Weber State Disc Golf Course', 'Ogden', 2017, 9),
  (100, 'Saddle Ridge', 'Lehi', 2010, 9);

-- 154 holes on the 10 courses I play (PDGA tournament layouts and my UDisc screenshots)
-- Art Dye Disc Golf Park
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (1, 2, 1, 3, 275), (2, 2, 2, 3, 404), (3, 2, 3, 3, 324),
  (4, 2, 4, 3, 263), (5, 2, 5, 3, 382), (6, 2, 6, 3, 440),
  (7, 2, 7, 3, 385), (8, 2, 8, 3, 330), (9, 2, 9, 3, 280),
  (10, 2, 10, 3, 350), (11, 2, 11, 3, 302), (12, 2, 12, 3, 192),
  (13, 2, 13, 3, 290), (14, 2, 14, 3, 353), (15, 2, 15, 3, 208),
  (16, 2, 16, 3, 285), (17, 2, 17, 3, 250), (18, 2, 18, 3, 345);
-- Jolley's Ranch Campground
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (19, 37, 1, 3, 300), (20, 37, 2, 3, 200), (21, 37, 3, 4, 480),
  (22, 37, 4, 4, 565), (23, 37, 5, 3, 395), (24, 37, 6, 3, 350),
  (25, 37, 7, 3, 225), (26, 37, 8, 3, 220), (27, 37, 9, 3, 280),
  (28, 37, 10, 3, 175), (29, 37, 11, 3, 315), (30, 37, 12, 3, 195),
  (31, 37, 13, 3, 300), (32, 37, 14, 3, 280), (33, 37, 15, 3, 215),
  (34, 37, 16, 4, 465), (35, 37, 17, 3, 260), (36, 37, 18, 3, 200);
-- Slate Canyon Disc Golf Course
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (37, 68, 1, 3, 289), (38, 68, 2, 3, 260), (39, 68, 3, 3, 237),
  (40, 68, 4, 3, 254), (41, 68, 5, 3, 259), (42, 68, 6, 3, 365),
  (43, 68, 7, 3, 239), (44, 68, 8, 3, 222), (45, 68, 9, 3, 221),
  (46, 68, 10, 3, 371), (47, 68, 11, 3, 350), (48, 68, 12, 3, 213),
  (49, 68, 13, 3, 320), (50, 68, 14, 3, 435), (51, 68, 15, 3, 161),
  (52, 68, 16, 3, 331), (53, 68, 17, 3, 312), (54, 68, 18, 3, 363);
-- Utah State Hospital Disc Golf Course
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (55, 95, 1, 3, 353), (56, 95, 2, 3, 281), (57, 95, 3, 3, 326),
  (58, 95, 4, 3, 365), (59, 95, 5, 3, 303), (60, 95, 6, 3, 269),
  (61, 95, 7, 3, 292), (62, 95, 8, 3, 253), (63, 95, 9, 3, 279),
  (64, 95, 10, 4, 442), (65, 95, 11, 3, 228), (66, 95, 12, 3, 293),
  (67, 95, 13, 3, 315), (68, 95, 14, 4, 311), (69, 95, 15, 3, 171),
  (70, 95, 16, 3, 317), (71, 95, 17, 3, 344), (72, 95, 18, 4, 502);
-- Scera Park Disc Golf Course
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (73, 64, 1, 3, 238), (74, 64, 2, 3, 249), (75, 64, 3, 3, 260),
  (76, 64, 4, 3, 169), (77, 64, 5, 3, 258), (78, 64, 6, 3, 341),
  (79, 64, 7, 3, 198), (80, 64, 8, 3, 239), (81, 64, 9, 3, 231);
-- Brighton Ski Resort - Majestic 18
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (82, 13, 1, 4, 469), (83, 13, 2, 3, 344), (84, 13, 3, 3, 268),
  (85, 13, 4, 3, 268), (86, 13, 5, 4, 506), (87, 13, 6, 3, 281),
  (88, 13, 7, 4, 416), (89, 13, 8, 3, 217), (90, 13, 9, 3, 256),
  (91, 13, 10, 4, 470), (92, 13, 11, 3, 341), (93, 13, 12, 3, 287),
  (94, 13, 13, 3, 385), (95, 13, 14, 4, 544), (96, 13, 15, 3, 291),
  (97, 13, 16, 3, 303), (98, 13, 17, 4, 466), (99, 13, 18, 3, 457);
-- The Fort Buenaventura
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (100, 81, 1, 3, 335), (101, 81, 2, 3, 186), (102, 81, 3, 3, 257),
  (103, 81, 4, 3, 250), (104, 81, 5, 5, 561), (105, 81, 6, 3, 232),
  (106, 81, 7, 3, 375), (107, 81, 8, 3, 196), (108, 81, 9, 5, 866),
  (109, 81, 10, 4, 423), (110, 81, 11, 5, 459), (111, 81, 12, 4, 480),
  (112, 81, 13, 3, 223), (113, 81, 14, 5, 700), (114, 81, 15, 3, 254),
  (115, 81, 16, 3, 307), (116, 81, 17, 3, 191), (117, 81, 18, 5, 659);
-- Payson Canyon Disc Golf Course
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (118, 50, 1, 3, 352), (119, 50, 2, 3, 182), (120, 50, 3, 3, 168),
  (121, 50, 4, 3, 302), (122, 50, 5, 3, 210), (123, 50, 6, 3, 213),
  (124, 50, 7, 3, 234), (125, 50, 8, 3, 186), (126, 50, 9, 3, 218),
  (127, 50, 10, 3, 199), (128, 50, 11, 3, 192), (129, 50, 12, 3, 186),
  (130, 50, 13, 3, 181), (131, 50, 14, 3, 290), (132, 50, 15, 3, 201),
  (133, 50, 16, 3, 146), (134, 50, 17, 3, 241), (135, 50, 18, 3, 165);
-- Rock Canyon
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (136, 58, 1, 3, 148), (137, 58, 2, 3, 170), (138, 58, 3, 3, 254),
  (139, 58, 4, 4, 397), (140, 58, 5, 3, 266), (141, 58, 6, 3, 312),
  (142, 58, 7, 4, 392), (143, 58, 8, 4, 339), (144, 58, 9, 3, 252),
  (145, 58, 10, 3, 221);
-- Bicentennial Park
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (146, 8, 1, 3, 271), (147, 8, 2, 3, 259), (148, 8, 3, 4, 453),
  (149, 8, 4, 3, 385), (150, 8, 5, 3, 327), (151, 8, 9, 4, 502),
  (152, 8, 6, 3, 271), (153, 8, 7, 3, 259), (154, 8, 8, 4, 453);

-- 489 more holes on 28 courses, from PDGA tournament layouts
-- Bandits Cove (PDGA layout: B Pool Fridays, 2026-11-13)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (155, 3, 1, 4, 352), (156, 3, 2, 3, 343), (157, 3, 3, 3, 300),
  (158, 3, 4, 3, 215), (159, 3, 5, 3, 223), (160, 3, 6, 4, 337),
  (161, 3, 7, 3, 225), (162, 3, 8, 4, 427), (163, 3, 9, 4, 364),
  (164, 3, 10, 3, 202), (165, 3, 11, 3, 224), (166, 3, 12, 4, 369),
  (167, 3, 13, 3, 281), (168, 3, 14, 4, 347), (169, 3, 15, 3, 272),
  (170, 3, 16, 3, 273), (171, 3, 17, 4, 439), (172, 3, 18, 3, 278);
-- Beacon Hill Park Disc Golf (PDGA layout: 2025 CMAS FLX, 2025-12-20)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (173, 5, 1, 3, 293), (174, 5, 2, 3, 345), (175, 5, 3, 3, 310),
  (176, 5, 4, 3, 424), (177, 5, 5, 4, 500), (178, 5, 6, 3, 236),
  (179, 5, 7, 3, 216), (180, 5, 8, 3, 360), (181, 5, 9, 3, 300),
  (182, 5, 10, 3, 227), (183, 5, 11, 3, 285), (184, 5, 12, 3, 325),
  (185, 5, 13, 3, 178), (186, 5, 14, 3, 191), (187, 5, 15, 3, 249),
  (188, 5, 16, 3, 183), (189, 5, 17, 3, 256), (190, 5, 18, 3, 200);
-- Beaver Mountain (PDGA layout: Beaver Mountain Open VI Layout 1, 2026-09-05)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (191, 6, 1, 3, 298), (192, 6, 2, 4, 397), (193, 6, 3, 3, 326),
  (194, 6, 4, 3, 236), (195, 6, 5, 3, 260), (196, 6, 6, 3, 156),
  (197, 6, 7, 3, 323), (198, 6, 8, 3, 326), (199, 6, 9, 3, 428),
  (200, 6, 10, 3, 420), (201, 6, 11, 3, 231), (202, 6, 12, 3, 172),
  (203, 6, 13, 3, 249), (204, 6, 14, 3, 247), (205, 6, 15, 3, 299),
  (206, 6, 16, 4, 472), (207, 6, 17, 4, 532), (208, 6, 18, 4, 485);
-- Beaverwood Disc Golf Course (PDGA layout: Beaverwood Main Layout, 2025-02-15)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (209, 7, 1, 3, 239), (210, 7, 2, 3, 172), (211, 7, 3, 3, 185),
  (212, 7, 4, 3, 407), (213, 7, 5, 3, 390), (214, 7, 6, 3, 276),
  (215, 7, 7, 4, 582), (216, 7, 8, 3, 319), (217, 7, 9, 3, 226),
  (218, 7, 10, 3, 471), (219, 7, 11, 3, 284), (220, 7, 12, 4, 455),
  (221, 7, 13, 3, 251), (222, 7, 14, 4, 494), (223, 7, 15, 3, 369),
  (224, 7, 16, 3, 461), (225, 7, 17, 3, 277), (226, 7, 18, 3, 242);
-- Bingham Creek (PDGA layout: A-Pool, 2025-04-22)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (227, 9, 1, 3, 400), (228, 9, 2, 3, 350), (229, 9, 3, 4, 510),
  (230, 9, 4, 3, 280), (231, 9, 5, 3, 220), (232, 9, 6, 3, 235),
  (233, 9, 7, 3, 435), (234, 9, 8, 3, 320), (235, 9, 9, 3, 280),
  (236, 9, 10, 3, 215), (237, 9, 11, 3, 390), (238, 9, 12, 4, 540),
  (239, 9, 13, 3, 390), (240, 9, 14, 4, 580), (241, 9, 15, 3, 200),
  (242, 9, 16, 4, 535), (243, 9, 17, 3, 255), (244, 9, 18, 3, 325);
-- Cache County Fairgrounds (PDGA layout: Cache Valley Classic 2021, 2022-05-07)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (245, 14, 1, 3, 328), (246, 14, 2, 3, 240), (247, 14, 3, 3, 183),
  (248, 14, 4, 4, 698), (249, 14, 5, 3, 473), (250, 14, 6, 3, 333),
  (251, 14, 7, 5, 1078), (252, 14, 8, 3, 379), (253, 14, 9, 3, 324),
  (254, 14, 10, 3, 278), (255, 14, 11, 3, 388), (256, 14, 12, 3, 283),
  (257, 14, 13, 4, 620), (258, 14, 14, 3, 427), (259, 14, 15, 3, 395),
  (260, 14, 16, 3, 454), (261, 14, 17, 3, 302), (262, 14, 18, 4, 462);
-- Creekside Park (PDGA layout: The Sand Slot @Creekside, 2026-04-11)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (263, 17, 1, 3, 474), (264, 17, 2, 3, 252), (265, 17, 3, 3, 324),
  (266, 17, 4, 3, 249), (267, 17, 5, 3, 311), (268, 17, 6, 3, 260),
  (269, 17, 7, 3, 320), (270, 17, 8, 3, 310), (271, 17, 9, 3, 276),
  (272, 17, 10, 3, 383), (273, 17, 11, 3, 386), (274, 17, 12, 3, 341),
  (275, 17, 13, 3, 368), (276, 17, 14, 3, 270), (277, 17, 15, 3, 225),
  (278, 17, 16, 3, 277), (279, 17, 17, 3, 415), (280, 17, 18, 3, 353);
-- Dow James Disc Golf Course (PDGA layout: Normal Course, 2025-04-23)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (281, 20, 1, 3, 155), (282, 20, 2, 3, 375), (283, 20, 3, 3, 300),
  (284, 20, 4, 3, 330), (285, 20, 5, 3, 350), (286, 20, 6, 3, 150),
  (287, 20, 7, 3, 240), (288, 20, 8, 3, 210), (289, 20, 9, 3, 330),
  (290, 20, 10, 3, 260), (291, 20, 11, 3, 265), (292, 20, 12, 3, 320),
  (293, 20, 13, 3, 370), (294, 20, 14, 3, 180), (295, 20, 15, 4, 440),
  (296, 20, 16, 3, 325), (297, 20, 17, 3, 222), (298, 20, 18, 3, 210);
-- Dragonfly (UDisc layout)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (299, 21, 1, 3, 380), (300, 21, 2, 4, 521), (301, 21, 3, 3, 321),
  (302, 21, 4, 3, 363), (303, 21, 5, 3, 260), (304, 21, 6, 4, 436),
  (305, 21, 7, 3, 234), (306, 21, 8, 3, 307), (307, 21, 9, 3, 267),
  (308, 21, 10, 3, 223), (309, 21, 11, 3, 263), (310, 21, 12, 3, 298),
  (311, 21, 13, 3, 195), (312, 21, 14, 3, 362), (313, 21, 15, 3, 353),
  (314, 21, 16, 3, 219), (315, 21, 17, 3, 251), (316, 21, 18, 4, 511);
-- Dry Creek Trail Park (PDGA layout: Blue Teepads, 2025-06-29)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (317, 22, 1, 3, 224), (318, 22, 2, 4, 445), (319, 22, 3, 3, 209),
  (320, 22, 4, 4, 421), (321, 22, 5, 3, 286), (322, 22, 6, 3, 211),
  (323, 22, 7, 3, 214), (324, 22, 8, 3, 260), (325, 22, 9, 3, 286),
  (326, 22, 10, 2, 139), (327, 22, 11, 3, 180), (328, 22, 12, 3, 203);
-- Grandpa's Pond Disc Golf Course (PDGA layout: Recreational Layout (FA2 MA3 FA3 MJ18 FJ18) , 2023-10-07)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (329, 30, 1, 3, 291), (330, 30, 2, 3, 287), (331, 30, 3, 3, 442),
  (332, 30, 4, 3, 256), (333, 30, 5, 4, 527), (334, 30, 6, 3, 431),
  (335, 30, 7, 3, 349), (336, 30, 8, 3, 228), (337, 30, 9, 3, 227),
  (338, 30, 10, 3, 313), (339, 30, 11, 3, 192), (340, 30, 12, 3, 241),
  (341, 30, 13, 3, 453), (342, 30, 14, 4, 557), (343, 30, 15, 3, 174),
  (344, 30, 16, 3, 305), (345, 30, 17, 3, 395), (346, 30, 18, 3, 295);
-- Ironside Disc Golf Course (PDGA layout: Ironpeaks Layout, 2020-11-04)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (347, 35, 1, 3, 312), (348, 35, 2, 4, 503), (349, 35, 3, 3, 299),
  (350, 35, 4, 3, 236), (351, 35, 5, 3, 277), (352, 35, 6, 4, 490),
  (353, 35, 7, 3, 266), (354, 35, 8, 3, 335), (355, 35, 9, 4, 531),
  (356, 35, 10, 3, 372), (357, 35, 11, 4, 651), (358, 35, 12, 3, 222),
  (359, 35, 13, 3, 308), (360, 35, 14, 4, 669), (361, 35, 15, 3, 276),
  (362, 35, 16, 3, 288), (363, 35, 17, 3, 377), (364, 35, 18, 3, 299);
-- Mulligans Creekside Golf Center (PDGA layout: Mulligans MPO, 2021-06-26)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (365, 43, 1, 4, 711), (366, 43, 2, 3, 369), (367, 43, 3, 3, 402),
  (368, 43, 4, 3, 453), (369, 43, 5, 4, 696), (370, 43, 6, 3, 261),
  (371, 43, 7, 3, 546), (372, 43, 8, 3, 375), (373, 43, 9, 4, 797),
  (374, 43, 10, 3, 285), (375, 43, 11, 3, 363), (376, 43, 12, 3, 336),
  (377, 43, 13, 3, 530), (378, 43, 14, 3, 258), (379, 43, 15, 4, 651),
  (380, 43, 16, 3, 376), (381, 43, 17, 3, 373), (382, 43, 18, 3, 207);
-- Parowan Canyon (PDGA layout: North & South Course, 2024-07-24)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (383, 49, 1, 3, 226), (384, 49, 2, 3, 205), (385, 49, 3, 3, 283),
  (386, 49, 4, 3, 137), (387, 49, 5, 3, 242), (388, 49, 6, 3, 177),
  (389, 49, 7, 3, 216), (390, 49, 8, 3, 122), (391, 49, 9, 3, 161),
  (392, 49, 10, 3, 204), (393, 49, 11, 3, 250), (394, 49, 12, 4, 543),
  (395, 49, 13, 3, 254), (396, 49, 14, 3, 179), (397, 49, 15, 3, 358),
  (398, 49, 16, 3, 270), (399, 49, 17, 3, 223), (400, 49, 18, 3, 388),
  (401, 49, 19, 3, 200), (402, 49, 20, 4, 570), (403, 49, 21, 3, 245),
  (404, 49, 22, 3, 340), (405, 49, 23, 3, 303), (406, 49, 24, 3, 187),
  (407, 49, 25, 3, 233), (408, 49, 26, 3, 272), (409, 49, 27, 3, 378);
-- Pine View Park (PDGA layout: Main, 2023-05-16)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (410, 52, 1, 3, 230), (411, 52, 2, 3, 407), (412, 52, 3, 3, 285),
  (413, 52, 4, 3, 290), (414, 52, 5, 3, 262), (415, 52, 6, 3, 341),
  (416, 52, 7, 3, 264), (417, 52, 8, 3, 285), (418, 52, 9, 3, 365),
  (419, 52, 10, 3, 316), (420, 52, 11, 3, 217), (421, 52, 12, 3, 208),
  (422, 52, 13, 3, 228), (423, 52, 14, 3, 404), (424, 52, 15, 3, 274),
  (425, 52, 16, 3, 404), (426, 52, 17, 3, 419), (427, 52, 18, 3, 270);
-- Quail Creek State Park (PDGA layout: Quail Creek Long 7, 2026-08-04)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (428, 53, 1, 3, 241), (429, 53, 2, 3, 234), (430, 53, 3, 3, 288),
  (431, 53, 4, 3, 216), (432, 53, 5, 3, 325), (433, 53, 6, 3, 227),
  (434, 53, 7, 4, 597), (435, 53, 8, 3, 241), (436, 53, 9, 3, 319);
-- River Bottoms Disc Golf Course (PDGA layout: Salt Lake Open - C-Pool, 2026-05-03)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (437, 55, 1, 3, 306), (438, 55, 2, 5, 543), (439, 55, 3, 3, 282),
  (440, 55, 4, 4, 360), (441, 55, 5, 3, 280), (442, 55, 6, 4, 391),
  (443, 55, 7, 4, 400), (444, 55, 8, 3, 340), (445, 55, 9, 3, 203),
  (446, 55, 10, 3, 294), (447, 55, 11, 3, 220), (448, 55, 12, 3, 293),
  (449, 55, 13, 3, 340), (450, 55, 14, 3, 244), (451, 55, 15, 3, 173),
  (452, 55, 16, 4, 352), (453, 55, 17, 3, 294), (454, 55, 18, 3, 259);
-- Roots Disc Golf Course (PDGA layout: Roots League Layout Rd1, 2026-09-03)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (455, 60, 1, 3, 345), (456, 60, 2, 3, 247), (457, 60, 3, 3, 235),
  (458, 60, 4, 3, 220), (459, 60, 5, 3, 345), (460, 60, 6, 3, 325),
  (461, 60, 7, 3, 269), (462, 60, 8, 3, 256), (463, 60, 9, 3, 401),
  (464, 60, 10, 3, 226), (465, 60, 11, 3, 496), (466, 60, 12, 3, 332),
  (467, 60, 13, 3, 288), (468, 60, 14, 3, 262), (469, 60, 15, 3, 194),
  (470, 60, 16, 3, 270), (471, 60, 17, 3, 264), (472, 60, 18, 3, 435);
-- Schneiter's Bluff - Back (PDGA layout: Yikun Discs Back Course, 2021-07-17)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (473, 65, 1, 4, 620), (474, 65, 2, 3, 377), (475, 65, 3, 3, 364),
  (476, 65, 4, 3, 397), (477, 65, 5, 3, 354), (478, 65, 6, 3, 318),
  (479, 65, 7, 3, 341), (480, 65, 8, 5, 971), (481, 65, 9, 3, 492),
  (482, 65, 10, 3, 325), (483, 65, 11, 3, 279), (484, 65, 12, 3, 351),
  (485, 65, 13, 4, 705), (486, 65, 14, 4, 554), (487, 65, 15, 3, 387),
  (488, 65, 16, 3, 325), (489, 65, 17, 3, 367), (490, 65, 18, 4, 804);
-- Schneiter's Bluff - Front (PDGA layout: Front Course, 2023-06-05)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (491, 66, 1, 3, 398), (492, 66, 2, 4, 704), (493, 66, 3, 4, 712),
  (494, 66, 4, 3, 384), (495, 66, 5, 3, 354), (496, 66, 6, 3, 318),
  (497, 66, 7, 3, 365), (498, 66, 8, 3, 280), (499, 66, 9, 3, 334),
  (500, 66, 10, 4, 706), (501, 66, 11, 4, 738), (502, 66, 12, 3, 260),
  (503, 66, 13, 3, 369), (504, 66, 14, 3, 321), (505, 66, 15, 3, 316),
  (506, 66, 16, 4, 630), (507, 66, 17, 3, 252), (508, 66, 18, 3, 334);
-- The Arena (PDGA layout: Ace/Off @ The Arena, 2026-03-25)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (509, 78, 1, 3, 430), (510, 78, 2, 4, 758), (511, 78, 3, 3, 324),
  (512, 78, 4, 3, 226), (513, 78, 5, 3, 326), (514, 78, 6, 5, 655),
  (515, 78, 7, 3, 327), (516, 78, 8, 4, 555), (517, 78, 9, 3, 306),
  (518, 78, 10, 3, 384), (519, 78, 11, 3, 240), (520, 78, 12, 4, 652),
  (521, 78, 13, 3, 300), (522, 78, 14, 3, 371), (523, 78, 15, 4, 565),
  (524, 78, 16, 3, 410), (525, 78, 17, 4, 645), (526, 78, 18, 4, 606);
-- The Fort Miles Goodyear (PDGA layout: 2022 Utah State Championships - Presented by MVP Disc Sports, 2022-10-16)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (527, 82, 1, 3, 249), (528, 82, 2, 4, 634), (529, 82, 3, 3, 200),
  (530, 82, 4, 3, 381), (531, 82, 5, 3, 206), (532, 82, 6, 3, 245),
  (533, 82, 7, 3, 456), (534, 82, 8, 3, 417), (535, 82, 9, 4, 549),
  (536, 82, 10, 4, 461), (537, 82, 11, 3, 279), (538, 82, 12, 3, 289),
  (539, 82, 13, 3, 366), (540, 82, 14, 3, 357), (541, 82, 15, 3, 383),
  (542, 82, 16, 3, 288), (543, 82, 17, 3, 173), (544, 82, 18, 3, 247);
-- The Wasatch Wunder (PDGA layout: Blue Layout (B Pool), 2024-09-27)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (545, 85, 1, 3, 226), (546, 85, 2, 3, 188), (547, 85, 3, 3, 193),
  (548, 85, 4, 5, 545), (549, 85, 5, 3, 290), (550, 85, 6, 3, 333),
  (551, 85, 7, 3, 237), (552, 85, 8, 3, 420), (553, 85, 9, 4, 518),
  (554, 85, 10, 3, 140), (555, 85, 11, 3, 265), (556, 85, 12, 3, 243),
  (557, 85, 13, 4, 352), (558, 85, 14, 3, 168), (559, 85, 15, 3, 236),
  (560, 85, 16, 3, 258), (561, 85, 17, 4, 280), (562, 85, 18, 3, 279);
-- Three Peaks Disc Golf Course (PDGA layout: Three Peaks Intermediate Layout, 2020-07-25)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (563, 86, 1, 3, 356), (564, 86, 2, 4, 558), (565, 86, 3, 3, 217),
  (566, 86, 4, 3, 296), (567, 86, 5, 4, 533), (568, 86, 6, 3, 291),
  (569, 86, 7, 3, 337), (570, 86, 8, 3, 408), (571, 86, 9, 3, 299),
  (572, 86, 10, 4, 520), (573, 86, 11, 3, 323), (574, 86, 12, 3, 333),
  (575, 86, 13, 3, 354), (576, 86, 14, 4, 615), (577, 86, 15, 5, 617),
  (578, 86, 16, 3, 295), (579, 86, 17, 3, 311), (580, 86, 18, 3, 437);
-- Thunderbird Gardens Disc Golf Course (PDGA layout: Iron Legion, 2023-11-01)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (581, 87, 1, 3, 310), (582, 87, 2, 3, 228), (583, 87, 3, 3, 239),
  (584, 87, 4, 3, 237), (585, 87, 5, 3, 190), (586, 87, 6, 3, 221),
  (587, 87, 7, 3, 170), (588, 87, 8, 3, 199), (589, 87, 9, 3, 317),
  (590, 87, 10, 3, 200), (591, 87, 11, 3, 221), (592, 87, 12, 3, 203),
  (593, 87, 13, 3, 201), (594, 87, 14, 3, 236), (595, 87, 15, 4, 415),
  (596, 87, 16, 3, 289), (597, 87, 17, 3, 301), (598, 87, 18, 4, 548);
-- Trailside Park (PDGA layout: Default Layout, 2019-06-08)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (599, 89, 1, 3, 258), (600, 89, 2, 3, 276), (601, 89, 3, 3, 288),
  (602, 89, 4, 3, 490), (603, 89, 5, 3, 290), (604, 89, 6, 3, 181),
  (605, 89, 7, 3, 237), (606, 89, 8, 4, 565), (607, 89, 9, 3, 328);
-- Urban Forest at Spanish Fork (PDGA layout: Islands, 2025-04-22)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (608, 91, 1, 3, 341), (609, 91, 2, 3, 291), (610, 91, 3, 3, 303),
  (611, 91, 4, 3, 269), (612, 91, 5, 4, 486), (613, 91, 6, 3, 441),
  (614, 91, 7, 3, 310), (615, 91, 8, 3, 262), (616, 91, 9, 3, 237),
  (617, 91, 10, 3, 301), (618, 91, 11, 3, 169), (619, 91, 12, 3, 288),
  (620, 91, 13, 3, 330), (621, 91, 14, 3, 340), (622, 91, 15, 3, 244),
  (623, 91, 16, 3, 344), (624, 91, 17, 3, 285), (625, 91, 18, 3, 238);
-- Valley Regional Park Disc Golf Course (PDGA layout: Valley Regional, Regular tees, NO ISLANDS, 2025-06-26)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (626, 98, 1, 3, 333), (627, 98, 2, 3, 273), (628, 98, 3, 3, 264),
  (629, 98, 4, 3, 279), (630, 98, 5, 3, 312), (631, 98, 6, 3, 296),
  (632, 98, 7, 3, 263), (633, 98, 8, 3, 294), (634, 98, 9, 3, 273),
  (635, 98, 10, 3, 193), (636, 98, 11, 3, 208), (637, 98, 12, 3, 188),
  (638, 98, 13, 3, 274), (639, 98, 14, 3, 304), (640, 98, 15, 3, 335),
  (641, 98, 16, 3, 266), (642, 98, 17, 3, 239), (643, 98, 18, 3, 218);

-- 27 holes from my UDisc screenshots
-- Utah Valley University (UDisc)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (644, 96, 1, 3, 222), (645, 96, 2, 3, 211), (646, 96, 3, 3, 215),
  (647, 96, 4, 3, 173), (648, 96, 5, 3, 147), (649, 96, 6, 4, 480),
  (650, 96, 7, 3, 148), (651, 96, 8, 3, 269), (652, 96, 9, 3, 183);
-- Utah Lake State Park Disc Golf Course (UDisc)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (653, 94, 1, 3, 239), (654, 94, 2, 3, 160), (655, 94, 3, 3, 254),
  (656, 94, 4, 3, 148), (657, 94, 5, 3, 388), (658, 94, 6, 3, 271),
  (659, 94, 7, 3, 247), (660, 94, 8, 3, 628), (661, 94, 9, 3, 181);
-- Saddle Ridge (UDisc)
insert into public.holes (hole_id, course_id, hole_number, par, distance_feet) overriding system value values
  (662, 100, 1, 3, 233), (663, 100, 2, 3, 259), (664, 100, 3, 3, 246),
  (665, 100, 4, 3, 335), (666, 100, 5, 3, 262), (667, 100, 6, 3, 240),
  (668, 100, 7, 3, 318), (669, 100, 8, 3, 282), (670, 100, 9, 3, 312);

-- 31 disc models (speed, glide, turn, fade)
insert into public.disc_models (model_id, brand, model_name, category, speed, glide, turn, fade) overriding system value values
  (1, 'Discraft', 'Challenger', 'Putter', 2, 3, 0, 2),
  (2, 'Discraft', 'Buzzz', 'Midrange', 5, 4, -1, 1),
  (3, 'Discraft', 'Luna', 'Putter', 3, 3, 0, 3),
  (4, 'Westside', 'Destiny', 'Distance Driver', 14, 6, -2, 3),
  (5, 'Innova', 'Roc3', 'Midrange', 5, 4, 0, 3),
  (6, 'Innova', 'Valkyrie', 'Distance Driver', 9, 4, -2, 2),
  (7, 'Innova', 'Wraith', 'Distance Driver', 11, 5, -1, 3),
  (8, 'Innova', 'Destroyer', 'Distance Driver', 12, 5, -1, 3),
  (9, 'Innova', 'Thunderbird', 'Fairway Driver', 9, 5, 0, 2),
  (10, 'Innova', 'Firebird', 'Fairway Driver', 9, 3, 0, 4),
  (11, 'Innova', 'Teebird', 'Fairway Driver', 7, 5, 0, 2),
  (12, 'Innova', 'Leopard', 'Fairway Driver', 6, 5, -2, 1),
  (13, 'Innova', 'Mako3', 'Midrange', 5, 5, 0, 0),
  (14, 'Innova', 'Aviar', 'Putter', 2, 3, 0, 1),
  (15, 'Discraft', 'Nuke', 'Distance Driver', 13, 5, -1, 3),
  (16, 'Discraft', 'Zeus', 'Distance Driver', 12, 5, -1, 3),
  (17, 'Discraft', 'Undertaker', 'Distance Driver', 9, 5, -1, 2),
  (18, 'Discraft', 'Heat', 'Distance Driver', 9, 6, -3, 1),
  (19, 'Discraft', 'Zone', 'Putter', 4, 3, 0, 3),
  (20, 'Discraft', 'Fierce', 'Putter', 3, 4, -2, 0),
  (21, 'Discmania', 'PD', 'Distance Driver', 10, 4, 0, 3),
  (22, 'Discmania', 'FD', 'Fairway Driver', 7, 6, 0, 1),
  (23, 'Discmania', 'P2', 'Putter', 2, 3, 0, 1),
  (24, 'Dynamic Discs', 'Escape', 'Fairway Driver', 9, 5, -1, 2),
  (25, 'Dynamic Discs', 'Truth', 'Midrange', 5, 5, 0, 2),
  (26, 'Dynamic Discs', 'Judge', 'Putter', 2, 4, 0, 1),
  (27, 'Latitude 64', 'River', 'Fairway Driver', 7, 7, -1, 1),
  (28, 'Latitude 64', 'Pure', 'Putter', 3, 3, -1, 1),
  (29, 'Axiom', 'Hex', 'Midrange', 5, 5, -1, 1),
  (30, 'Axiom', 'Envy', 'Putter', 3, 3, 0, 2),
  (31, 'Westside', 'Harp', 'Putter', 4, 3, 0, 3);

-- ---------------------------------------------------------------------
-- Personal data, owned by the first account
-- ---------------------------------------------------------------------
do $$
begin
  if not exists (select 1 from auth.users) then
    raise exception 'No accounts yet: sign up in the app first, then run data.sql again.';
  end if;
end $$;
create temporary table owner on commit drop as
  select id from auth.users order by created_at limit 1;

-- My bag: 7 discs
insert into public.discs (disc_id, user_id, model_id) overriding system value values
  (1, (select id from owner), 4),  -- Westside Destiny
  (2, (select id from owner), 7),  -- Innova Wraith
  (3, (select id from owner), 6),  -- Innova Valkyrie
  (4, (select id from owner), 2),  -- Discraft Buzzz
  (5, (select id from owner), 5),  -- Innova Roc3
  (6, (select id from owner), 3),  -- Discraft Luna
  (7, (select id from owner), 1);  -- Discraft Challenger

-- 37 rounds: 36 from my UDisc history plus one logged in the app
insert into public.rounds (round_id, user_id, course_id, round_date, round_notes) overriding system value values
  (1, (select id from owner), 37, '2025-07-21', 'UDisc: Main - Short Tees · started 17:12'),
  (2, (select id from owner), 95, '2025-07-25', 'UDisc: Main with Alt 13-15 · started 12:16'),
  (3, (select id from owner), 2, '2025-07-27', 'UDisc: Blue Layout · started 16:27'),
  (4, (select id from owner), 2, '2025-09-13', 'UDisc: Gold Layout · started 11:51'),
  (5, (select id from owner), 95, '2025-09-25', 'UDisc: Main with Alt 13-15 · started 19:08'),
  (6, (select id from owner), 95, '2026-02-07', 'UDisc: Main with Alt 13-15 · started 15:52'),
  (7, (select id from owner), 95, '2026-02-14', 'UDisc: Main with Alt 13-15 · started 13:38'),
  (8, (select id from owner), 95, '2026-02-27', 'UDisc: Main with Alt 13-15 · started 15:45'),
  (9, (select id from owner), 95, '2026-03-27', 'UDisc: Main with Alt 13-15 · started 15:00 · partial round (10 holes)'),
  (10, (select id from owner), 95, '2026-04-04', 'UDisc: Main with Alt 13-15 · started 19:00'),
  (11, (select id from owner), 95, '2026-04-17', 'UDisc: Main with Alt 13-15 · started 16:11'),
  (12, (select id from owner), 2, '2026-04-22', 'UDisc: Gold Layout · started 09:56'),
  (13, (select id from owner), 95, '2026-07-28', 'UDisc: Main with Alt 13-15 · started 10:09'),
  (14, (select id from owner), 95, '2026-07-30', 'UDisc: Main with Alt 13-15 · started 09:04'),
  (15, (select id from owner), 95, '2026-08-03', 'UDisc: Main with Alt 13-15 · started 10:24'),
  (16, (select id from owner), 95, '2026-08-04', 'UDisc: Main with Alt 13-15 · started 08:38'),
  (17, (select id from owner), 95, '2026-08-10', 'UDisc: Main with Alt 13-15 · started 11:17'),
  (18, (select id from owner), 95, '2026-08-11', 'UDisc: Main with Alt 13-15 · started 10:05'),
  (19, (select id from owner), 68, '2026-08-12', 'UDisc: Main · started 09:02'),
  (20, (select id from owner), 95, '2026-08-14', 'UDisc: Main with Alt 13-15 · started 12:03'),
  (21, (select id from owner), 95, '2026-08-19', 'UDisc: Main with Alt 13-15 · started 10:49'),
  (22, (select id from owner), 95, '2026-08-20', 'UDisc: Main with Alt 13-15 · started 10:22'),
  (23, (select id from owner), 95, '2026-08-20', 'UDisc: Main with Alt 13-15 · started 18:48'),
  (24, (select id from owner), 95, '2026-08-21', 'UDisc: Main with Alt 13-15 · started 10:48'),
  (25, (select id from owner), 64, '2026-08-22', 'UDisc: Scera Park Main · started 11:25'),
  (26, (select id from owner), 64, '2026-08-22', 'UDisc: Scera Park Main · started 12:01'),
  (27, (select id from owner), 95, '2026-08-24', 'UDisc: Main with Alt 13-15 · started 10:53'),
  (28, (select id from owner), 95, '2026-08-26', 'UDisc: Main with Alt 13-15 · started 11:08'),
  (29, (select id from owner), 95, '2026-08-27', 'UDisc: Main with Alt 13-15 · started 11:04'),
  (30, (select id from owner), 95, '2026-08-31', 'UDisc: Main with Alt 13-15 · started 10:32'),
  (31, (select id from owner), 95, '2026-09-01', 'UDisc: Main with Alt 13-15 · started 09:35'),
  (32, (select id from owner), 95, '2026-09-01', 'UDisc: Main with Alt 13-15 · started 13:08'),
  (33, (select id from owner), 95, '2026-09-04', 'UDisc: Main with Alt 13-15 · started 09:21'),
  (34, (select id from owner), 95, '2026-09-08', 'UDisc: Main with Alt 13-15 · started 12:50'),
  (35, (select id from owner), 95, '2026-09-17', 'UDisc: Main with Alt 13-15 · started 11:30'),
  (36, (select id from owner), 95, '2026-09-19', 'UDisc: Main with Alt 13-15 · started 13:00 · partial round (10 holes)'),
  (37, (select id from owner), 58, '2026-11-18', null);

-- 624 hole scores (round_id, hole_id, course_id, strokes)
-- round 1: Jolley's Ranch Campground, 2025-07-21
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (1, 1, 19, 37, 3), (2, 1, 20, 37, 3), (3, 1, 21, 37, 3), (4, 1, 22, 37, 3), (5, 1, 23, 37, 4), (6, 1, 24, 37, 4),
  (7, 1, 25, 37, 3), (8, 1, 26, 37, 4), (9, 1, 27, 37, 3), (10, 1, 28, 37, 5), (11, 1, 29, 37, 4), (12, 1, 30, 37, 3),
  (13, 1, 31, 37, 3), (14, 1, 32, 37, 3), (15, 1, 33, 37, 3), (16, 1, 34, 37, 2), (17, 1, 35, 37, 5), (18, 1, 36, 37, 3);
-- round 2: Utah State Hospital Disc Golf Course, 2025-07-25
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (19, 2, 55, 95, 3), (20, 2, 56, 95, 2), (21, 2, 57, 95, 2), (22, 2, 58, 95, 3), (23, 2, 59, 95, 2), (24, 2, 60, 95, 3),
  (25, 2, 61, 95, 3), (26, 2, 62, 95, 2), (27, 2, 63, 95, 3), (28, 2, 64, 95, 3), (29, 2, 65, 95, 3), (30, 2, 66, 95, 3),
  (31, 2, 67, 95, 4), (32, 2, 68, 95, 3), (33, 2, 69, 95, 2), (34, 2, 70, 95, 3), (35, 2, 71, 95, 4), (36, 2, 72, 95, 3);
-- round 3: Art Dye Disc Golf Park, 2025-07-27
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (37, 3, 1, 2, 5), (38, 3, 2, 2, 3), (39, 3, 3, 2, 4), (40, 3, 4, 2, 3), (41, 3, 5, 2, 4), (42, 3, 6, 2, 3),
  (43, 3, 7, 2, 3), (44, 3, 8, 2, 3), (45, 3, 9, 2, 5), (46, 3, 10, 2, 4), (47, 3, 11, 2, 3), (48, 3, 12, 2, 3),
  (49, 3, 13, 2, 3), (50, 3, 14, 2, 3), (51, 3, 15, 2, 3), (52, 3, 16, 2, 4), (53, 3, 17, 2, 3), (54, 3, 18, 2, 3);
-- round 4: Art Dye Disc Golf Park, 2025-09-13
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (55, 4, 1, 2, 2), (56, 4, 2, 2, 3), (57, 4, 3, 2, 3), (58, 4, 4, 2, 3), (59, 4, 5, 2, 3), (60, 4, 6, 2, 4),
  (61, 4, 7, 2, 4), (62, 4, 8, 2, 3), (63, 4, 9, 2, 4), (64, 4, 10, 2, 3), (65, 4, 11, 2, 3), (66, 4, 12, 2, 4),
  (67, 4, 13, 2, 2), (68, 4, 14, 2, 4), (69, 4, 15, 2, 3), (70, 4, 16, 2, 5), (71, 4, 17, 2, 3), (72, 4, 18, 2, 2);
-- round 5: Utah State Hospital Disc Golf Course, 2025-09-25
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (73, 5, 55, 95, 4), (74, 5, 56, 95, 2), (75, 5, 57, 95, 5), (76, 5, 58, 95, 3), (77, 5, 59, 95, 3), (78, 5, 60, 95, 3),
  (79, 5, 61, 95, 3), (80, 5, 62, 95, 2), (81, 5, 63, 95, 3), (82, 5, 64, 95, 4), (83, 5, 65, 95, 2), (84, 5, 66, 95, 3),
  (85, 5, 67, 95, 3), (86, 5, 68, 95, 4), (87, 5, 69, 95, 3), (88, 5, 70, 95, 4), (89, 5, 71, 95, 3), (90, 5, 72, 95, 4);
-- round 6: Utah State Hospital Disc Golf Course, 2026-02-07
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (91, 6, 55, 95, 3), (92, 6, 56, 95, 3), (93, 6, 57, 95, 4), (94, 6, 58, 95, 3), (95, 6, 59, 95, 3), (96, 6, 60, 95, 2),
  (97, 6, 61, 95, 2), (98, 6, 62, 95, 3), (99, 6, 63, 95, 3), (100, 6, 64, 95, 4), (101, 6, 65, 95, 2), (102, 6, 66, 95, 3),
  (103, 6, 67, 95, 3), (104, 6, 68, 95, 4), (105, 6, 69, 95, 3), (106, 6, 70, 95, 2), (107, 6, 71, 95, 3), (108, 6, 72, 95, 4);
-- round 7: Utah State Hospital Disc Golf Course, 2026-02-14
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (109, 7, 55, 95, 2), (110, 7, 56, 95, 3), (111, 7, 57, 95, 3), (112, 7, 58, 95, 3), (113, 7, 59, 95, 3), (114, 7, 60, 95, 2),
  (115, 7, 61, 95, 2), (116, 7, 62, 95, 3), (117, 7, 63, 95, 3), (118, 7, 64, 95, 4), (119, 7, 65, 95, 3), (120, 7, 66, 95, 3),
  (121, 7, 67, 95, 3), (122, 7, 68, 95, 3), (123, 7, 69, 95, 2), (124, 7, 70, 95, 3), (125, 7, 71, 95, 3), (126, 7, 72, 95, 4);
-- round 8: Utah State Hospital Disc Golf Course, 2026-02-27
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (127, 8, 55, 95, 4), (128, 8, 56, 95, 3), (129, 8, 57, 95, 3), (130, 8, 58, 95, 3), (131, 8, 59, 95, 3), (132, 8, 60, 95, 3),
  (133, 8, 61, 95, 3), (134, 8, 62, 95, 3), (135, 8, 63, 95, 3), (136, 8, 64, 95, 4), (137, 8, 65, 95, 3), (138, 8, 66, 95, 3),
  (139, 8, 67, 95, 5), (140, 8, 68, 95, 3), (141, 8, 69, 95, 3), (142, 8, 70, 95, 3), (143, 8, 71, 95, 2), (144, 8, 72, 95, 4);
-- round 9: Utah State Hospital Disc Golf Course, 2026-03-27
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (145, 9, 63, 95, 3), (146, 9, 64, 95, 4), (147, 9, 65, 95, 3), (148, 9, 66, 95, 4), (149, 9, 67, 95, 2), (150, 9, 68, 95, 3),
  (151, 9, 69, 95, 4), (152, 9, 70, 95, 3), (153, 9, 71, 95, 3), (154, 9, 72, 95, 4);
-- round 10: Utah State Hospital Disc Golf Course, 2026-04-04
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (155, 10, 55, 95, 5), (156, 10, 56, 95, 3), (157, 10, 57, 95, 3), (158, 10, 58, 95, 3), (159, 10, 59, 95, 3), (160, 10, 60, 95, 3),
  (161, 10, 61, 95, 3), (162, 10, 62, 95, 3), (163, 10, 63, 95, 3), (164, 10, 64, 95, 3), (165, 10, 65, 95, 3), (166, 10, 66, 95, 3),
  (167, 10, 67, 95, 3), (168, 10, 68, 95, 5), (169, 10, 69, 95, 3), (170, 10, 70, 95, 3), (171, 10, 71, 95, 3), (172, 10, 72, 95, 3);
-- round 11: Utah State Hospital Disc Golf Course, 2026-04-17
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (173, 11, 55, 95, 3), (174, 11, 56, 95, 3), (175, 11, 57, 95, 2), (176, 11, 58, 95, 3), (177, 11, 59, 95, 3), (178, 11, 60, 95, 3),
  (179, 11, 61, 95, 2), (180, 11, 62, 95, 3), (181, 11, 63, 95, 3), (182, 11, 64, 95, 3), (183, 11, 65, 95, 3), (184, 11, 66, 95, 3),
  (185, 11, 67, 95, 3), (186, 11, 68, 95, 3), (187, 11, 69, 95, 2), (188, 11, 70, 95, 3), (189, 11, 71, 95, 3), (190, 11, 72, 95, 4);
-- round 12: Art Dye Disc Golf Park, 2026-04-22
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (191, 12, 1, 2, 3), (192, 12, 2, 2, 4), (193, 12, 3, 2, 3), (194, 12, 4, 2, 4), (195, 12, 5, 2, 4), (196, 12, 6, 2, 4),
  (197, 12, 7, 2, 4), (198, 12, 8, 2, 3), (199, 12, 9, 2, 4), (200, 12, 10, 2, 3), (201, 12, 11, 2, 3), (202, 12, 12, 2, 2),
  (203, 12, 13, 2, 4), (204, 12, 14, 2, 4), (205, 12, 15, 2, 3), (206, 12, 16, 2, 3), (207, 12, 17, 2, 3), (208, 12, 18, 2, 2);
-- round 13: Utah State Hospital Disc Golf Course, 2026-07-28
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (209, 13, 55, 95, 3), (210, 13, 56, 95, 2), (211, 13, 57, 95, 3), (212, 13, 58, 95, 3), (213, 13, 59, 95, 2), (214, 13, 60, 95, 2),
  (215, 13, 61, 95, 3), (216, 13, 62, 95, 2), (217, 13, 63, 95, 3), (218, 13, 64, 95, 3), (219, 13, 65, 95, 2), (220, 13, 66, 95, 3),
  (221, 13, 67, 95, 3), (222, 13, 68, 95, 3), (223, 13, 69, 95, 3), (224, 13, 70, 95, 3), (225, 13, 71, 95, 3), (226, 13, 72, 95, 3);
-- round 14: Utah State Hospital Disc Golf Course, 2026-07-30
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (227, 14, 55, 95, 2), (228, 14, 56, 95, 3), (229, 14, 57, 95, 3), (230, 14, 58, 95, 3), (231, 14, 59, 95, 2), (232, 14, 60, 95, 2),
  (233, 14, 61, 95, 2), (234, 14, 62, 95, 2), (235, 14, 63, 95, 3), (236, 14, 64, 95, 4), (237, 14, 65, 95, 2), (238, 14, 66, 95, 2),
  (239, 14, 67, 95, 2), (240, 14, 68, 95, 3), (241, 14, 69, 95, 3), (242, 14, 70, 95, 3), (243, 14, 71, 95, 3), (244, 14, 72, 95, 3);
-- round 15: Utah State Hospital Disc Golf Course, 2026-08-03
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (245, 15, 55, 95, 3), (246, 15, 56, 95, 3), (247, 15, 57, 95, 2), (248, 15, 58, 95, 3), (249, 15, 59, 95, 3), (250, 15, 60, 95, 2),
  (251, 15, 61, 95, 2), (252, 15, 62, 95, 2), (253, 15, 63, 95, 3), (254, 15, 64, 95, 3), (255, 15, 65, 95, 2), (256, 15, 66, 95, 3),
  (257, 15, 67, 95, 3), (258, 15, 68, 95, 3), (259, 15, 69, 95, 3), (260, 15, 70, 95, 3), (261, 15, 71, 95, 2), (262, 15, 72, 95, 4);
-- round 16: Utah State Hospital Disc Golf Course, 2026-08-04
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (263, 16, 55, 95, 4), (264, 16, 56, 95, 3), (265, 16, 57, 95, 4), (266, 16, 58, 95, 2), (267, 16, 59, 95, 3), (268, 16, 60, 95, 3),
  (269, 16, 61, 95, 2), (270, 16, 62, 95, 2), (271, 16, 63, 95, 3), (272, 16, 64, 95, 3), (273, 16, 65, 95, 2), (274, 16, 66, 95, 3),
  (275, 16, 67, 95, 3), (276, 16, 68, 95, 4), (277, 16, 69, 95, 3), (278, 16, 70, 95, 2), (279, 16, 71, 95, 3), (280, 16, 72, 95, 4);
-- round 17: Utah State Hospital Disc Golf Course, 2026-08-10
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (281, 17, 55, 95, 3), (282, 17, 56, 95, 2), (283, 17, 57, 95, 3), (284, 17, 58, 95, 3), (285, 17, 59, 95, 3), (286, 17, 60, 95, 2),
  (287, 17, 61, 95, 2), (288, 17, 62, 95, 3), (289, 17, 63, 95, 3), (290, 17, 64, 95, 3), (291, 17, 65, 95, 2), (292, 17, 66, 95, 3),
  (293, 17, 67, 95, 2), (294, 17, 68, 95, 3), (295, 17, 69, 95, 3), (296, 17, 70, 95, 3), (297, 17, 71, 95, 3), (298, 17, 72, 95, 4);
-- round 18: Utah State Hospital Disc Golf Course, 2026-08-11
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (299, 18, 55, 95, 3), (300, 18, 56, 95, 2), (301, 18, 57, 95, 3), (302, 18, 58, 95, 2), (303, 18, 59, 95, 2), (304, 18, 60, 95, 3),
  (305, 18, 61, 95, 3), (306, 18, 62, 95, 2), (307, 18, 63, 95, 3), (308, 18, 64, 95, 3), (309, 18, 65, 95, 3), (310, 18, 66, 95, 3),
  (311, 18, 67, 95, 3), (312, 18, 68, 95, 3), (313, 18, 69, 95, 2), (314, 18, 70, 95, 2), (315, 18, 71, 95, 3), (316, 18, 72, 95, 3);
-- round 19: Slate Canyon Disc Golf Course, 2026-08-12
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (317, 19, 37, 68, 3), (318, 19, 38, 68, 5), (319, 19, 39, 68, 3), (320, 19, 40, 68, 4), (321, 19, 41, 68, 3), (322, 19, 42, 68, 3),
  (323, 19, 43, 68, 2), (324, 19, 44, 68, 4), (325, 19, 45, 68, 3), (326, 19, 46, 68, 5), (327, 19, 47, 68, 3), (328, 19, 48, 68, 3),
  (329, 19, 49, 68, 4), (330, 19, 50, 68, 3), (331, 19, 51, 68, 3), (332, 19, 52, 68, 4), (333, 19, 53, 68, 3), (334, 19, 54, 68, 3);
-- round 20: Utah State Hospital Disc Golf Course, 2026-08-14
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (335, 20, 55, 95, 2), (336, 20, 56, 95, 3), (337, 20, 57, 95, 3), (338, 20, 58, 95, 4), (339, 20, 59, 95, 3), (340, 20, 60, 95, 2),
  (341, 20, 61, 95, 3), (342, 20, 62, 95, 3), (343, 20, 63, 95, 3), (344, 20, 64, 95, 3), (345, 20, 65, 95, 2), (346, 20, 66, 95, 3),
  (347, 20, 67, 95, 3), (348, 20, 68, 95, 4), (349, 20, 69, 95, 3), (350, 20, 70, 95, 4), (351, 20, 71, 95, 3), (352, 20, 72, 95, 3);
-- round 21: Utah State Hospital Disc Golf Course, 2026-08-19
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (353, 21, 55, 95, 3), (354, 21, 56, 95, 3), (355, 21, 57, 95, 3), (356, 21, 58, 95, 3), (357, 21, 59, 95, 3), (358, 21, 60, 95, 2),
  (359, 21, 61, 95, 2), (360, 21, 62, 95, 2), (361, 21, 63, 95, 2), (362, 21, 64, 95, 4), (363, 21, 65, 95, 3), (364, 21, 66, 95, 3),
  (365, 21, 67, 95, 3), (366, 21, 68, 95, 3), (367, 21, 69, 95, 3), (368, 21, 70, 95, 3), (369, 21, 71, 95, 3), (370, 21, 72, 95, 3);
-- round 22: Utah State Hospital Disc Golf Course, 2026-08-20
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (371, 22, 55, 95, 3), (372, 22, 56, 95, 3), (373, 22, 57, 95, 3), (374, 22, 58, 95, 3), (375, 22, 59, 95, 2), (376, 22, 60, 95, 3),
  (377, 22, 61, 95, 2), (378, 22, 62, 95, 2), (379, 22, 63, 95, 3), (380, 22, 64, 95, 4), (381, 22, 65, 95, 2), (382, 22, 66, 95, 3),
  (383, 22, 67, 95, 3), (384, 22, 68, 95, 3), (385, 22, 69, 95, 3), (386, 22, 70, 95, 3), (387, 22, 71, 95, 2), (388, 22, 72, 95, 3);
-- round 23: Utah State Hospital Disc Golf Course, 2026-08-20
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (389, 23, 55, 95, 3), (390, 23, 56, 95, 2), (391, 23, 57, 95, 3), (392, 23, 58, 95, 3), (393, 23, 59, 95, 3), (394, 23, 60, 95, 3),
  (395, 23, 61, 95, 2), (396, 23, 62, 95, 3), (397, 23, 63, 95, 3), (398, 23, 64, 95, 4), (399, 23, 65, 95, 2), (400, 23, 66, 95, 3),
  (401, 23, 67, 95, 2), (402, 23, 68, 95, 3), (403, 23, 69, 95, 3), (404, 23, 70, 95, 3), (405, 23, 71, 95, 3), (406, 23, 72, 95, 3);
-- round 24: Utah State Hospital Disc Golf Course, 2026-08-21
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (407, 24, 55, 95, 3), (408, 24, 56, 95, 3), (409, 24, 57, 95, 3), (410, 24, 58, 95, 3), (411, 24, 59, 95, 2), (412, 24, 60, 95, 3),
  (413, 24, 61, 95, 3), (414, 24, 62, 95, 2), (415, 24, 63, 95, 3), (416, 24, 64, 95, 3), (417, 24, 65, 95, 2), (418, 24, 66, 95, 3),
  (419, 24, 67, 95, 2), (420, 24, 68, 95, 4), (421, 24, 69, 95, 3), (422, 24, 70, 95, 3), (423, 24, 71, 95, 3), (424, 24, 72, 95, 4);
-- round 25: Scera Park Disc Golf Course, 2026-08-22
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (425, 25, 73, 64, 3), (426, 25, 74, 64, 2), (427, 25, 75, 64, 2), (428, 25, 76, 64, 3), (429, 25, 77, 64, 2), (430, 25, 78, 64, 3),
  (431, 25, 79, 64, 2), (432, 25, 80, 64, 3), (433, 25, 81, 64, 2);
-- round 26: Scera Park Disc Golf Course, 2026-08-22
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (434, 26, 73, 64, 3), (435, 26, 74, 64, 1), (436, 26, 75, 64, 2), (437, 26, 76, 64, 3), (438, 26, 77, 64, 2), (439, 26, 78, 64, 3),
  (440, 26, 79, 64, 2), (441, 26, 80, 64, 3), (442, 26, 81, 64, 2);
-- round 27: Utah State Hospital Disc Golf Course, 2026-08-24
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (443, 27, 55, 95, 3), (444, 27, 56, 95, 2), (445, 27, 57, 95, 2), (446, 27, 58, 95, 3), (447, 27, 59, 95, 3), (448, 27, 60, 95, 3),
  (449, 27, 61, 95, 2), (450, 27, 62, 95, 2), (451, 27, 63, 95, 2), (452, 27, 64, 95, 3), (453, 27, 65, 95, 2), (454, 27, 66, 95, 3),
  (455, 27, 67, 95, 2), (456, 27, 68, 95, 3), (457, 27, 69, 95, 3), (458, 27, 70, 95, 3), (459, 27, 71, 95, 3), (460, 27, 72, 95, 3);
-- round 28: Utah State Hospital Disc Golf Course, 2026-08-26
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (461, 28, 55, 95, 3), (462, 28, 56, 95, 3), (463, 28, 57, 95, 3), (464, 28, 58, 95, 4), (465, 28, 59, 95, 3), (466, 28, 60, 95, 2),
  (467, 28, 61, 95, 3), (468, 28, 62, 95, 3), (469, 28, 63, 95, 3), (470, 28, 64, 95, 3), (471, 28, 65, 95, 3), (472, 28, 66, 95, 3),
  (473, 28, 67, 95, 2), (474, 28, 68, 95, 3), (475, 28, 69, 95, 3), (476, 28, 70, 95, 3), (477, 28, 71, 95, 3), (478, 28, 72, 95, 3);
-- round 29: Utah State Hospital Disc Golf Course, 2026-08-27
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (479, 29, 55, 95, 3), (480, 29, 56, 95, 3), (481, 29, 57, 95, 2), (482, 29, 58, 95, 3), (483, 29, 59, 95, 2), (484, 29, 60, 95, 2),
  (485, 29, 61, 95, 2), (486, 29, 62, 95, 3), (487, 29, 63, 95, 4), (488, 29, 64, 95, 3), (489, 29, 65, 95, 2), (490, 29, 66, 95, 3),
  (491, 29, 67, 95, 3), (492, 29, 68, 95, 3), (493, 29, 69, 95, 3), (494, 29, 70, 95, 3), (495, 29, 71, 95, 3), (496, 29, 72, 95, 4);
-- round 30: Utah State Hospital Disc Golf Course, 2026-08-31
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (497, 30, 55, 95, 3), (498, 30, 56, 95, 2), (499, 30, 57, 95, 3), (500, 30, 58, 95, 3), (501, 30, 59, 95, 3), (502, 30, 60, 95, 3),
  (503, 30, 61, 95, 3), (504, 30, 62, 95, 3), (505, 30, 63, 95, 3), (506, 30, 64, 95, 3), (507, 30, 65, 95, 2), (508, 30, 66, 95, 3),
  (509, 30, 67, 95, 3), (510, 30, 68, 95, 3), (511, 30, 69, 95, 3), (512, 30, 70, 95, 2), (513, 30, 71, 95, 2), (514, 30, 72, 95, 4);
-- round 31: Utah State Hospital Disc Golf Course, 2026-09-01
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (515, 31, 55, 95, 3), (516, 31, 56, 95, 2), (517, 31, 57, 95, 3), (518, 31, 58, 95, 2), (519, 31, 59, 95, 3), (520, 31, 60, 95, 3),
  (521, 31, 61, 95, 2), (522, 31, 62, 95, 3), (523, 31, 63, 95, 3), (524, 31, 64, 95, 3), (525, 31, 65, 95, 2), (526, 31, 66, 95, 3),
  (527, 31, 67, 95, 3), (528, 31, 68, 95, 3), (529, 31, 69, 95, 3), (530, 31, 70, 95, 3), (531, 31, 71, 95, 3), (532, 31, 72, 95, 3);
-- round 32: Utah State Hospital Disc Golf Course, 2026-09-01
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (533, 32, 55, 95, 3), (534, 32, 56, 95, 4), (535, 32, 57, 95, 3), (536, 32, 58, 95, 3), (537, 32, 59, 95, 2), (538, 32, 60, 95, 2),
  (539, 32, 61, 95, 2), (540, 32, 62, 95, 2), (541, 32, 63, 95, 2), (542, 32, 64, 95, 5), (543, 32, 65, 95, 3), (544, 32, 66, 95, 3),
  (545, 32, 67, 95, 3), (546, 32, 68, 95, 3), (547, 32, 69, 95, 5), (548, 32, 70, 95, 3), (549, 32, 71, 95, 3), (550, 32, 72, 95, 4);
-- round 33: Utah State Hospital Disc Golf Course, 2026-09-04
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (551, 33, 55, 95, 3), (552, 33, 56, 95, 3), (553, 33, 57, 95, 2), (554, 33, 58, 95, 3), (555, 33, 59, 95, 3), (556, 33, 60, 95, 3),
  (557, 33, 61, 95, 2), (558, 33, 62, 95, 2), (559, 33, 63, 95, 2), (560, 33, 64, 95, 3), (561, 33, 65, 95, 3), (562, 33, 66, 95, 2),
  (563, 33, 67, 95, 2), (564, 33, 68, 95, 3), (565, 33, 69, 95, 3), (566, 33, 70, 95, 2), (567, 33, 71, 95, 2), (568, 33, 72, 95, 3);
-- round 34: Utah State Hospital Disc Golf Course, 2026-09-08
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (569, 34, 55, 95, 3), (570, 34, 56, 95, 3), (571, 34, 57, 95, 3), (572, 34, 58, 95, 3), (573, 34, 59, 95, 3), (574, 34, 60, 95, 3),
  (575, 34, 61, 95, 2), (576, 34, 62, 95, 2), (577, 34, 63, 95, 3), (578, 34, 64, 95, 3), (579, 34, 65, 95, 2), (580, 34, 66, 95, 3),
  (581, 34, 67, 95, 3), (582, 34, 68, 95, 3), (583, 34, 69, 95, 3), (584, 34, 70, 95, 2), (585, 34, 71, 95, 2), (586, 34, 72, 95, 3);
-- round 35: Utah State Hospital Disc Golf Course, 2026-09-17
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (587, 35, 55, 95, 3), (588, 35, 56, 95, 2), (589, 35, 57, 95, 3), (590, 35, 58, 95, 3), (591, 35, 59, 95, 3), (592, 35, 60, 95, 3),
  (593, 35, 61, 95, 2), (594, 35, 62, 95, 3), (595, 35, 63, 95, 3), (596, 35, 64, 95, 3), (597, 35, 65, 95, 2), (598, 35, 66, 95, 3),
  (599, 35, 67, 95, 3), (600, 35, 68, 95, 3), (601, 35, 69, 95, 2), (602, 35, 70, 95, 2), (603, 35, 71, 95, 3), (604, 35, 72, 95, 5);
-- round 36: Utah State Hospital Disc Golf Course, 2026-09-19
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (605, 36, 63, 95, 4), (606, 36, 64, 95, 3), (607, 36, 65, 95, 3), (608, 36, 66, 95, 3), (609, 36, 67, 95, 3), (610, 36, 68, 95, 3),
  (611, 36, 69, 95, 3), (612, 36, 70, 95, 3), (613, 36, 71, 95, 3), (614, 36, 72, 95, 4);

-- round 37: Rock Canyon, 2026-11-18
insert into public.hole_scores (hole_score_id, round_id, hole_id, course_id, strokes) overriding system value values
  (615, 37, 136, 58, 4), (616, 37, 137, 58, 2), (617, 37, 138, 58, 3), (618, 37, 139, 58, 4), (619, 37, 140, 58, 4), (620, 37, 141, 58, 4),
  (621, 37, 142, 58, 3), (622, 37, 143, 58, 5), (623, 37, 144, 58, 2), (624, 37, 145, 58, 2);

-- Every disc in my bag was carried in every round
insert into public.round_discs (round_id, disc_id)
select r.round_id, d.disc_id
from public.rounds r cross join public.discs d
where r.user_id = (select id from owner) and d.user_id = (select id from owner);

-- My course notes
insert into public.course_notes (user_id, course_id, notes) values
  ((select id from owner), 95, 'Par 4s are 10, 14 and 18. I play the alternate tees on 13-15 (UDisc "Main with Alt 13-15").'),
  ((select id from owner), 2,  'These are the short tees, all par 3. UDisc''s Gold layout makes hole 6 a par 4.'),
  ((select id from owner), 68, 'Hole 14 is the only one over 400 ft (435). Everything else is 161-371 ft, so mids do most of the work.'),
  ((select id from owner), 37, 'Par 4s on 3, 4 and 16. Hole 4 is 565 ft, so bring the Destiny.'),
  ((select id from owner), 8,  'Only 6 real holes. The 9-hole loop replays 1-3 as holes 6-8.');

-- ---------------------------------------------------------------------
-- Point each identity counter past the highest id inserted above
-- ---------------------------------------------------------------------
select setval(pg_get_serial_sequence('public.courses', 'course_id'),       (select max(course_id) from public.courses));
select setval(pg_get_serial_sequence('public.holes', 'hole_id'),           (select max(hole_id) from public.holes));
select setval(pg_get_serial_sequence('public.disc_models', 'model_id'),    (select max(model_id) from public.disc_models));
select setval(pg_get_serial_sequence('public.discs', 'disc_id'),           (select max(disc_id) from public.discs));
select setval(pg_get_serial_sequence('public.rounds', 'round_id'),         (select max(round_id) from public.rounds));
select setval(pg_get_serial_sequence('public.hole_scores', 'hole_score_id'), (select max(hole_score_id) from public.hole_scores));

commit;
