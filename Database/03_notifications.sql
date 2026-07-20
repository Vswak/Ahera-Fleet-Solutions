-- ===========================================
-- Ahera Fleet Solutions
-- Module: Notifications
-- File: 03_notifications.sql
-- ===========================================

CREATE TABLE notifications (

    notification_id SERIAL PRIMARY KEY,

    notification_code TEXT UNIQUE NOT NULL,

    user_id INTEGER NOT NULL,

    title TEXT NOT NULL,

    message TEXT NOT NULL,

    notification_type TEXT NOT NULL
    CHECK (
        notification_type IN (
            'Booking',
            'Trip',
            'Payment',
            'Vehicle',
            'Driver',
            'Subscription',
            'System',
            'Reminder'
        )
    ),

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);