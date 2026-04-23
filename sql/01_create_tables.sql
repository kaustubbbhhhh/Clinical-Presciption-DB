CREATE DATABASE IF NOT EXISTS clinic_prescription_db;
USE clinic_prescription_db;

CREATE TABLE PATIENT (
    patient_id      INT             PRIMARY KEY AUTO_INCREMENT,
    first_name      VARCHAR(50)     NOT NULL,
    last_name       VARCHAR(50)     NOT NULL,
    date_of_birth   DATE            NOT NULL,
    gender          ENUM('Male', 'Female', 'Other') NOT NULL,
    phone           VARCHAR(15)     NOT NULL,
    email           VARCHAR(100)    UNIQUE,
    aadhaar_no      CHAR(12)        NOT NULL UNIQUE,
    medical_history TEXT,
    allergies       TEXT,
    address         VARCHAR(255),
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE DOCTOR (
    doctor_id       INT             PRIMARY KEY AUTO_INCREMENT,
    first_name      VARCHAR(50)     NOT NULL,
    last_name       VARCHAR(50)     NOT NULL,
    specialization  VARCHAR(100)    NOT NULL,
    phone           VARCHAR(15)     NOT NULL,
    email           VARCHAR(100)    UNIQUE,
    license_no      VARCHAR(30)     NOT NULL UNIQUE,
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE APPOINTMENT (
    appointment_id      INT             PRIMARY KEY AUTO_INCREMENT,
    patient_id          INT             NOT NULL,
    doctor_id           INT             NOT NULL,
    appointment_date    DATE            NOT NULL,
    appointment_time    TIME            NOT NULL,
    status              ENUM('Scheduled', 'Completed', 'Cancelled') 
                                        DEFAULT 'Scheduled',
    reason              VARCHAR(255),

    CONSTRAINT fk_appointment_patient
        FOREIGN KEY (patient_id) REFERENCES PATIENT(patient_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_appointment_doctor
        FOREIGN KEY (doctor_id) REFERENCES DOCTOR(doctor_id)
        ON DELETE CASCADE
);

CREATE TABLE PRESCRIPTION (
    prescription_id     INT             PRIMARY KEY AUTO_INCREMENT,
    appointment_id      INT             NOT NULL UNIQUE,
    date_issued         DATE            NOT NULL,
    notes               TEXT,

    CONSTRAINT fk_prescription_appointment
        FOREIGN KEY (appointment_id) REFERENCES APPOINTMENT(appointment_id)
        ON DELETE CASCADE
);

CREATE TABLE MEDICINE (
    medicine_id     INT             PRIMARY KEY AUTO_INCREMENT,
    medicine_name   VARCHAR(100)    NOT NULL,
    category        VARCHAR(50)     NOT NULL,
    manufacturer    VARCHAR(100),
    unit_price      DECIMAL(10, 2)  NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE PRESCRIPTION_DETAILS (
    prescription_detail_id  INT             PRIMARY KEY AUTO_INCREMENT,
    prescription_id         INT             NOT NULL,
    medicine_id             INT             NOT NULL,
    dosage                  VARCHAR(50)     NOT NULL,
    frequency               VARCHAR(50)     NOT NULL,
    duration                VARCHAR(50)     NOT NULL,
    quantity                INT             NOT NULL CHECK (quantity > 0),

    CONSTRAINT fk_pd_prescription
        FOREIGN KEY (prescription_id) REFERENCES PRESCRIPTION(prescription_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_pd_medicine
        FOREIGN KEY (medicine_id) REFERENCES MEDICINE(medicine_id)
        ON DELETE CASCADE,

    CONSTRAINT uq_prescription_medicine
        UNIQUE (prescription_id, medicine_id)
);

CREATE TABLE USER_ACCOUNT (
    user_id         INT             PRIMARY KEY AUTO_INCREMENT,
    username        VARCHAR(50)     NOT NULL UNIQUE,
    password_hash   VARCHAR(255)    NOT NULL,
    role            ENUM('ADMIN', 'DOCTOR', 'PHARMACIST') NOT NULL,
    linked_id       INT,
    created_at      DATETIME        DEFAULT CURRENT_TIMESTAMP,
    is_active       BOOLEAN         DEFAULT TRUE
);

CREATE TABLE ACCESS_LOG (
    log_id              INT             PRIMARY KEY AUTO_INCREMENT,
    user_id             INT             NOT NULL,
    patient_id          INT,
    action              VARCHAR(100)    NOT NULL,
    access_timestamp    DATETIME        DEFAULT CURRENT_TIMESTAMP,
    ip_address          VARCHAR(45),

    CONSTRAINT fk_log_user
        FOREIGN KEY (user_id) REFERENCES USER_ACCOUNT(user_id)
        ON DELETE CASCADE,

    CONSTRAINT fk_log_patient
        FOREIGN KEY (patient_id) REFERENCES PATIENT(patient_id)
        ON DELETE SET NULL
);
