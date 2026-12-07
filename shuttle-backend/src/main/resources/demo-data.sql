-- ============================================
-- Farmingdale Shuttle Tracker
-- Local demonstration database seed
-- ============================================

-- 1. Shuttle stops
-- IDs must match simulation-routes.json.

INSERT INTO stop
(stop_id, stop_name, latitude, longitude)
VALUES
    (1, 'farmingdale_lirr', 40.73588158, -73.44175266),
    (2, 'nold_hall', 40.749538, -73.4313365),
    (3, 'aviation_center', 40.73006, -73.423037);


-- 2. Shuttle route

INSERT INTO route
(route_id, route_name, status)
VALUES
    (1, 'farmingdale_shuttle', 'active');


-- 3. Demonstration driver

INSERT INTO driver
(driver_id, driver_name)
VALUES
    (1, 'Demo Driver');


-- 4. Demonstration shuttle

INSERT INTO shuttle
(shuttle_id, route_id, vehicle_number,
 bus_type, capacity, current_passengers,
 status, driver_id)
VALUES
    (1, 1, 'DEMO-01',
     'Shuttle', 30, 0,
     'Active', 1);


-- Initial parked location for the demo shuttle
-- Farmingdale LIRR station

INSERT INTO gps_location (
    shuttle_id,
    latitude,
    longitude,
    speed,
    heading,
    recorded_at
)
VALUES (
           1,
           40.73588158,
           -73.44175266,
           0.0,
           0.0,
           CURRENT_TIMESTAMP
       );

-- 5. Sample trips
-- Trip 1: LIRR -> Nold Hall -> Aviation Center
-- Trip 2: Nold Hall -> LIRR (simulated return)
-- Trip 3: Aviation Center -> Nold Hall -> LIRR
--         (simulated return)

INSERT INTO trip
(trip_id, route_id, final_destination, service_days)
VALUES
    (1, 1, 'Aviation Center', 'Mon-Fri'),
    (2, 1, 'Farmingdale LIRR', 'Mon-Fri'),
    (3, 1, 'Farmingdale LIRR', 'Mon-Fri');


-- 6. Scheduled stops

INSERT INTO schedule
(route_id, stop_id, departure_time,
 day_of_week, trip_id, stop_order)
VALUES

    -- Trip 1: LIRR to Aviation Center
    (1, 1, '07:55:00', 'Mon-Fri', 1, 1),
    (1, 2, '08:04:00', 'Mon-Fri', 1, 2),
    (1, 3, '08:13:00', 'Mon-Fri', 1, 3),

    -- Trip 2: Nold Hall to LIRR
    (1, 2, '12:20:00', 'Mon-Fri', 2, 1),
    (1, 1, '12:30:00', 'Mon-Fri', 2, 2),

    -- Trip 3: Aviation Center to LIRR
    (1, 3, '16:15:00', 'Mon-Fri', 3, 1),
    (1, 2, '16:25:00', 'Mon-Fri', 3, 2),
    (1, 1, '16:35:00', 'Mon-Fri', 3, 3);


-- ============================================
-- 7. Demonstration administrator account
-- ============================================

INSERT INTO admin (
    username,
    email,
    password_hash,
    full_name,
    is_active,
    created_at,
    last_login
)
VALUES (
           'demo_admin',
           'demo-admin@localhost.invalid',
           '$2y$12$p8sOY7SDLUmjII5UW5hvJuOWHKBtL22c30yXY6BwthLGF1vPE/Uoy',
           'Demo Administrator',
           TRUE,
           CURRENT_TIMESTAMP,
           NULL
       );
