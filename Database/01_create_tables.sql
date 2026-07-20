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

CREATE TABLE vehicle_documents (

    document_id SERIAL PRIMARY KEY,

    vehicle_id INTEGER NOT NULL UNIQUE,

    insurance_company TEXT NOT NULL,

    insurance_policy_number TEXT NOT NULL,

    insurance_expiry DATE NOT NULL,

    inspection_certificate_number TEXT NOT NULL,

    inspection_expiry DATE NOT NULL,

    road_licence_number TEXT NOT NULL,

    road_licence_expiry DATE NOT NULL,

    psv_licence_number TEXT,

    psv_licence_expiry DATE,

    logbook_number TEXT NOT NULL,

    verified BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

	document_status TEXT DEFAULT 'Valid'
     CHECK (
     document_status IN (
        'Valid',
        'Expiring Soon',
        'Expired'
     ))
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
        ON DELETE CASCADE

);
CREATE TABLE bookings (

    booking_id SERIAL PRIMARY KEY,

    booking_code TEXT UNIQUE NOT NULL,

    customer_id INTEGER NOT NULL,

    fleet_id INTEGER NOT NULL,

    vehicle_id INTEGER,

    driver_id INTEGER,

    pickup_location TEXT NOT NULL,

    destination TEXT NOT NULL,

    pickup_latitude DECIMAL(10,8),

    pickup_longitude DECIMAL(11,8),

    destination_latitude DECIMAL(10,8),

    destination_longitude DECIMAL(11,8),

    booking_type TEXT DEFAULT 'Instant'
    CHECK (
        booking_type IN (
            'Instant',
            'Scheduled'
        )
    ),

    scheduled_pickup_time TIMESTAMP,

    vehicle_category TEXT,

    estimated_distance DECIMAL(8,2),

    estimated_fare DECIMAL(12,2),

    booking_status TEXT DEFAULT 'Pending'
    CHECK (
        booking_status IN (
            'Pending',
            'Accepted',
            'Driver Assigned',
            'Driver Arriving',
            'In Progress',
            'Completed',
            'Cancelled',
            'Rejected',
            'Expired'
        )
    ),

    special_instructions TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE,

    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
        ON DELETE SET NULL,

    FOREIGN KEY (driver_id)
        REFERENCES drivers(driver_id)
        ON DELETE SET NULL

);
CREATE TABLE fleet_reviews (

    fleet_review_id SERIAL PRIMARY KEY,

    review_code TEXT UNIQUE NOT NULL,

    fleet_id INTEGER NOT NULL,

    customer_id INTEGER NOT NULL,

    booking_id INTEGER NOT NULL,

    rating INTEGER NOT NULL
    CHECK (
        rating BETWEEN 1 AND 5
    ),

    review_title TEXT,

    review_comment TEXT,

    would_recommend BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE,

    FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
        ON DELETE CASCADE

);
CREATE TABLE driver_reviews (

    driver_review_id SERIAL PRIMARY KEY,

    review_code TEXT UNIQUE NOT NULL,

    driver_id INTEGER NOT NULL,

    customer_id INTEGER NOT NULL,

    booking_id INTEGER NOT NULL,

    rating INTEGER NOT NULL
    CHECK (
        rating BETWEEN 1 AND 5
    ),

    review_title TEXT,

    review_comment TEXT,

    would_recommend BOOLEAN DEFAULT TRUE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (driver_id)
        REFERENCES drivers(driver_id)
        ON DELETE CASCADE,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE,

    FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
        ON DELETE CASCADE

);

