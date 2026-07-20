# Database Design

## Table: users

**Purpose**

Stores authentication information for every user of the platform.

**Relationships**

- One Fleet Owner → One Fleet
- One Driver → One Driver Profile
- One Customer → One Customer Profile

---

## Table: fleets

**Purpose**

Stores fleet companies and individual fleet owners.

**Relationships**

- Belongs to one Fleet Owner
- Has many Drivers
- Has many Vehicles

---

## Table: drivers

**Purpose**

Stores employment and licence information for drivers.

**Relationships**

- Belongs to one Fleet
- Has one User Account
- Can have many Vehicle Assignments over time

---

## Table: vehicles

**Purpose**

Stores permanent vehicle information.

**Relationships**

- Belongs to one Fleet
- Has many Documents
- Has many Maintenance Records
- Has many GPS Location Records
- Has many Driver Assignments

---

## Table: vehicle_documents

**Purpose**

Stores all legal and compliance documents required for a vehicle to operate on the platform.

**Relationships**

- Belongs to one Vehicle.

**Business Rules**

- Every vehicle has one active document record.
- A vehicle cannot be available for bookings if any required document has expired.
- The system will generate renewal reminders before document expiry.
- Document verification confirms that uploaded documents are valid.

---

## Table: vehicle_assignments

**Purpose**

Maintains the history of vehicle assignments to drivers.

**Relationships**

- Belongs to one Vehicle.
- Belongs to one Driver.
- Assigned by one User (Fleet Owner or Administrator).

**Business Rules**

- A vehicle can have many assignments over time.
- A driver can have many assignments over time.
- A vehicle can only have one active assignment at a time.
- A driver can only have one active vehicle assignment at a time.
- Every assignment records the assignment date, return date and assignment status.

---

## Table: vehicle_inspections

**Purpose**

Stores vehicle inspection records completed before and after driver assignments.

**Relationships**

- Belongs to one Vehicle.
- Completed by one Driver.

**Business Rules**

- Every inspection belongs to one vehicle.
- Every inspection is completed by one driver.
- Inspections are either Pre-Assignment or Post-Assignment.
- Inspection records become part of the vehicle's permanent history.
- Inspection records help identify damage, fuel levels and vehicle condition before and after use.

---

## Table: vehicle_maintenance

**Purpose**

Stores all maintenance and repair activities performed on vehicles.

**Relationships**

- Belongs to one Vehicle.

**Business Rules**

- A vehicle can have many maintenance records.
- Every maintenance record belongs to one vehicle.
- Maintenance history must be preserved permanently.
- Vehicles undergoing maintenance cannot be assigned for bookings until returned to service.
- Maintenance records are used for service scheduling and cost analysis.

---

## Table: vehicle_locations

**Purpose**

Stores GPS location history for vehicles.

**Relationships**

- Belongs to one Vehicle.

**Business Rules**

- A vehicle can have thousands of location records.
- Each GPS record stores the vehicle's location at a specific point in time.
- GPS history supports live tracking, trip reconstruction and fleet analytics.
- Vehicle locations are recorded automatically by the tracking device.
- Historical GPS data should never be overwritten.

---
## Table: bookings

**Purpose**

Stores transportation requests made by customers before they become active trips.

**Relationships**

- Belongs to one Customer.
- Belongs to one Fleet.
- May reference one Vehicle.
- May reference one Driver.
- Generates one Trip after driver acceptance.

**Business Rules**

- Every booking belongs to one customer.
- Customers may choose a vehicle category or a specific vehicle.
- Driver and vehicle assignments may occur after booking creation.
- A booking progresses through multiple statuses until completion or cancellation.
- Scheduled and instant bookings are both supported.

## Table: fleet_reviews

**Purpose**

Stores customer ratings and written reviews for fleets after completed bookings.

**Relationships**

- Belongs to one Fleet.
- Belongs to one Customer.
- Belongs to one Booking.

**Business Rules**

- Customers can only review fleets after completing a booking.
- Ratings range from 1 to 5 stars.
- Each review may include a title and comment.
- Reviews contribute to the fleet's overall reputation and customer feedback.

---

## Table: driver_reviews

**Purpose**

Stores customer ratings and written reviews for drivers after completed bookings.

**Relationships**

- Belongs to one Driver.
- Belongs to one Customer.
- Belongs to one Booking.

**Business Rules**

- Customers can only review drivers after completing a booking.
- Ratings range from 1 to 5 stars.
- Each review may include a title and comment.
- Reviews help measure driver performance and customer satisfaction.
## Table: trips

**Purpose**

Stores completed and ongoing transportation journeys that originate from customer bookings.

**Relationships**

