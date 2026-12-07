-- FARMINGDALE SHUTTLE TRACKER – FULL DEMO DATA (READ-ONLY SNAPSHOT)
-- Source: read-only queries against team Supabase tables, 2026-12-05.
-- Includes all 51 trips, 109 schedule entries, 3 shuttles, 3 drivers,
-- 3 stops, 1 route and selected demonstration-friendly operational records.
-- Omits all historical GPS records, real admin credentials, active feedback codes.
-- Replaces driver names with labels and keeps rating values without source codes.
-- RUN ONLY AGAINST A NEW, EMPTY H2 DEMO DATABASE.
-- Tested structurally against the JPA source in the uploaded project ZIP;
-- user must verify application startup and endpoints on local Windows setup.
-- Note: return trips 52/54 and 53/55 have the same departure times in source.

INSERT INTO route (route_id, route_name, status) VALUES
  (1, 'farmingdale_shuttle', 'active');

INSERT INTO stop (stop_id, stop_name, latitude, longitude) VALUES
  (1, 'farmingdale_lirr', 40.73588158, -73.44175266),
  (2, 'nold_hall', 40.74953800, -73.43133650),
  (3, 'aviation_center', 40.73005236, -73.42264223);

INSERT INTO driver (driver_id, driver_name) VALUES
  (1, 'Demo Driver 1'),
  (2, 'Demo Driver 2'),
  (3, 'Demo Driver 3');

INSERT INTO shuttle (shuttle_id, route_id, vehicle_number, bus_type, capacity, current_passengers, status, driver_id) VALUES
  (1, 1, '1', 'Shuttle', 30, 15, 'Active', 1),
  (2, 1, '2', 'Shuttle', 30, 12, 'Active', 2),
  (3, 1, '3', 'Shuttle', 30, 5, 'Active', 3);

INSERT INTO trip (trip_id, route_id, final_destination, service_days) VALUES
  (1, 1, 'Nold Hall', 'Mon-Fri'),
  (2, 1, 'Nold Hall', 'Mon-Fri'),
  (3, 1, 'Nold Hall', 'Mon-Fri'),
  (4, 1, 'Aviation Center', 'Mon-Fri'),
  (5, 1, 'Nold Hall', 'Mon-Fri'),
  (6, 1, 'Nold Hall', 'Mon-Fri'),
  (7, 1, 'Nold Hall', 'Mon-Fri'),
  (8, 1, 'Nold Hall', 'Mon-Fri'),
  (9, 1, 'Nold Hall', 'Mon-Fri'),
  (10, 1, 'Nold Hall', 'Mon-Fri'),
  (11, 1, 'Nold Hall', 'Mon-Fri'),
  (12, 1, 'Aviation Center', 'Mon-Fri'),
  (13, 1, 'Nold Hall', 'Mon-Fri'),
  (14, 1, 'Nold Hall', 'Mon-Fri'),
  (15, 1, 'Nold Hall', 'Mon-Fri'),
  (16, 1, 'Nold Hall', 'Mon-Fri'),
  (17, 1, 'Nold Hall', 'Mon-Fri'),
  (18, 1, 'Nold Hall', 'Mon-Fri'),
  (19, 1, 'Aviation Center', 'Mon-Fri'),
  (20, 1, 'Nold Hall', 'Mon-Fri'),
  (21, 1, 'Nold Hall', 'Mon-Fri'),
  (22, 1, 'Nold Hall', 'Mon-Fri'),
  (23, 1, 'Nold Hall', 'Mon-Fri'),
  (24, 1, 'Nold Hall', 'Mon-Fri'),
  (25, 1, 'Nold Hall', 'Mon-Fri'),
  (26, 1, 'Nold Hall', 'Mon-Fri'),
  (27, 1, 'Aviation Center', 'Mon-Fri'),
  (28, 1, 'Nold Hall', 'Mon-Fri'),
  (29, 1, 'Nold Hall', 'Mon-Fri'),
  (30, 1, 'Nold Hall', 'Mon-Fri'),
  (32, 1, 'Aviation Center', 'Mon-Thu'),
  (34, 1, 'Nold Hall', 'Mon-Thu'),
  (35, 1, 'Nold Hall', 'Mon-Thu'),
  (36, 1, 'Nold Hall', 'Mon-Thu'),
  (37, 1, 'Nold Hall', 'Mon-Thu'),
  (38, 1, 'Nold Hall', 'Mon-Thu'),
  (39, 1, 'Aviation Center', 'Mon-Thu'),
  (41, 1, 'Nold Hall', 'Mon-Thu'),
  (42, 1, 'Nold Hall', 'Mon-Thu'),
  (43, 1, 'Nold Hall', 'Mon-Thu'),
  (44, 1, 'Nold Hall', 'Mon-Thu'),
  (45, 1, 'Nold Hall', 'Mon-Thu'),
  (46, 1, 'Aviation Center', 'Mon-Thu'),
  (47, 1, 'Nold Hall', 'Mon-Thu'),
  (48, 1, 'Nold Hall', 'Mon-Thu'),
  (49, 1, 'Nold Hall', 'Mon-Thu'),
  (50, 1, 'Nold Hall', 'Mon-Thu'),
  (52, 1, 'Farmingdale LIRR', 'Mon-Fri'),
  (53, 1, 'Farmingdale LIRR', 'Mon-Fri'),
  (54, 1, 'Farmingdale LIRR', 'Mon-Fri'),
  (55, 1, 'Farmingdale LIRR', 'Mon-Fri');

