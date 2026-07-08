-- ==============================================
-- indexes for hotel_bookings
-- ==============================================
CREATE INDEX idx_hotel_bookings_org_id
ON hotel_bookings(org_id);
CREATE INDEX idx_hotel_bookings_city
ON hotel_bookings(city);
CREATE INDEX idx_hotel_bookings_checkin_date
ON hotel_bookings(checkin_date);
CREATE INDEX idx_hotel_bookings_status
ON hotel_bookings(status);

-- =============================================
-- index for booking_events
-- =============================================

CREATE INDEX idx_booking_events_booking_id
ON booking_events(booking_id);
CREATE INDEX idx_booking_events_event_type
ON booking_events(event_type);