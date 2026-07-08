-- =================================
-- Seed hotel_bookings table
-- =================================
INSERT INTO hotel_bookings (
    org_id,
    hotel_id,
    city,
    checkin_date,
    checkout_date,
    amount,
    status
)
SELECT
    gen_random_uuid(),
    'HOTEL-' || ((g%10) +1),
    (
        ARRAY[
            'New York',
            'London',
            'Paris',
            'Dubai',
            'Singapore',
            'Tokyo',
            'Sydney',
            'Delhi',
            'Mumbai',
            'Bangalore'

        ]
    )[(g%10) + 1],
    CURRENT_DATE + (g%30),
    CURRENT_DATE + ((g%5) +1),
    ROUND((100 +random() *900)::numeric,2),
    (
        ARRAY[
            'CONFIRMED',
            'PENDING',
            'CANCELED',
            'COMPLETED'
        ]
    )[(g%4) +1]
    FROM generate_series(1,100) AS g;

    -- ========================================
    -- Seed booking_events table
    -- One event per booking
    -- ========================================
    INSERT INTO booking_events (
        booking_id,
        event_type,
        payload
    )
    SELECT
        id,
        'BOOKING_CREATED',
        jsonb_build_object(
            'source', 'seed_script',
            'status', status,
            'city', city
        )
    FROM hotel_bookings;