- Belongs to one Booking.
- Belongs to one Fleet.
- Belongs to one Vehicle.
- Belongs to one Driver.
- Belongs to one Customer.

**Business Rules**

- Every trip originates from one booking.
- A booking can only create one trip.
- A trip records actual travel details including distance, duration and fare.
- Trips progress through predefined statuses until completion or cancellation.

---

## Table: trip_stops

**Purpose**

Stores intermediate destinations for trips with multiple stops.

**Relationships**

- Belongs to one Trip.

**Business Rules**

- A trip can have zero or many stops.
- Stops are stored in travel order.
- Each stop records its location and timing.

---

## Table: trip_locations

**Purpose**

Stores GPS location history captured during an active trip.

**Relationships**

- Belongs to one Trip.

**Business Rules**

- GPS points are recorded throughout the trip.
- Historical trip routes are preserved permanently.
- Trip locations support route playback, distance verification and analytics.

## Table: payments

**Purpose**

Stores payments made by customers for completed trips.

**Relationships**

- Belongs to one Trip.
- Belongs to one Customer.
- Belongs to one Fleet.

**Business Rules**

- Every completed trip should have one payment record.
- Payments support multiple payment methods.
- Payments progress through predefined statuses.
- Each payment is linked to a transaction reference where applicable.

---

## Table: fleet_transactions

**Purpose**

Stores the financial breakdown of customer payments allocated to fleets.

**Relationships**

- Belongs to one Payment.
- Belongs to one Fleet.

**Business Rules**

- Records gross payment amount.
- Calculates platform commission.
- Stores the fleet's net earnings.
- Provides an audit trail for financial reporting.

---

## Table: fleet_wallets

**Purpose**

Maintains the current financial balance and earnings summary for each fleet.

**Relationships**

- Belongs to one Fleet.

**Business Rules**

- Each fleet has one wallet.
- Wallet balances are updated after successful transactions.
- Wallets track total earnings and withdrawals.

## Table: payroll_periods

**Purpose**

Defines payroll cycles used to calculate and process driver salaries.

**Relationships**

- Referenced by multiple driver payroll records.

**Business Rules**

- Payroll periods define the start and end dates of a payroll cycle.
- Payroll periods may be weekly, bi-weekly or monthly.
- A payroll period progresses from Open to Processed and then Closed.

---

## Table: driver_payroll

**Purpose**

Stores salary calculations for individual drivers within a payroll period.

**Relationships**

- Belongs to one Payroll Period.
- Belongs to one Driver.
- Belongs to one Fleet.

**Business Rules**

- One payroll record exists per driver per payroll period.
- Net salary is calculated from earnings and deductions.
- Payroll records progress through Pending, Approved and Paid statuses.

---

## Table: salary_payments

**Purpose**

Records salary payments made to drivers.

**Relationships**

- Belongs to one Driver Payroll record.

**Business Rules**

- Each payroll record can generate one salary payment.
- Supports multiple payment methods.
- Maintains a payment audit trail.

---

## Table: payroll_adjustments

**Purpose**

Stores bonuses, allowances and deductions applied to a driver's payroll.

**Relationships**

- Belongs to one Driver Payroll record.

**Business Rules**

- Multiple adjustments may be applied to a payroll record.
- Adjustments may increase or decrease the final salary.
- Every adjustment includes a description and amount.
## Table: payroll_periods

**Purpose**

Defines payroll cycles used to calculate and process driver salaries.

**Relationships**

- Referenced by multiple driver payroll records.

**Business Rules**

- Payroll periods define the start and end dates of a payroll cycle.
- Payroll periods may be weekly, bi-weekly or monthly.
- A payroll period progresses from Open to Processed and then Closed.

---

## Table: driver_payroll

**Purpose**

Stores salary calculations for individual drivers within a payroll period.

**Relationships**

- Belongs to one Payroll Period.
- Belongs to one Driver.
- Belongs to one Fleet.

**Business Rules**

- One payroll record exists per driver per payroll period.
- Net salary is calculated from earnings and deductions.
- Payroll records progress through Pending, Approved and Paid statuses.

---

## Table: salary_payments

**Purpose**

Records salary payments made to drivers.

**Relationships**

- Belongs to one Driver Payroll record.

**Business Rules**

- Each payroll record can generate one salary payment.
- Supports multiple payment methods.
- Maintains a payment audit trail.

---

## Table: payroll_adjustments

**Purpose**

Stores bonuses, allowances and deductions applied to a driver's payroll.

**Relationships**

- Belongs to one Driver Payroll record.

**Business Rules**

- Multiple adjustments may be applied to a payroll record.
- Adjustments may increase or decrease the final salary.
- Every adjustment includes a description and amount.

