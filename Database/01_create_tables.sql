CREATE TABLE users (

    user_id SERIAL PRIMARY KEY,

    full_name TEXT NOT NULL,

    email TEXT UNIQUE NOT NULL,

    phone_number TEXT UNIQUE,

    password_hash TEXT NOT NULL,

    role TEXT NOT NULL
    CHECK (role IN (
    'Super Admin',
    'Fleet Owner',
    'Driver',
    'Customer'
)),

    status TEXT DEFAULT 'Active',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

	CREATE TABLE fleets (

    fleet_id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL UNIQUE,

    business_name TEXT NOT NULL,

    fleet_type TEXT NOT NULL
    CHECK (fleet_type IN ('Company','Individual')),

    business_registration_number TEXT,

    tax_pin TEXT,

    phone_number TEXT NOT NULL,

    email TEXT NOT NULL,

    address TEXT,

    website TEXT,

    logo_url TEXT,

    description TEXT,

    verified BOOLEAN DEFAULT FALSE,

    subscription_plan TEXT DEFAULT 'Free'
    CHECK (subscription_plan IN ('Free','Standard','Premium')),

    status TEXT DEFAULT 'Active'
    CHECK (status IN ('Active','Suspended')),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE);

