# Project Decisions

This document records important architectural and business decisions made during the development of **Ahera Fleet Solutions**. It serves as a reference for understanding why specific design choices were made and ensures consistency as the platform evolves.

---

# Decision 001

## Title
Single User Authentication Table

### Decision

All users of the platform will authenticate through a single `users` table.

### Reason

- Eliminates duplicate login information.
- Provides a single authentication system.
- Simplifies role-based access control.
- Makes future expansion easier.

### Roles Supported

- Super Admin
- Fleet Owner
- Driver
- Customer

---

# Decision 002

## Title
Separate Profile Tables

### Decision

Each user role has its own profile table linked to the `users` table.

### Reason

Different user types require different information.

For example:

- Drivers require licence information.
- Fleet owners require business information.
- Customers require booking preferences.

This keeps the database normalized and easy to maintain.

---

# Decision 003

## Title
Fleet Registration

### Decision

Both registered companies and individual fleet owners can register on the platform.

### Reason

The platform is designed to support:

- Established taxi companies.
- Small transport businesses.
- Individual investors who own multiple vehicles.

This expands the target market and encourages entrepreneurship.

---

# Decision 004

## Title
Minimum Fleet Size

### Decision

A fleet must have at least **two vehicles** before it becomes available to customers for bookings.

### Reason

- Encourages reliable service.
- Reduces the risk of unavailable vehicles.
- Ensures customers have alternative vehicles within a fleet.

Fleet owners may register before reaching two vehicles, but bookings remain disabled until the requirement is met.

---

# Decision 005

## Title
Driver Employment Model

### Decision

Drivers are permanently employed by a single fleet.

### Reason

- Supports stable employment.
- Simplifies payroll.
- Simplifies reporting.
- Simplifies leave management.
- Reflects the business vision of the platform.

Drivers changing employers will receive a new employment assignment rather than belonging to multiple fleets simultaneously.

---

# Decision 006

## Title
Vehicle Ownership

### Decision

Every vehicle belongs to exactly one fleet.

### Reason

- Simplifies ownership.
- Prevents ownership conflicts.
- Makes reporting easier.
- Improves fleet accountability.

---

# Decision 007

## Title
Vehicle Assignment History

### Decision

Drivers are assigned to vehicles through a dedicated `vehicle_assignments` table.

### Reason

Drivers may change vehicles over time.

Maintaining assignment history enables:

- Driver history.
- Vehicle history.
- Accident investigations.
- Historical reporting.
- Performance tracking.

---

# Decision 008

## Title
Vehicle Compliance

### Decision

Vehicles must have valid operational documents before becoming available for bookings.

### Required Documents

- Insurance
- Inspection Certificate
- Road Licence
- Logbook
- PSV Licence (where applicable)

### Reason

- Improve passenger safety.
- Maintain legal compliance.
- Increase customer confidence.
- Support professional fleet management.

---

# Decision 009

## Title
Separate Vehicle Modules

### Decision

Vehicle information is divided into multiple specialized tables.

### Tables

- vehicles
- vehicle_documents
- vehicle_assignments
- vehicle_inspections
- vehicle_maintenance
- vehicle_locations

### Reason

Each table has one clear responsibility.

Benefits include:

- Better scalability.
- Easier maintenance.
- Cleaner database structure.
- Simpler future development.

---

# Decision 010

## Title
GPS History

### Decision

Vehicle GPS data is stored as historical records instead of only the latest location.

### Reason

Supports:

- Live tracking.
- Route playback.
- Distance calculations.
- Driver behaviour analysis.
- Fleet analytics.
- Geofencing.

Historical data provides significantly greater business value than storing only the latest position.

---

# Decision 011

## Title
Business Codes

### Decision

Major entities will use human-readable business codes in addition to database IDs.

### Examples

- FLT-0001
- DRV-0001
- VH-0001
- CUS-0001
- BK-0001
- TRP-0001
- PAY-0001

### Reason

- Easier for users to reference.
- Improves reports.
- Improves invoices.
- More professional appearance.
- Avoids exposing internal database IDs.

---

# Decision 012

## Title
Vehicle Inspections

### Decision

Drivers must complete vehicle inspections before and after vehicle assignments.

### Reason

- Protects fleet owners.
- Protects drivers.
- Records vehicle condition.
- Tracks fuel levels.
- Tracks odometer readings.
- Provides evidence in case of disputes or damage.

---

# Decision 013

## Title
Maintenance History

### Decision

Every maintenance activity is permanently recorded.

### Reason

Supports:

- Maintenance scheduling.
- Cost tracking.
- Vehicle health monitoring.
- Fleet reporting.
- Service history.

---

# Decision 014

## Title
Platform Architecture

### Decision

Ahera Fleet Solutions is designed as a multi-tenant Software as a Service (SaaS) platform.

### Reason

Each fleet manages:

- Its own vehicles.
- Its own drivers.
- Its own customers.
- Its own reports.
- Its own operations.

Fleet data remains isolated while all fleets operate within a single platform.

---

# Decision 015

## Title
Development Approach

### Decision

The system will be developed module by module.

### Module Order

1. Authentication
2. Fleet Management
3. Vehicle Management
4. Customer Management
5. Booking Management
6. Trip Management
7. Payments
8. Reporting
9. Notifications
10. GPS & Analytics

### Reason

Building complete modules before moving to the next improves understanding, simplifies testing and results in a more maintainable system.