INSERT INTO schedule (schedule_id, route_id, stop_id, departure_time, day_of_week, trip_id, stop_order) VALUES
  (1, 1, 1, '07:05:00', 'Mon-Fri', 1, 1),
  (2, 1, 1, '07:20:00', 'Mon-Fri', 2, 1),
  (3, 1, 1, '07:37:00', 'Mon-Fri', 3, 1),
  (4, 1, 1, '07:55:00', 'Mon-Fri', 4, 1),
  (5, 1, 2, '08:04:00', 'Mon-Fri', 4, 2),
  (6, 1, 3, '08:13:00', 'Mon-Fri', 4, 3),
  (7, 1, 1, '08:22:00', 'Mon-Fri', 5, 1),
  (8, 1, 1, '08:55:00', 'Mon-Fri', 7, 1),
  (9, 1, 1, '09:08:00', 'Mon-Fri', 8, 1),
  (10, 1, 2, '09:18:00', 'Mon-Fri', 8, 2),
  (11, 1, 1, '09:26:00', 'Mon-Fri', 9, 1),
  (12, 1, 2, '09:37:00', 'Mon-Fri', 9, 2),
  (13, 1, 1, '09:46:00', 'Mon-Fri', 10, 1),
  (14, 1, 2, '09:55:00', 'Mon-Fri', 10, 2),
  (15, 1, 1, '10:00:00', 'Mon-Fri', 11, 1),
  (16, 1, 2, '10:10:00', 'Mon-Fri', 11, 2),
  (17, 1, 1, '10:24:00', 'Mon-Fri', 12, 1),
  (18, 1, 2, '10:32:00', 'Mon-Fri', 12, 2),
  (19, 1, 3, '10:41:00', 'Mon-Fri', 12, 3),
  (20, 1, 1, '10:50:00', 'Mon-Fri', 13, 1),
  (21, 1, 2, '11:00:00', 'Mon-Fri', 13, 2),
  (22, 1, 1, '11:05:00', 'Mon-Fri', 14, 1),
  (23, 1, 2, '11:15:00', 'Mon-Fri', 14, 2),
  (24, 1, 1, '11:22:00', 'Mon-Fri', 15, 1),
  (25, 1, 2, '11:30:00', 'Mon-Fri', 15, 2),
  (26, 1, 1, '11:35:00', 'Mon-Fri', 16, 1),
  (27, 1, 2, '11:45:00', 'Mon-Fri', 16, 2),
  (28, 1, 1, '13:00:00', 'Mon-Fri', 18, 1),
  (29, 1, 2, '13:10:00', 'Mon-Fri', 18, 2),
  (30, 1, 1, '13:20:00', 'Mon-Fri', 19, 1),
  (31, 1, 2, '13:28:00', 'Mon-Fri', 19, 2),
  (32, 1, 3, '13:38:00', 'Mon-Fri', 19, 3),
  (33, 1, 1, '13:50:00', 'Mon-Fri', 20, 1),
  (34, 1, 2, '14:00:00', 'Mon-Fri', 20, 2),
  (35, 1, 1, '14:05:00', 'Mon-Fri', 21, 1),
  (36, 1, 2, '14:15:00', 'Mon-Fri', 21, 2),
  (37, 1, 1, '14:24:00', 'Mon-Fri', 22, 1),
  (38, 1, 2, '14:35:00', 'Mon-Fri', 22, 2),
  (39, 1, 1, '14:46:00', 'Mon-Fri', 23, 1),
  (40, 1, 2, '14:55:00', 'Mon-Fri', 23, 2),
  (41, 1, 1, '15:00:00', 'Mon-Fri', 24, 1),
  (42, 1, 2, '15:10:00', 'Mon-Fri', 24, 2),
  (43, 1, 1, '15:15:00', 'Mon-Fri', 25, 1),
  (44, 1, 2, '15:25:00', 'Mon-Fri', 25, 2),
  (45, 1, 1, '15:30:00', 'Mon-Fri', 26, 1),
  (46, 1, 2, '15:40:00', 'Mon-Fri', 26, 2),
  (47, 1, 1, '15:45:00', 'Mon-Fri', 27, 1),
  (48, 1, 2, '15:53:00', 'Mon-Fri', 27, 2),
  (49, 1, 3, '16:02:00', 'Mon-Fri', 27, 3),
  (50, 1, 1, '16:14:00', 'Mon-Fri', 28, 1),
  (51, 1, 2, '16:25:00', 'Mon-Fri', 28, 2),
  (52, 1, 1, '16:30:00', 'Mon-Fri', 29, 1),
  (53, 1, 2, '16:40:00', 'Mon-Fri', 29, 2),
  (54, 1, 1, '16:45:00', 'Mon-Fri', 30, 1),
  (55, 1, 2, '17:00:00', 'Mon-Fri', 30, 2),
  (56, 1, 1, '17:05:00', 'Mon-Thu', 32, 1),
  (57, 1, 3, '17:15:00', 'Mon-Thu', 32, 2),
  (58, 1, 1, '17:30:00', 'Mon-Thu', 34, 1),
  (59, 1, 2, '17:40:00', 'Mon-Thu', 34, 2),
  (60, 1, 1, '17:49:00', 'Mon-Thu', 35, 1),
  (61, 1, 2, '17:57:00', 'Mon-Thu', 35, 2),
  (62, 1, 1, '18:02:00', 'Mon-Thu', 36, 1),
  (63, 1, 2, '18:10:00', 'Mon-Thu', 36, 2),
  (64, 1, 1, '18:15:00', 'Mon-Thu', 37, 1),
  (65, 1, 2, '18:25:00', 'Mon-Thu', 37, 2),
  (66, 1, 1, '18:30:00', 'Mon-Thu', 38, 1),
  (67, 1, 2, '18:40:00', 'Mon-Thu', 38, 2),
  (68, 1, 1, '18:45:00', 'Mon-Thu', 39, 1),
  (69, 1, 3, '18:55:00', 'Mon-Thu', 39, 2),
  (70, 1, 1, '19:10:00', 'Mon-Thu', 41, 1),
  (71, 1, 2, '19:15:00', 'Mon-Thu', 41, 2),
  (72, 1, 1, '19:20:00', 'Mon-Thu', 42, 1),
  (73, 1, 2, '19:30:00', 'Mon-Thu', 42, 2),
  (74, 1, 1, '19:35:00', 'Mon-Thu', 43, 1),
  (75, 1, 2, '19:45:00', 'Mon-Thu', 43, 2),
  (76, 1, 1, '19:50:00', 'Mon-Thu', 44, 1),
  (77, 1, 2, '20:00:00', 'Mon-Thu', 44, 2),
  (78, 1, 1, '20:05:00', 'Mon-Thu', 45, 1),
  (79, 1, 2, '20:15:00', 'Mon-Thu', 45, 2),
  (80, 1, 1, '20:20:00', 'Mon-Thu', 46, 1),
  (81, 1, 2, '20:35:00', 'Mon-Thu', 46, 2),
  (82, 1, 3, '20:50:00', 'Mon-Thu', 46, 3),
  (83, 1, 1, '21:00:00', 'Mon-Thu', 47, 1),
  (84, 1, 2, '21:10:00', 'Mon-Thu', 47, 2),
  (85, 1, 1, '21:15:00', 'Mon-Thu', 48, 1),
  (86, 1, 2, '21:25:00', 'Mon-Thu', 48, 2),
  (87, 1, 1, '21:30:00', 'Mon-Thu', 49, 1),
  (88, 1, 2, '21:40:00', 'Mon-Thu', 49, 2),
  (89, 1, 1, '21:45:00', 'Mon-Thu', 50, 1),
  (90, 1, 2, '21:50:00', 'Mon-Thu', 50, 2),
  (91, 1, 2, '08:45:00', 'Mon-Fri', 6, 2),
  (92, 1, 2, '07:30:00', 'Mon-Fri', 2, 2),
  (93, 1, 2, '12:00:00', 'Mon-Fri', 17, 2),
  (94, 1, 1, '11:50:00', 'Mon-Fri', 17, 1),
  (95, 1, 2, '08:32:00', 'Mon-Fri', 5, 2),
  (96, 1, 2, '07:15:00', 'Mon-Fri', 1, 2),
  (97, 1, 1, '08:35:00', 'Mon-Fri', 6, 1),
  (98, 1, 2, '09:05:00', 'Mon-Fri', 7, 2),
  (99, 1, 2, '07:47:00', 'Mon-Fri', 3, 2),
  (100, 1, 2, '12:20:00', 'Mon-Fri', 52, 1),
  (101, 1, 1, '12:30:00', 'Mon-Fri', 52, 2),
  (102, 1, 3, '16:15:00', 'Mon-Fri', 53, 1),
  (103, 1, 2, '16:25:00', 'Mon-Fri', 53, 2),
  (104, 1, 1, '16:35:00', 'Mon-Fri', 53, 3),
  (105, 1, 2, '12:20:00', 'Mon-Fri', 54, 1),
  (106, 1, 1, '12:30:00', 'Mon-Fri', 54, 2),
  (107, 1, 3, '16:15:00', 'Mon-Fri', 55, 1),
  (108, 1, 2, '16:25:00', 'Mon-Fri', 55, 2),
  (109, 1, 1, '16:35:00', 'Mon-Fri', 55, 3);

