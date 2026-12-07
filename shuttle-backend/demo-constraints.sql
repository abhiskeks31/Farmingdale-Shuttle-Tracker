// ==========================================
// Farmingdale Shuttle Tracker
// Final H2 Demo Database Constraints
// ==========================================

// Foreign Key Constraints

ALTER TABLE shuttle
    ADD CONSTRAINT IF NOT EXISTS fk_shuttle_route
    FOREIGN KEY (route_id) REFERENCES route(route_id);

ALTER TABLE shuttle
    ADD CONSTRAINT IF NOT EXISTS fk_shuttle_driver
    FOREIGN KEY (driver_id) REFERENCES driver(driver_id)
    ON DELETE SET NULL;

ALTER TABLE trip
    ADD CONSTRAINT IF NOT EXISTS fk_trip_route
    FOREIGN KEY (route_id) REFERENCES route(route_id);

ALTER TABLE schedule
    ADD CONSTRAINT IF NOT EXISTS fk_schedule_route
    FOREIGN KEY (route_id) REFERENCES route(route_id);

ALTER TABLE schedule
    ADD CONSTRAINT IF NOT EXISTS fk_schedule_stop
    FOREIGN KEY (stop_id) REFERENCES stop(stop_id);

ALTER TABLE schedule
    ADD CONSTRAINT IF NOT EXISTS fk_schedule_trip
    FOREIGN KEY (trip_id) REFERENCES trip(trip_id);

ALTER TABLE gps_location
    ADD CONSTRAINT IF NOT EXISTS fk_gps_shuttle
    FOREIGN KEY (shuttle_id) REFERENCES shuttle(shuttle_id);

ALTER TABLE occupancy
    ADD CONSTRAINT IF NOT EXISTS fk_occupancy_shuttle
    FOREIGN KEY (shuttle_id) REFERENCES shuttle(shuttle_id);

ALTER TABLE driver_feedback
    ADD CONSTRAINT IF NOT EXISTS fk_feedback_driver
    FOREIGN KEY (driver_id) REFERENCES driver(driver_id);

ALTER TABLE alert
    ADD CONSTRAINT IF NOT EXISTS fk_alert_admin
    FOREIGN KEY (created_by) REFERENCES admin(admin_id)
    ON DELETE SET NULL;

ALTER TABLE trip_feedback_session
    ADD CONSTRAINT IF NOT EXISTS fk_session_trip
    FOREIGN KEY (trip_id) REFERENCES trip(trip_id);

ALTER TABLE trip_feedback_session
    ADD CONSTRAINT IF NOT EXISTS fk_session_shuttle
    FOREIGN KEY (shuttle_id) REFERENCES shuttle(shuttle_id);

ALTER TABLE trip_feedback_session
    ADD CONSTRAINT IF NOT EXISTS fk_session_driver
    FOREIGN KEY (driver_id) REFERENCES driver(driver_id);

ALTER TABLE driver_feedback
    ADD CONSTRAINT IF NOT EXISTS fk_feedback_session
    FOREIGN KEY (session_id)
    REFERENCES trip_feedback_session(session_id);


// ==========================================
// Check Constraints
// ==========================================

// Shuttle capacity and passenger counts

ALTER TABLE shuttle
    ADD CONSTRAINT IF NOT EXISTS chk_shuttle_capacity
    CHECK (capacity > 0);

ALTER TABLE shuttle
    ADD CONSTRAINT IF NOT EXISTS chk_shuttle_passengers
    CHECK (current_passengers >= 0
    AND current_passengers <= capacity);


// GPS coordinate validation

ALTER TABLE gps_location
    ADD CONSTRAINT IF NOT EXISTS chk_gps_latitude
    CHECK (latitude BETWEEN -90 AND 90);

ALTER TABLE gps_location
    ADD CONSTRAINT IF NOT EXISTS chk_gps_longitude
    CHECK (longitude BETWEEN -180 AND 180);


// Occupancy validation

ALTER TABLE occupancy
    ADD CONSTRAINT IF NOT EXISTS chk_occupancy_boarding
    CHECK (boarding_count >= 0);

ALTER TABLE occupancy
    ADD CONSTRAINT IF NOT EXISTS chk_occupancy_exiting
    CHECK (exiting_count >= 0);

ALTER TABLE occupancy
    ADD CONSTRAINT IF NOT EXISTS chk_occupancy_passengers
    CHECK (passenger_count >= 0);


// Driver feedback validation

ALTER TABLE driver_feedback
    ADD CONSTRAINT IF NOT EXISTS chk_feedback_rating
    CHECK (rating BETWEEN 1 AND 5);


// Feedback session expiration

ALTER TABLE trip_feedback_session
    ADD CONSTRAINT IF NOT EXISTS chk_session_expiration
    CHECK (expires_at > completed_at);


// Alert validation

ALTER TABLE alert
    ADD CONSTRAINT IF NOT EXISTS chk_alert_title
    CHECK (LENGTH(TRIM(title)) > 0);

ALTER TABLE alert
    ADD CONSTRAINT IF NOT EXISTS chk_alert_message
    CHECK (LENGTH(TRIM(message)) > 0);

ALTER TABLE alert
    ADD CONSTRAINT IF NOT EXISTS chk_alert_type
    CHECK (alert_type IN (
    'INFO',
    'DELAY',
    'CANCELLATION',
    'EMERGENCY'
    ));
