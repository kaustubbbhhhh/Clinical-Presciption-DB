<![CDATA[<div align="center">

# CLINIC MEDICINE PRESCRIPTION SYSTEM

### A Database Management System Project

---

**Subject:** Database Management Systems (DBMS)

**Project Title:** Clinic Medicine Prescription System with Role-Based Access Control

**Date:** April 2026

---

</div>

---

## Table of Contents

1. [Introduction](#1-introduction)
2. [Objective](#2-objective)
3. [System Description](#3-system-description)
4. [ER Diagram](#4-er-diagram)
5. [Relational Schema](#5-relational-schema)
6. [Normalization](#6-normalization)
7. [SQL Implementation](#7-sql-implementation)
8. [Sample Data](#8-sample-data)
9. [SQL Queries](#9-sql-queries)
10. [Conclusion](#10-conclusion)

---

## 1. Introduction

The **Clinic Medicine Prescription System** is a database-driven application designed to manage the day-to-day operations of a medical clinic. It digitizes the process of patient registration, appointment scheduling, prescription management, and medicine dispensing. The system stores sensitive patient information such as medical history, allergies, and Aadhaar numbers, making data security and access control essential components. A role-based access mechanism ensures that only authorized users — Administrators, Doctors, and Pharmacists — can access specific data. Every access to sensitive records is logged for audit purposes, ensuring accountability and compliance with data protection standards.

---

## 2. Objective

The primary objectives of this project are:

1. To design and implement a normalized relational database for a clinic prescription system.
2. To manage patient records, doctor information, appointments, prescriptions, and medicines efficiently.
3. To implement **role-based access control (RBAC)** for three user roles: ADMIN, DOCTOR, and PHARMACIST.
4. To protect **sensitive patient data** (medical history, allergies, Aadhaar number) through access logging.
5. To demonstrate ER modeling, relational schema design, normalization (up to 3NF), and SQL implementation.
6. To provide useful SQL queries for reporting and data retrieval.

---

## 3. System Description

### 3.1 System Overview

The system consists of the following functional modules:

| Module | Description |
|---|---|
| **Patient Management** | Register and manage patient records including sensitive medical data |
| **Doctor Management** | Maintain doctor profiles with specialization and license information |
| **Appointment Scheduling** | Schedule, track, and manage patient-doctor appointments |
| **Prescription Management** | Generate prescriptions linked to appointments |
| **Medicine Catalog** | Maintain a catalog of available medicines with pricing |
| **User Access Control** | Role-based authentication and authorization |
| **Audit Logging** | Track all access to sensitive patient data |

### 3.2 Sensitive Attributes

The following attributes are classified as **sensitive** and require special access controls:

| Table | Attribute | Sensitivity Reason |
|---|---|---|
| PATIENT | `aadhaar_no` | Government-issued unique identity number |
| PATIENT | `medical_history` | Confidential medical records |
| PATIENT | `allergies` | Critical health information |

### 3.3 Role-Based Access Control (RBAC)

| Role | Permissions |
|---|---|
| **ADMIN** | Full access to all tables; manage user accounts; view audit logs |
| **DOCTOR** | View/edit own patients' records; create prescriptions; view medical history |
| **PHARMACIST** | View prescriptions; view medicine catalog; cannot access medical history directly |

Every access to sensitive patient data is recorded in the `ACCESS_LOG` table with the user identity, action performed, timestamp, and IP address.

---

## 4. ER Diagram

### 4.1 ER Diagram (Visual)

![ER Diagram for Clinic Medicine Prescription System](diagrams/er_diagram.png)

### 4.2 Entities and Attributes

#### Entity: PATIENT
| Attribute | Type | Key |
|---|---|---|
| **patient_id** | INT | Primary Key |
| first_name | VARCHAR(50) | — |
| last_name | VARCHAR(50) | — |
| date_of_birth | DATE | — |
| gender | ENUM | — |
| phone | VARCHAR(15) | — |
| email | VARCHAR(100) | Candidate Key |
| aadhaar_no | CHAR(12) | Candidate Key *(Sensitive)* |
| medical_history | TEXT | — *(Sensitive)* |
| allergies | TEXT | — *(Sensitive)* |
| address | VARCHAR(255) | — |
| created_at | DATETIME | — |

- **Primary Key:** `patient_id`
- **Candidate Keys:** `{patient_id}`, `{aadhaar_no}`, `{email}`
- **Super Keys:** `{patient_id}`, `{aadhaar_no}`, `{email}`, `{patient_id, aadhaar_no}`, `{patient_id, email}`, etc.

#### Entity: DOCTOR
| Attribute | Type | Key |
|---|---|---|
| **doctor_id** | INT | Primary Key |
| first_name | VARCHAR(50) | — |
| last_name | VARCHAR(50) | — |
| specialization | VARCHAR(100) | — |
| phone | VARCHAR(15) | — |
| email | VARCHAR(100) | Candidate Key |
| license_no | VARCHAR(30) | Candidate Key |
| created_at | DATETIME | — |

- **Primary Key:** `doctor_id`
- **Candidate Keys:** `{doctor_id}`, `{license_no}`, `{email}`
- **Super Keys:** `{doctor_id}`, `{license_no}`, `{email}`, `{doctor_id, license_no}`, etc.

#### Entity: APPOINTMENT
| Attribute | Type | Key |
|---|---|---|
| **appointment_id** | INT | Primary Key |
| patient_id | INT | Foreign Key → PATIENT |
| doctor_id | INT | Foreign Key → DOCTOR |
| appointment_date | DATE | — |
| appointment_time | TIME | — |
| status | ENUM | — |
| reason | VARCHAR(255) | — |

- **Primary Key:** `appointment_id`
- **Candidate Keys:** `{appointment_id}`
- **Super Keys:** `{appointment_id}`, `{appointment_id, patient_id}`, etc.

#### Entity: PRESCRIPTION
| Attribute | Type | Key |
|---|---|---|
| **prescription_id** | INT | Primary Key |
| appointment_id | INT | Foreign Key → APPOINTMENT (UNIQUE) |
| date_issued | DATE | — |
| notes | TEXT | — |

- **Primary Key:** `prescription_id`
- **Candidate Keys:** `{prescription_id}`, `{appointment_id}`
- **Super Keys:** `{prescription_id}`, `{appointment_id}`, `{prescription_id, appointment_id}`, etc.

#### Entity: MEDICINE
| Attribute | Type | Key |
|---|---|---|
| **medicine_id** | INT | Primary Key |
| medicine_name | VARCHAR(100) | — |
| category | VARCHAR(50) | — |
| manufacturer | VARCHAR(100) | — |
| unit_price | DECIMAL(10,2) | — |

- **Primary Key:** `medicine_id`
- **Candidate Keys:** `{medicine_id}`
- **Super Keys:** `{medicine_id}`, `{medicine_id, medicine_name}`, etc.

#### Entity: PRESCRIPTION_DETAILS (Associative Entity)
| Attribute | Type | Key |
|---|---|---|
| **prescription_detail_id** | INT | Primary Key |
| prescription_id | INT | Foreign Key → PRESCRIPTION |
| medicine_id | INT | Foreign Key → MEDICINE |
| dosage | VARCHAR(50) | — |
| frequency | VARCHAR(50) | — |
| duration | VARCHAR(50) | — |
| quantity | INT | — |

- **Primary Key:** `prescription_detail_id`
- **Candidate Keys:** `{prescription_detail_id}`, `{prescription_id, medicine_id}`
- **Super Keys:** `{prescription_detail_id}`, `{prescription_id, medicine_id}`, etc.

#### Entity: USER_ACCOUNT
| Attribute | Type | Key |
|---|---|---|
| **user_id** | INT | Primary Key |
| username | VARCHAR(50) | Candidate Key |
| password_hash | VARCHAR(255) | — |
| role | ENUM | — |
| linked_id | INT | — |
| created_at | DATETIME | — |
| is_active | BOOLEAN | — |

- **Primary Key:** `user_id`
- **Candidate Keys:** `{user_id}`, `{username}`
- **Super Keys:** `{user_id}`, `{username}`, `{user_id, username}`, etc.

#### Entity: ACCESS_LOG
| Attribute | Type | Key |
|---|---|---|
| **log_id** | INT | Primary Key |
| user_id | INT | Foreign Key → USER_ACCOUNT |
| patient_id | INT | Foreign Key → PATIENT |
| action | VARCHAR(100) | — |
| access_timestamp | DATETIME | — |
| ip_address | VARCHAR(45) | — |

- **Primary Key:** `log_id`
- **Candidate Keys:** `{log_id}`
- **Super Keys:** `{log_id}`, `{log_id, user_id}`, etc.

### 4.3 Relationships and Cardinality

| Relationship | Cardinality | Participation |
|---|---|---|
| PATIENT → APPOINTMENT | 1 : M | PATIENT: Partial, APPOINTMENT: Total |
| DOCTOR → APPOINTMENT | 1 : M | DOCTOR: Partial, APPOINTMENT: Total |
| APPOINTMENT → PRESCRIPTION | 1 : 1 | APPOINTMENT: Partial, PRESCRIPTION: Total |
| PRESCRIPTION ↔ MEDICINE | M : N | Resolved via PRESCRIPTION_DETAILS |
| USER_ACCOUNT → ACCESS_LOG | 1 : M | USER_ACCOUNT: Partial, ACCESS_LOG: Total |
| PATIENT → ACCESS_LOG | 1 : M | PATIENT: Partial, ACCESS_LOG: Total |

**Participation Explanation:**
- **Total Participation:** Every instance of the entity must participate in the relationship. For example, every APPOINTMENT must be linked to a PATIENT (total on APPOINTMENT side).
- **Partial Participation:** Not every instance needs to participate. For example, not every PATIENT must have an APPOINTMENT (partial on PATIENT side).

---

## 5. Relational Schema

### 5.1 Schema Notation

```
PATIENT (patient_id PK, first_name, last_name, date_of_birth, gender, 
         phone, email UNIQUE, aadhaar_no UNIQUE, medical_history, 
         allergies, address, created_at)

DOCTOR (doctor_id PK, first_name, last_name, specialization, 
        phone, email UNIQUE, license_no UNIQUE, created_at)

APPOINTMENT (appointment_id PK, patient_id FK→PATIENT, 
             doctor_id FK→DOCTOR, appointment_date, appointment_time, 
             status, reason)

PRESCRIPTION (prescription_id PK, appointment_id FK→APPOINTMENT UNIQUE, 
              date_issued, notes)

MEDICINE (medicine_id PK, medicine_name, category, manufacturer, 
          unit_price)

PRESCRIPTION_DETAILS (prescription_detail_id PK, 
                      prescription_id FK→PRESCRIPTION, 
                      medicine_id FK→MEDICINE, dosage, frequency, 
                      duration, quantity)
                      UNIQUE(prescription_id, medicine_id)

USER_ACCOUNT (user_id PK, username UNIQUE, password_hash, role, 
              linked_id, created_at, is_active)

ACCESS_LOG (log_id PK, user_id FK→USER_ACCOUNT, 
            patient_id FK→PATIENT, action, access_timestamp, 
            ip_address)
```

### 5.2 Key Summary Table

| Table | Primary Key | Candidate Keys | Foreign Keys |
|---|---|---|---|
| PATIENT | patient_id | patient_id, aadhaar_no, email | — |
| DOCTOR | doctor_id | doctor_id, license_no, email | — |
| APPOINTMENT | appointment_id | appointment_id | patient_id → PATIENT, doctor_id → DOCTOR |
| PRESCRIPTION | prescription_id | prescription_id, appointment_id | appointment_id → APPOINTMENT |
| MEDICINE | medicine_id | medicine_id | — |
| PRESCRIPTION_DETAILS | prescription_detail_id | prescription_detail_id, (prescription_id + medicine_id) | prescription_id → PRESCRIPTION, medicine_id → MEDICINE |
| USER_ACCOUNT | user_id | user_id, username | — |
| ACCESS_LOG | log_id | log_id | user_id → USER_ACCOUNT, patient_id → PATIENT |

### 5.3 Constraints Applied

| Constraint Type | Where Applied |
|---|---|
| **NOT NULL** | first_name, last_name, phone, date_of_birth, dosage, frequency, etc. |
| **UNIQUE** | email, aadhaar_no, license_no, username, (prescription_id + medicine_id) |
| **CHECK** | unit_price >= 0, quantity > 0 |
| **ENUM** | gender ('Male','Female','Other'), role ('ADMIN','DOCTOR','PHARMACIST'), status ('Scheduled','Completed','Cancelled') |
| **DEFAULT** | created_at = CURRENT_TIMESTAMP, status = 'Scheduled', is_active = TRUE |
| **ON DELETE CASCADE** | appointment → patient/doctor, prescription → appointment, prescription_details → prescription/medicine, access_log → user |
| **ON DELETE SET NULL** | access_log → patient (preserves log even if patient is removed) |

---

## 6. Normalization

### 6.1 First Normal Form (1NF)

**Rule:** Each column must contain atomic (indivisible) values, and each row must be unique.

**Applied:**
- All attributes store single values. For example, `allergies` is stored as a TEXT field (single string per patient), not as a repeating group.
- Each table has a defined Primary Key ensuring unique rows.
- No multi-valued or composite attributes exist in any table.

**Example:** Instead of storing multiple medicines in one prescription row, we use the separate `PRESCRIPTION_DETAILS` table with one row per medicine entry.

### 6.2 Second Normal Form (2NF)

**Rule:** Must be in 1NF, and every non-key attribute must be fully functionally dependent on the entire primary key (no partial dependencies).

**Applied:**
- In `PRESCRIPTION_DETAILS`, the primary key is `prescription_detail_id` (a single column), so partial dependency is structurally impossible.
- The composite candidate key `{prescription_id, medicine_id}` is enforced via a UNIQUE constraint, and all attributes (dosage, frequency, duration, quantity) depend on this combination — not on either key alone.

**Functional Dependencies in PRESCRIPTION_DETAILS:**
```
{prescription_id, medicine_id} → dosage, frequency, duration, quantity
```

All non-key attributes depend on the full composite candidate key. ✓

### 6.3 Third Normal Form (3NF)

**Rule:** Must be in 2NF, and no non-key attribute should transitively depend on the primary key.

**Applied:**
- **PATIENT:** All attributes (first_name, last_name, dob, etc.) depend directly on `patient_id`. No attribute depends on another non-key attribute.
- **APPOINTMENT:** `patient_id` and `doctor_id` are foreign keys; the patient/doctor details are stored in their own tables. If patient name were stored in APPOINTMENT, it would create a transitive dependency — but we avoid this.
- **MEDICINE:** Medicine details are stored separately, not repeated inside PRESCRIPTION_DETAILS. Only `medicine_id` is stored as a foreign key.
- **ACCESS_LOG:** User and patient details are not duplicated; only foreign keys `user_id` and `patient_id` are stored.

**Transitive Dependency Example (Avoided):**

```
❌ WRONG: APPOINTMENT → doctor_id → doctor_name 
          (doctor_name stored in APPOINTMENT would be transitive)

✅ CORRECT: doctor_name is stored only in DOCTOR table.
            APPOINTMENT references it via doctor_id (FK).
```

### 6.4 Summary of Normalization

| Normal Form | Condition | Status |
|---|---|---|
| **1NF** | Atomic values, unique rows, no repeating groups | ✅ Satisfied |
| **2NF** | No partial dependencies on composite keys | ✅ Satisfied |
| **3NF** | No transitive dependencies | ✅ Satisfied |

All tables in the schema are normalized to **Third Normal Form (3NF)**, ensuring minimal redundancy and data integrity.

---

## 7. SQL Implementation

### 7.1 CREATE TABLE Statements

The complete SQL code for creating all 8 tables is provided in the file: **`sql/01_create_tables.sql`**

Key implementation details:

```sql
-- Example: PATIENT table with sensitive attributes marked
CREATE TABLE PATIENT (
    patient_id      INT             PRIMARY KEY AUTO_INCREMENT,
    first_name      VARCHAR(50)     NOT NULL,
    last_name       VARCHAR(50)     NOT NULL,
    date_of_birth   DATE            NOT NULL,
    gender          ENUM('Male', 'Female', 'Other') NOT NULL,
    phone           VARCHAR(15)     NOT NULL,
    email           VARCHAR(100)    UNIQUE,
    aadhaar_no      CHAR(12)        NOT NULL UNIQUE,       -- Sensitive
    medical_history TEXT,                                    -- Sensitive
    allergies       TEXT,                                    -- Sensitive
    address         VARCHAR(255),
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP
);
```

```sql
-- Example: PRESCRIPTION_DETAILS with composite UNIQUE constraint
CREATE TABLE PRESCRIPTION_DETAILS (
    prescription_detail_id  INT         PRIMARY KEY AUTO_INCREMENT,
    prescription_id         INT         NOT NULL,
    medicine_id             INT         NOT NULL,
    dosage                  VARCHAR(50) NOT NULL,
    frequency               VARCHAR(50) NOT NULL,
    duration                VARCHAR(50) NOT NULL,
    quantity                INT         NOT NULL CHECK (quantity > 0),

    FOREIGN KEY (prescription_id) REFERENCES PRESCRIPTION(prescription_id)
        ON DELETE CASCADE,
    FOREIGN KEY (medicine_id) REFERENCES MEDICINE(medicine_id)
        ON DELETE CASCADE,
    UNIQUE (prescription_id, medicine_id)
);
```

```sql
-- Example: USER_ACCOUNT with role-based ENUM
CREATE TABLE USER_ACCOUNT (
    user_id         INT             PRIMARY KEY AUTO_INCREMENT,
    username        VARCHAR(50)     NOT NULL UNIQUE,
    password_hash   VARCHAR(255)    NOT NULL,
    role            ENUM('ADMIN', 'DOCTOR', 'PHARMACIST') NOT NULL,
    linked_id       INT,
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    is_active       BOOLEAN         DEFAULT TRUE
);
```

### 7.2 Referential Integrity

| Foreign Key | On Delete Action | Rationale |
|---|---|---|
| APPOINTMENT.patient_id → PATIENT | CASCADE | Remove all appointments if patient is deleted |
| APPOINTMENT.doctor_id → DOCTOR | CASCADE | Remove all appointments if doctor is removed |
| PRESCRIPTION.appointment_id → APPOINTMENT | CASCADE | Delete prescription if appointment is deleted |
| PRESCRIPTION_DETAILS → PRESCRIPTION | CASCADE | Delete medicine entries if prescription is removed |
| PRESCRIPTION_DETAILS → MEDICINE | CASCADE | Remove entries if medicine is discontinued |
| ACCESS_LOG.user_id → USER_ACCOUNT | CASCADE | Delete logs if user account is removed |
| ACCESS_LOG.patient_id → PATIENT | SET NULL | Preserve audit log even if patient record is deleted |

---

## 8. Sample Data

The complete sample data is provided in the file: **`sql/02_insert_data.sql`**

### 8.1 Data Summary

| Table | Records Inserted | Notes |
|---|---|---|
| PATIENT | 5 | Includes sensitive fields (medical_history, allergies, aadhaar_no) |
| DOCTOR | 3 | Different specializations |
| APPOINTMENT | 6 | Mix of Completed and Scheduled status |
| PRESCRIPTION | 4 | One per completed appointment |
| MEDICINE | 8 | Various categories and manufacturers |
| PRESCRIPTION_DETAILS | 8 | Multiple medicines per prescription |
| USER_ACCOUNT | 5 | 1 Admin + 3 Doctors + 1 Pharmacist |
| ACCESS_LOG | 6 | Various access actions logged |

---

## 9. SQL Queries

The complete query file is provided in: **`sql/03_queries.sql`**

### 9.1 Query Summary

| # | Query Description | SQL Concepts Used |
|---|---|---|
| 1 | Retrieve all prescriptions for a specific patient | INNER JOIN (3 tables) |
| 2 | List all medicines in a specific prescription | INNER JOIN, Calculated column |
| 3 | Show all appointments for a specific doctor | INNER JOIN (3 tables), ORDER BY |
| 4 | Track all access logs for sensitive data | INNER JOIN (3 tables), ORDER BY DESC |
| 5 | Find patients with known allergies | WHERE IS NOT NULL |
| 6 | Count total appointments per doctor | LEFT JOIN, GROUP BY, COUNT |
| 7 | Calculate total prescription cost per patient | Multiple JOINs, SUM, COUNT DISTINCT |
| 8 | List users who accessed a specific patient's data | Subquery with IN |
| 9 | Find the most frequently prescribed medicine | GROUP BY, ORDER BY, LIMIT |
| 10 | Complete prescription report (full view) | Multi-table JOIN (5 tables) |

### 9.2 Sample Query Output Explanation

**Query 1 Output** — For Patient "Aarav Sharma" (patient_id = 1):

| patient_name | appointment_date | prescription_id | notes |
|---|---|---|---|
| Aarav Sharma | 2026-04-10 | 1 | Continue current BP medication. Review in 30 days. |

**Query 2 Output** — For Prescription #1:

| medicine_name | dosage | frequency | duration | quantity | total_cost |
|---|---|---|---|---|---|
| Amlodipine 5mg | 5mg | Once daily | 30 days | 30 | 465.00 |
| Paracetamol 500mg | 500mg | As needed | 10 days | 10 | 50.00 |

---

## 10. Conclusion

The **Clinic Medicine Prescription System** successfully demonstrates the design and implementation of a relational database system that addresses real-world healthcare data management needs. The project covers the full lifecycle of database development — from conceptual design using ER diagrams, through logical design with relational schemas, to physical implementation using SQL.

A key focus of this project is the handling of **sensitive patient data**. Attributes such as medical history, allergies, and Aadhaar numbers are identified and protected through a role-based access control system. The `USER_ACCOUNT` table defines three distinct roles — Admin, Doctor, and Pharmacist — each with different levels of data access. The `ACCESS_LOG` table provides a complete audit trail of who accessed what patient data, when, and from where.

The database schema is normalized to **Third Normal Form (3NF)**, eliminating data redundancy and ensuring referential integrity through properly defined foreign key constraints. The 10 SQL queries demonstrate practical use cases ranging from simple lookups to complex multi-table joins and aggregate reports, making the system suitable for real clinic operations.

---

## Appendix

### A. File Structure

```
Clinical Prescription DB/
├── diagrams/
│   └── er_diagram.png
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_queries.sql
└── DBMS_Project_Report.md
```

### B. Tools and Technologies

| Tool | Purpose |
|---|---|
| MySQL 8.0+ | Database engine |
| SQL | Query language |
| ER Diagrams | Conceptual modeling |

### C. References

1. Elmasri, R. & Navathe, S.B. — *Fundamentals of Database Systems* (7th Edition)
2. Silberschatz, A., Korth, H.F. & Sudarshan, S. — *Database System Concepts* (7th Edition)
3. MySQL 8.0 Reference Manual — https://dev.mysql.com/doc/refman/8.0/en/

---

<div align="center">

**— End of Project Report —**

</div>
]]>
