-- ===========================================
-- Ahera Fleet Solutions
-- Database Schema
-- Part 1
-- ===========================================

CREATE TABLE users (

    user_id SERIAL PRIMARY KEY,

    full_name TEXT NOT NULL,

    email TEXT UNIQUE NOT NULL,

    phone_number TEXT UNIQUE,

    password_hash TEXT NOT NULL,

    must_change_password BOOLEAN DEFAULT FALSE,

    role TEXT NOT NULL
    CHECK (
        role IN (
            'Super Admin',
            'Fleet Owner',
            'Driver',
            'Customer'
        )
    ),

    status TEXT DEFAULT 'Active'
    CHECK (
        status IN (
            'Active',
            'Inactive',
            'Suspended',
            'Pending Verification'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

--------------------------------------------------------

CREATE TABLE fleets (

    fleet_id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL UNIQUE,

    business_name TEXT NOT NULL,

    fleet_type TEXT NOT NULL
    CHECK (
        fleet_type IN (
            'Company',
            'Individual'
        )
    ),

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
    CHECK (
        subscription_plan IN (
            'Free',
            'Standard',
            'Premium'
        )
    ),

    status TEXT DEFAULT 'Active'
    CHECK (
        status IN (
            'Active',
            'Suspended'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);

--------------------------------------------------------

CREATE TABLE customers (

    customer_id SERIAL PRIMARY KEY,

    user_id INTEGER NOT NULL UNIQUE,

    preferred_payment_method TEXT
    CHECK (
        preferred_payment_method IN (
            'M-Pesa',
            'Card',
            'Cash',
            'Wallet'
        )
    ),

    emergency_contact_name TEXT,

    emergency_contact_phone TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE

);

--------------------------------------------------------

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

    emergency_contact_name TEXT,

    emergency_contact_phone TEXT,

    status TEXT DEFAULT 'Active'
    CHECK (
        status IN (
            'Active',
            'Off Duty',
            'On Leave',
            'Suspended',
            'Terminated'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);

--------------------------------------------------------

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

--------------------------------------------------------

CREATE INDEX idx_fleets_user
ON fleets(user_id);

CREATE INDEX idx_customers_user
ON customers(user_id);

CREATE INDEX idx_drivers_user
ON drivers(user_id);

CREATE INDEX idx_drivers_fleet
ON drivers(fleet_id);

CREATE INDEX idx_driver_employment_driver
ON driver_employment(driver_id);

CREATE INDEX idx_driver_employment_fleet
ON driver_employment(fleet_id);

--------------------------------------------------------
-- VEHICLES
--------------------------------------------------------

CREATE TABLE vehicles (

    vehicle_id SERIAL PRIMARY KEY,

    fleet_id INTEGER NOT NULL,

    registration_number TEXT UNIQUE NOT NULL,

    vin_number TEXT UNIQUE NOT NULL,

    engine_number TEXT UNIQUE,

    make TEXT NOT NULL,

    model TEXT NOT NULL,

    manufacture_year INTEGER NOT NULL
    CHECK (
        manufacture_year >= 1990
        AND manufacture_year <= EXTRACT(YEAR FROM CURRENT_DATE) + 1
    ),

    colour TEXT NOT NULL,

    fuel_type TEXT NOT NULL
    CHECK (
        fuel_type IN (
            'Petrol',
            'Diesel',
            'Electric',
            'Hybrid'
        )
    ),

    transmission TEXT NOT NULL
    CHECK (
        transmission IN (
            'Manual',
            'Automatic'
        )
    ),

    seating_capacity INTEGER NOT NULL
    CHECK (
        seating_capacity > 0
    ),

    vehicle_category TEXT NOT NULL
    CHECK (
        vehicle_category IN (
            'Economy',
            'Standard',
            'Executive',
            'SUV',
            'Van',
            'Luxury'
        )
    ),

    gps_installed BOOLEAN DEFAULT FALSE,

    status TEXT DEFAULT 'Active'
    CHECK (
        status IN (
            'Active',
            'Maintenance',
            'Inactive',
            'Retired'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- VEHICLE DOCUMENTS
--------------------------------------------------------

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

    document_status TEXT DEFAULT 'Valid'
    CHECK (
        document_status IN (
            'Valid',
            'Expiring Soon',
            'Expired'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- VEHICLE ASSIGNMENTS
--------------------------------------------------------

CREATE TABLE vehicle_assignments (

    assignment_id SERIAL PRIMARY KEY,

    vehicle_id INTEGER NOT NULL,

    driver_id INTEGER NOT NULL,

    assigned_by INTEGER NOT NULL,

    assignment_date DATE NOT NULL,

    return_date DATE,

    assignment_status TEXT DEFAULT 'Active'
    CHECK (
        assignment_status IN (
            'Active',
            'Completed',
            'Cancelled'
        )
    ),

    notes TEXT,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
        ON DELETE CASCADE,

    FOREIGN KEY (driver_id)
        REFERENCES drivers(driver_id)
        ON DELETE CASCADE,

    FOREIGN KEY (assigned_by)
        REFERENCES users(user_id)
        ON DELETE SET NULL

);

--------------------------------------------------------
-- VEHICLE MAINTENANCE
--------------------------------------------------------

CREATE TABLE vehicle_maintenance (

    maintenance_id SERIAL PRIMARY KEY,

    vehicle_id INTEGER NOT NULL,

    maintenance_type TEXT NOT NULL
    CHECK (
        maintenance_type IN (
            'Routine Service',
            'Oil Change',
            'Tyre Replacement',
            'Brake Service',
            'Engine Repair',
            'Accident Repair',
            'Inspection',
            'Other'
        )
    ),

    description TEXT,

    service_provider TEXT,

    maintenance_date DATE NOT NULL,

    next_service_date DATE,

    mileage INTEGER,

    cost DECIMAL(12,2) DEFAULT 0,

    maintenance_status TEXT DEFAULT 'Completed'
    CHECK (
        maintenance_status IN (
            'Scheduled',
            'In Progress',
            'Completed',
            'Cancelled'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- VEHICLE INSPECTIONS
--------------------------------------------------------

CREATE TABLE vehicle_inspections (

    inspection_id SERIAL PRIMARY KEY,

    vehicle_id INTEGER NOT NULL,

    inspection_type TEXT NOT NULL
    CHECK (
        inspection_type IN (
            'Daily',
            'Weekly',
            'Monthly',
            'Annual',
            'Government'
        )
    ),

    inspection_date DATE NOT NULL,

    inspector_name TEXT NOT NULL,

    result TEXT NOT NULL
    CHECK (
        result IN (
            'Passed',
            'Failed'
        )
    ),

    remarks TEXT,

    next_inspection_date DATE,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- VEHICLE LOCATIONS
--------------------------------------------------------

CREATE TABLE vehicle_locations (

    location_id SERIAL PRIMARY KEY,

    vehicle_id INTEGER NOT NULL,

    latitude DECIMAL(10,8) NOT NULL,

    longitude DECIMAL(11,8) NOT NULL,

    speed DECIMAL(6,2),

    heading DECIMAL(6,2),

    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles(vehicle_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- INDEXES
--------------------------------------------------------

CREATE INDEX idx_vehicles_fleet
ON vehicles(fleet_id);

CREATE INDEX idx_vehicle_assignments_vehicle
ON vehicle_assignments(vehicle_id);

CREATE INDEX idx_vehicle_assignments_driver
ON vehicle_assignments(driver_id);

CREATE INDEX idx_vehicle_maintenance_vehicle
ON vehicle_maintenance(vehicle_id);

CREATE INDEX idx_vehicle_inspections_vehicle
ON vehicle_inspections(vehicle_id);

CREATE INDEX idx_vehicle_locations_vehicle
ON vehicle_locations(vehicle_id);

CREATE INDEX idx_vehicle_locations_time
ON vehicle_locations(recorded_at);

--------------------------------------------------------
-- BOOKINGS
--------------------------------------------------------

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

    vehicle_category TEXT NOT NULL
    CHECK (
        vehicle_category IN (
            'Economy',
            'Standard',
            'Executive',
            'SUV',
            'Van',
            'Luxury'
        )
    ),

    estimated_distance DECIMAL(8,2),

    estimated_fare DECIMAL(12,2),

    booking_status TEXT DEFAULT 'Pending'
    CHECK (
        booking_status IN (
            'Pending',
            'Accepted',
            'Driver Assigned',
            'Driver Arriving',
            'Passenger Picked Up',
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

--------------------------------------------------------
-- TRIPS
--------------------------------------------------------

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

--------------------------------------------------------
-- TRIP STOPS
--------------------------------------------------------

CREATE TABLE trip_stops (

    stop_id SERIAL PRIMARY KEY,

    trip_id INTEGER NOT NULL,

    stop_order INTEGER NOT NULL,

    stop_name TEXT,

    latitude DECIMAL(10,8),

    longitude DECIMAL(11,8),

    arrival_time TIMESTAMP,

    departure_time TIMESTAMP,

    UNIQUE (trip_id, stop_order),

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- TRIP LOCATIONS
--------------------------------------------------------

CREATE TABLE trip_locations (

    trip_location_id SERIAL PRIMARY KEY,

    trip_id INTEGER NOT NULL,

    latitude DECIMAL(10,8) NOT NULL,

    longitude DECIMAL(11,8) NOT NULL,

    speed DECIMAL(6,2),

    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (trip_id)
        REFERENCES trips(trip_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- FLEET REVIEWS
--------------------------------------------------------

CREATE TABLE fleet_reviews (

    fleet_review_id SERIAL PRIMARY KEY,

    review_code TEXT UNIQUE NOT NULL,

    fleet_id INTEGER NOT NULL,

    customer_id INTEGER NOT NULL,

    booking_id INTEGER NOT NULL UNIQUE,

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

--------------------------------------------------------
-- DRIVER REVIEWS
--------------------------------------------------------

CREATE TABLE driver_reviews (

    driver_review_id SERIAL PRIMARY KEY,

    review_code TEXT UNIQUE NOT NULL,

    driver_id INTEGER NOT NULL,

    customer_id INTEGER NOT NULL,

    booking_id INTEGER NOT NULL UNIQUE,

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

--------------------------------------------------------
-- INDEXES
--------------------------------------------------------

CREATE INDEX idx_bookings_customer
ON bookings(customer_id);

CREATE INDEX idx_bookings_fleet
ON bookings(fleet_id);

CREATE INDEX idx_bookings_driver
ON bookings(driver_id);

CREATE INDEX idx_bookings_vehicle
ON bookings(vehicle_id);

CREATE INDEX idx_bookings_status
ON bookings(booking_status);

CREATE INDEX idx_trips_booking
ON trips(booking_id);

CREATE INDEX idx_trips_driver
ON trips(driver_id);

CREATE INDEX idx_trips_vehicle
ON trips(vehicle_id);

CREATE INDEX idx_trip_locations_trip
ON trip_locations(trip_id);

CREATE INDEX idx_trip_locations_time
ON trip_locations(recorded_at);

CREATE INDEX idx_fleet_reviews_fleet
ON fleet_reviews(fleet_id);

CREATE INDEX idx_driver_reviews_driver
ON driver_reviews(driver_id);

--------------------------------------------------------
-- PAYROLL PERIODS
--------------------------------------------------------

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
            'Processing',
            'Closed'
        )
    ),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CHECK (end_date >= start_date)

);

--------------------------------------------------------
-- DRIVER EARNINGS
--------------------------------------------------------

CREATE TABLE driver_earnings (

    earnings_id SERIAL PRIMARY KEY,

    earnings_code TEXT UNIQUE NOT NULL,

    payroll_period_id INTEGER NOT NULL,

    employment_id INTEGER NOT NULL,

    basic_salary DECIMAL(12,2) DEFAULT 0
    CHECK (basic_salary >= 0),

    trip_commission DECIMAL(12,2) DEFAULT 0
    CHECK (trip_commission >= 0),

    performance_bonus DECIMAL(12,2) DEFAULT 0
    CHECK (performance_bonus >= 0),

    allowance DECIMAL(12,2) DEFAULT 0
    CHECK (allowance >= 0),

    deductions DECIMAL(12,2) DEFAULT 0
    CHECK (deductions >= 0),

    net_amount DECIMAL(12,2) NOT NULL
    CHECK (net_amount >= 0),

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

--------------------------------------------------------
-- SALARY PAYMENTS
--------------------------------------------------------

CREATE TABLE salary_payments (

    salary_payment_id SERIAL PRIMARY KEY,

    payment_code TEXT UNIQUE NOT NULL,

    earnings_id INTEGER NOT NULL UNIQUE,

    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    amount_paid DECIMAL(12,2) NOT NULL
    CHECK (amount_paid >= 0),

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

--------------------------------------------------------
-- PAYMENTS
--------------------------------------------------------

CREATE TABLE payments (

    payment_id SERIAL PRIMARY KEY,

    payment_code TEXT UNIQUE NOT NULL,

    trip_id INTEGER NOT NULL UNIQUE,

    customer_id INTEGER NOT NULL,

    fleet_id INTEGER NOT NULL,

    amount DECIMAL(12,2) NOT NULL
    CHECK (amount >= 0),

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

--------------------------------------------------------
-- FLEET TRANSACTIONS
--------------------------------------------------------

CREATE TABLE fleet_transactions (

    transaction_id SERIAL PRIMARY KEY,

    transaction_code TEXT UNIQUE NOT NULL,

    payment_id INTEGER NOT NULL UNIQUE,

    fleet_id INTEGER NOT NULL,

    gross_amount DECIMAL(12,2) NOT NULL
    CHECK (gross_amount >= 0),

    platform_commission DECIMAL(12,2) NOT NULL
    CHECK (platform_commission >= 0),

    net_amount DECIMAL(12,2) NOT NULL
    CHECK (net_amount >= 0),

    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (payment_id)
        REFERENCES payments(payment_id)
        ON DELETE CASCADE,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- FLEET WALLETS
--------------------------------------------------------

CREATE TABLE fleet_wallets (

    wallet_id SERIAL PRIMARY KEY,

    fleet_id INTEGER NOT NULL UNIQUE,

    current_balance DECIMAL(12,2) DEFAULT 0
    CHECK (current_balance >= 0),

    total_earnings DECIMAL(12,2) DEFAULT 0
    CHECK (total_earnings >= 0),

    total_withdrawals DECIMAL(12,2) DEFAULT 0
    CHECK (total_withdrawals >= 0),

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (fleet_id)
        REFERENCES fleets(fleet_id)
        ON DELETE CASCADE

);

--------------------------------------------------------
-- INDEXES
--------------------------------------------------------

CREATE INDEX idx_driver_earnings_period
ON driver_earnings(payroll_period_id);

CREATE INDEX idx_driver_earnings_employment
ON driver_earnings(employment_id);

CREATE INDEX idx_salary_payments_earnings
ON salary_payments(earnings_id);

CREATE INDEX idx_payments_customer
ON payments(customer_id);

CREATE INDEX idx_payments_fleet
ON payments(fleet_id);

CREATE INDEX idx_payments_trip
ON payments(trip_id);

CREATE INDEX idx_payments_status
ON payments(payment_status);

CREATE INDEX idx_fleet_transactions_fleet
ON fleet_transactions(fleet_id);

CREATE INDEX idx_fleet_wallets_fleet
ON fleet_wallets(fleet_id);