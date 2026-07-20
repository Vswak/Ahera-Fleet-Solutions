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
CREATE TABLE drivers (

    driver_id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL UNIQUE,

    fleet_id INTEGER NOT NULL,

    employee_number TEXT UNIQUE NOT NULL,

    national_id TEXT UNIQUE NOT NULL,

    licence_number TEXT UNIQUE NOT NULL,

    licence_class TEXT NOT NULL,

    licence_expiry DATE NOT NULL,

    employment_date DATE NOT NULL,

    salary_type TEXT NOT NULL
    CHECK (salary_type IN ('Weekly', 'Monthly')),

    basic_salary DECIMAL(12,2) DEFAULT 0,

    commission_percentage DECIMAL(5,2) DEFAULT 0,

    emergency_contact_name TEXT,

    emergency_contact_phone TEXT,

    status TEXT DEFAULT 'Active'
    CHECK (status IN (
        'Active',
        'On Leave',
        'Suspended',
        'Terminated'
    )),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);

CREATE TABLE vehicles (

    vehicle_id SERIAL PRIMARY KEY,

    fleet_id INTEGER NOT NULL,

    registration_number TEXT UNIQUE NOT NULL,

    vin_number TEXT UNIQUE NOT NULL,

    engine_number TEXT UNIQUE,

    make TEXT NOT NULL,

    model TEXT NOT NULL,

    manufacture_year INTEGER NOT NULL,

    colour TEXT NOT NULL,

    fuel_type TEXT NOT NULL
    CHECK (fuel_type IN (
        'Petrol',
        'Diesel',
        'Electric',
        'Hybrid'
    )),

    transmission TEXT NOT NULL
    CHECK (transmission IN (
        'Manual',
        'Automatic'
    )),

    seating_capacity INTEGER NOT NULL,

    vehicle_category TEXT NOT NULL
    CHECK (vehicle_category IN (
        'Economy',
        'Standard',
        'Executive',
        'SUV',
        'Van',
        'Luxury'
    )),

    gps_installed BOOLEAN DEFAULT FALSE,

    status TEXT DEFAULT 'Active'
    CHECK (status IN (
        'Active',
        'Maintenance',
        'Inactive',
        'Retired'
    )),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);