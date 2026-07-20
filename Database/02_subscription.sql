-- ===========================================
-- Ahera Fleet Solutions
-- Module: Fleet Subscriptions
-- File: 02_subscriptions.sql
-- ===========================================


CREATE TABLE subscription_plans (

    plan_id SERIAL PRIMARY KEY,

    plan_code TEXT UNIQUE NOT NULL,

    plan_name TEXT NOT NULL UNIQUE,

    description TEXT,

    monthly_price DECIMAL(12,2) NOT NULL,

    yearly_price DECIMAL(12,2),

    max_vehicles INTEGER,

    max_drivers INTEGER,

    priority_support BOOLEAN DEFAULT FALSE,

    analytics_enabled BOOLEAN DEFAULT FALSE,

    payroll_enabled BOOLEAN DEFAULT FALSE,

    status TEXT DEFAULT 'Active'
    CHECK (
        status IN ('Active','Inactive')
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);



CREATE TABLE fleet_subscriptions (

    subscription_id SERIAL PRIMARY KEY,

    subscription_code TEXT UNIQUE NOT NULL,

    fleet_id INTEGER NOT NULL,

    plan_id INTEGER NOT NULL,

    start_date DATE NOT NULL,

    end_date DATE,

    auto_renew BOOLEAN DEFAULT TRUE,

    subscription_status TEXT DEFAULT 'Active'
    CHECK (
        subscription_status IN (
            'Active',
            'Expired',
            'Cancelled',
            'Suspended'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE,

    FOREIGN KEY (plan_id)
        REFERENCES subscription_plans(plan_id)
        ON DELETE CASCADE

);



CREATE TABLE subscription_payments (

    subscription_payment_id SERIAL PRIMARY KEY,

    payment_code TEXT UNIQUE NOT NULL,

    subscription_id INTEGER NOT NULL,

    amount DECIMAL(12,2) NOT NULL,

    payment_method TEXT NOT NULL
    CHECK (
        payment_method IN (
            'M-Pesa',
            'Card',
            'Bank Transfer'
        )
    ),

    transaction_reference TEXT UNIQUE,

    payment_status TEXT DEFAULT 'Pending'
    CHECK (
        payment_status IN (
            'Pending',
            'Successful',
            'Failed',
            'Refunded'
        )
    ),

    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (subscription_id)
        REFERENCES fleet_subscriptions(subscription_id)
        ON DELETE CASCADE

);