-- The following three GPS entries only establish a parked location.
-- Real-time simulated movement will create new GPS entries while trips run.
INSERT INTO gps_location (shuttle_id, latitude, longitude, speed, heading, recorded_at) VALUES
  (1, 40.73588158, -73.44175266, 0, 0, CURRENT_TIMESTAMP),
  (2, 40.74953800, -73.43133650, 0, 0, CURRENT_TIMESTAMP),
  (3, 40.73005236, -73.42264223, 0, 0, CURRENT_TIMESTAMP);

-- Latest occupancy snapshot for each shuttle, aligned with shuttle.current_passengers.
INSERT INTO occupancy (shuttle_id, boarding_count, exiting_count, passenger_count, recorded_at) VALUES
  (1, 0, 5, 15, CURRENT_TIMESTAMP),
  (2, 12, 0, 12, CURRENT_TIMESTAMP),
  (3, 5, 0, 5, CURRENT_TIMESTAMP);

-- Demo-only admin (NOT production login or production password hash).
-- Password: ShuttleDemo2026! (same previously tested in H2 demo account).
INSERT INTO admin (username, email, password_hash, full_name, is_active, created_at, last_login) VALUES
  ('demo_admin', 'demo-admin@localhost.invalid', '$2y$12$p8sOY7SDLUmjII5UW5hvJuOWHKBtL22c30yXY6BwthLGF1vPE/Uoy', 'Demo Administrator', TRUE, CURRENT_TIMESTAMP, NULL);