CREATE TABLE trips (

    trip_id SERIAL PRIMARY KEY,

    trip_code TEXT UNIQUE NOT NULL,

    booking_id INTEGER NOT NULL UNIQUE,

    fleet_id INTEGER NOT NULL,

    vehicle_id INTEGER NOT NULL,

    driver_id INTEGER NOT NULL,

    customer_id INTEGER NOT NULL,

    trip_status TEXT DEFAULT 'Waiting'
    CHECK (
        trip_status IN (
            'Waiting',
            'Driver En Route',
            'Passenger Picked Up',
            'In Progress',
            'Completed',
            'Cancelled'
        )
    ),

    trip_start_time TIMESTAMP,

    trip_end_time TIMESTAMP,

    actual_pickup_latitude DECIMAL(10,8),

    actual_pickup_longitude DECIMAL(11,8),

    actual_destination_latitude DECIMAL(10,8),

    actual_destination_longitude DECIMAL(11,8),

    actual_distance DECIMAL(10,2),

    actual_duration_minutes INTEGER,

    actual_fare DECIMAL(12,2),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
        ON DELETE CASCADE,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE,

    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
        ON DELETE CASCADE,

    FOREIGN KEY (driver_id)
        REFERENCES drivers(driver_id)
        ON DELETE CASCADE,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE

);
CREATE TABLE trip_stops (

    stop_id SERIAL PRIMARY KEY,

    trip_id INTEGER NOT NULL,

    stop_order INTEGER NOT NULL,

    stop_name TEXT,

    latitude DECIMAL(10,8),

    longitude DECIMAL(11,8),

    arrival_time TIMESTAMP,

    departure_time TIMESTAMP,

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id)
        ON DELETE CASCADE

);
CREATE TABLE trip_locations (

    trip_location_id SERIAL PRIMARY KEY,

    trip_id INTEGER NOT NULL,

    latitude DECIMAL(10,8) NOT NULL,

    longitude DECIMAL(11,8) NOT NULL,

    speed DECIMAL(5,2),

    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id)
        ON DELETE CASCADE

);
CREATE TABLE payments (

    payment_id SERIAL PRIMARY KEY,

    payment_code TEXT UNIQUE NOT NULL,

    trip_id INTEGER NOT NULL UNIQUE,

    customer_id INTEGER NOT NULL,

    fleet_id INTEGER NOT NULL,

    amount DECIMAL(12,2) NOT NULL,

    payment_method TEXT NOT NULL
    CHECK (
        payment_method IN (
            'M-Pesa',
            'Card',
            'Cash',
            'Wallet'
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

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id)
        ON DELETE CASCADE,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE CASCADE,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);

CREATE TABLE fleet_transactions (

    transaction_id SERIAL PRIMARY KEY,

    transaction_code TEXT UNIQUE NOT NULL,

    payment_id INTEGER NOT NULL,

    fleet_id INTEGER NOT NULL,

    gross_amount DECIMAL(12,2) NOT NULL,

    platform_commission DECIMAL(12,2) NOT NULL,

    net_amount DECIMAL(12,2) NOT NULL,

    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (payment_id)
        REFERENCES payments(payment_id)
        ON DELETE CASCADE,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);

CREATE TABLE fleet_wallets (

    wallet_id SERIAL PRIMARY KEY,

    fleet_id INTEGER NOT NULL UNIQUE,

    current_balance DECIMAL(12,2) DEFAULT 0,

    total_earnings DECIMAL(12,2) DEFAULT 0,

    total_withdrawals DECIMAL(12,2) DEFAULT 0,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);

CREATE TABLE payroll_periods (

    payroll_period_id SERIAL PRIMARY KEY,

    period_code TEXT UNIQUE NOT NULL,

    period_name TEXT NOT NULL,

    start_date DATE NOT NULL,

    end_date DATE NOT NULL,

    payment_frequency TEXT NOT NULL
    CHECK (
        payment_frequency IN (
            'Weekly',
            'Bi-Weekly',
            'Monthly'
        )
    ),

    status TEXT DEFAULT 'Open'
    CHECK (
        status IN (
            'Open',
            'Processed',
            'Closed'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE driver_earnings (

    earnings_id SERIAL PRIMARY KEY,

    earnings_code TEXT UNIQUE NOT NULL,

    payroll_period_id INTEGER NOT NULL,

    employment_id INTEGER NOT NULL,

    basic_salary DECIMAL(12,2) DEFAULT 0,

    trip_commission DECIMAL(12,2) DEFAULT 0,

    performance_bonus DECIMAL(12,2) DEFAULT 0,

    allowance DECIMAL(12,2) DEFAULT 0,

    deductions DECIMAL(12,2) DEFAULT 0,

    net_amount DECIMAL(12,2) NOT NULL,

    approval_status TEXT DEFAULT 'Pending'
    CHECK (
        approval_status IN (
            'Pending',
            'Approved',
            'Rejected',
            'Paid'
        )
    ),

    remarks TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (payroll_period_id)
        REFERENCES payroll_periods(payroll_period_id)
        ON DELETE CASCADE,

    FOREIGN KEY (employment_id)
        REFERENCES driver_employment(employment_id)
        ON DELETE CASCADE

);
CREATE TABLE salary_payments (

    salary_payment_id SERIAL PRIMARY KEY,

    payment_code TEXT UNIQUE NOT NULL,

    earnings_id INTEGER NOT NULL UNIQUE,

    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    amount_paid DECIMAL(12,2) NOT NULL,

    payment_method TEXT NOT NULL
    CHECK (
        payment_method IN (
            'Bank Transfer',
            'M-Pesa',
            'Cash'
        )
    ),

    transaction_reference TEXT UNIQUE,

    payment_status TEXT DEFAULT 'Pending'
    CHECK (
        payment_status IN (
            'Pending',
            'Successful',
            'Failed',
            'Reversed'
        )
    ),

    FOREIGN KEY (earnings_id)
        REFERENCES driver_earnings(earnings_id)
        ON DELETE CASCADE

);

CREATE TABLE driver_employment (

    employment_id SERIAL PRIMARY KEY,

    employment_code TEXT UNIQUE NOT NULL,

    driver_id INTEGER NOT NULL,

    fleet_id INTEGER NOT NULL,

    employment_type TEXT NOT NULL
    CHECK (
        employment_type IN (
            'Full-Time',
            'Part-Time',
            'Contract'
        )
    ),

    employment_status TEXT DEFAULT 'Active'
    CHECK (
        employment_status IN (
            'Active',
            'Suspended',
            'Resigned',
            'Terminated'
        )
    ),

    hire_date DATE NOT NULL,

    termination_date DATE,

    notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (driver_id)
        REFERENCES drivers(driver_id)
        ON DELETE CASCADE,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);
