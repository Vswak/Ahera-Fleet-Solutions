-- ===========================================
-- Ahera Fleet Solutions
-- Module: System Settings
-- File: 05_system_settings.sql
-- ===========================================

CREATE TABLE system_settings (

    setting_id SERIAL PRIMARY KEY,

    setting_key TEXT UNIQUE NOT NULL,

    setting_value TEXT NOT NULL,

    data_type TEXT NOT NULL
    CHECK (
        data_type IN (
            'String',
            'Integer',
            'Decimal',
            'Boolean',
            'Email',
            'Phone'
        )
    ),

    category TEXT NOT NULL
    CHECK (
        category IN (
            'General',
            'Finance',
            'Booking',
            'Notifications',
            'Support',
            'Security'
        )
    ),

    description TEXT,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);
/*INSERT INTO system_settings
(setting_key, setting_value, data_type, category, description)

VALUES

-- ==========================
-- GENERAL
-- ==========================

(
'Company Name',
'Ahera Fleet Solutions',
'String',
'General',
'Application name'
),

(
'System Currency',
'KES',
'String',
'General',
'Default currency'
),

(
'Country',
'Kenya',
'String',
'General',
'Primary operating country'
),

(
'Timezone',
'Africa/Nairobi',
'String',
'General',
'Default timezone'
),

(
'Support Email',
'support@ahera.co.ke',
'Email',
'Support',
'Customer support email'
),

(
'Support Phone',
'+254700000000',
'Phone',
'Support',
'Customer support phone'
),

-- ==========================
-- FINANCE
-- ==========================

(
'Platform Commission',
'10',
'Decimal',
'Finance',
'Platform commission percentage'
),

(
'VAT Percentage',
'16',
'Decimal',
'Finance',
'VAT percentage'
),

(
'Minimum Withdrawal Amount',
'1000',
'Decimal',
'Finance',
'Minimum fleet wallet withdrawal'
),

(
'Default Subscription Plan',
'Free',
'String',
'Finance',
'Default plan for new fleets'
),

-- ==========================
-- BOOKING
-- ==========================

(
'Maximum Booking Radius',
'50',
'Integer',
'Booking',
'Maximum booking radius in KM'
),

(
'Booking Cancellation Window',
'10',
'Integer',
'Booking',
'Minutes before cancellation charges apply'
),

(
'Driver Acceptance Time',
'60',
'Integer',
'Booking',
'Seconds allowed for driver to accept booking'
),

-- ==========================
-- NOTIFICATIONS
-- ==========================

(
'Email Notifications',
'TRUE',
'Boolean',
'Notifications',
'Enable email notifications'
),

(
'SMS Notifications',
'TRUE',
'Boolean',
'Notifications',
'Enable SMS notifications'
),

(
'Push Notifications',
'TRUE',
'Boolean',
'Notifications',
'Enable mobile push notifications'
),

-- ==========================
-- SECURITY
-- ==========================

(
'Password Minimum Length',
'8',
'Integer',
'Security',
'Minimum password length'
),

(
'Maximum Login Attempts',
'5',
'Integer',
'Security',
'Maximum failed login attempts'
),

(
'Account Lock Duration',
'30',
'Integer',
'Security',
'Minutes before locked account is released'

);*/

CREATE TABLE system_setting_history (

    history_id SERIAL PRIMARY KEY,

    setting_id INTEGER NOT NULL,

    old_value TEXT,

    new_value TEXT NOT NULL,

    changed_by INTEGER,

    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (setting_id)
        REFERENCES system_settings(setting_id)
        ON DELETE CASCADE,

    FOREIGN KEY (changed_by)
        REFERENCES users(user_id)
        ON DELETE SET NULL

);