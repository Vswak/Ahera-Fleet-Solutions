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