-- One explicitly labeled sample alert, not official FSC information.
-- created_at is populated using demo-h2-schema.sql's CURRENT_TIMESTAMP default.
INSERT INTO alert (title, message, alert_type, expires_at, is_active, created_by) VALUES
  ('Demo data – shuttle tracker', 'This is a standalone project demonstration. Shuttle locations and occupancy are simulated or sample data.', 'INFO', NULL, TRUE, 1);

-- Retain historic driver rating values, but do NOT copy verification codes
-- or real trip-feedback sessions. session_id=NULL is allowed in the schema.
INSERT INTO driver_feedback (driver_id, rating, submitted_at, session_id) VALUES
  (1, 5, '2026-11-16 23:51:50.968747', NULL),
  (2, 4, '2026-11-19 01:26:35.526847', NULL),
  (1, 5, '2026-11-20 21:11:23.292069', NULL),
  (1, 3, '2026-11-20 23:54:25.361771', NULL),
  (1, 5, '2026-11-24 17:18:43.809633', NULL),
  (1, 5, '2026-11-30 02:18:34.732567', NULL);

-- Sync H2 identity generators beyond explicitly preserved source IDs.
-- Important: subsequent auto-generated GPS, occupancy, alert, feedback and
-- trip-feedback-session IDs must not collide with imported records.
ALTER TABLE route ALTER COLUMN route_id RESTART WITH 2;
ALTER TABLE stop ALTER COLUMN stop_id RESTART WITH 4;
ALTER TABLE driver ALTER COLUMN driver_id RESTART WITH 4;
ALTER TABLE shuttle ALTER COLUMN shuttle_id RESTART WITH 4;
ALTER TABLE trip ALTER COLUMN trip_id RESTART WITH 56;
ALTER TABLE schedule ALTER COLUMN schedule_id RESTART WITH 110;
ALTER TABLE driver_feedback ALTER COLUMN feedback_id RESTART WITH 7;

-- Verify snapshot after startup:
-- /api/stops = 3, /api/routes = 1, /api/shuttles = 3, /api/trips = 51.
-- The 109 schedules are queried through /api/schedules.
