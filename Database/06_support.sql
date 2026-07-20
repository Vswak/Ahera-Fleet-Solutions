-- ===========================================
-- Ahera Fleet Solutions
-- Module: Support
-- File: 06_support.sql
-- ===========================================

CREATE TABLE support_tickets (

    ticket_id SERIAL PRIMARY KEY,

    ticket_code TEXT UNIQUE NOT NULL,

    user_id INTEGER NOT NULL,

    subject TEXT NOT NULL,

    category TEXT NOT NULL
    CHECK (
        category IN (
            'Booking',
            'Driver',
            'Vehicle',
            'Payment',
            'Subscription',
            'Technical',
            'Other'
        )
    ),

    priority TEXT DEFAULT 'Medium'
    CHECK (
        priority IN (
            'Low',
            'Medium',
            'High',
            'Urgent'
        )
    ),

    status TEXT DEFAULT 'Open'
    CHECK (
        status IN (
            'Open',
            'In Progress',
            'Resolved',
            'Closed'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);



CREATE TABLE ticket_messages (

    message_id SERIAL PRIMARY KEY,

    ticket_id INTEGER NOT NULL,

    sender_id INTEGER NOT NULL,

    message TEXT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (ticket_id)
        REFERENCES support_tickets(ticket_id)
        ON DELETE CASCADE,

    FOREIGN KEY (sender_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);
