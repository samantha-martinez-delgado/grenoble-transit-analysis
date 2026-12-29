DROP SCHEMA IF EXISTS raw CASCADE;
CREATE SCHEMA raw;
CREATE TABLE raw.stops (stop_id text, stop_code text, stop_name text, 
    stop_lat text, stop_lon text, zone_id text, location_type text, 
    parent_station text, wheelchair_boarding text
);
CREATE TABLE raw.routes (agency_id text, route_id text, network_id text, 
    route_short_name text, route_long_name text, route_type text, 
    route_color text, route_text_color text
);
CREATE TABLE raw.trips (route_id text, trip_id text, trip_headsign text, 
    service_id text, direction_id text, shape_id text, 
    wheelchair_accessible text, bikes_allowed text
);
CREATE TABLE raw.stop_times (trip_id text, stop_id text, 
    arrival_time text, departure_time text, stop_sequence text, 
    pickup_type text, drop_off_type text, pickup_booking_rule_id text, 
    drop_off_booking_rule_id text
);
CREATE TABLE raw.calendar (service_id text, monday text, tuesday text, 
    wednesday text, thursday text, friday text, saturday text, 
    sunday text, start_date text, end_date text
);
CREATE TABLE raw.calendar_dates (service_id text, date text, 
    exception_type text
);
CREATE TABLE raw.shapes (shape_id text, shape_pt_lat text, 
    shape_pt_lon text, shape_pt_sequence text, shape_dist_traveled text
);