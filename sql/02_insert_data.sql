USE clinic_prescription_db;

INSERT INTO PATIENT (first_name, last_name, date_of_birth, gender, phone, email, aadhaar_no, medical_history, allergies, address)
VALUES
('Aarav',    'Sharma',   '1990-05-15', 'Male',   '9876543210', 'aarav.sharma@email.com',   '123456789012', 'Hypertension diagnosed in 2018',           'Penicillin',           '12, MG Road, Delhi'),
('Priya',    'Patel',    '1985-08-22', 'Female', '9876543211', 'priya.patel@email.com',    '234567890123', 'Type-2 Diabetes since 2020',               'Sulfa drugs',          '45, Nehru Nagar, Mumbai'),
('Rohan',    'Gupta',    '2000-01-10', 'Male',   '9876543212', 'rohan.gupta@email.com',    '345678901234', 'No significant history',                   NULL,                   '78, Civil Lines, Lucknow'),
('Sneha',    'Reddy',    '1995-11-30', 'Female', '9876543213', 'sneha.reddy@email.com',    '456789012345', 'Asthma since childhood',                   'Aspirin, Dust',        '23, Banjara Hills, Hyderabad'),
('Vikram',   'Singh',    '1978-03-25', 'Male',   '9876543214', 'vikram.singh@email.com',   '567890123456', 'Cardiac bypass surgery in 2022',           'Ibuprofen',            '56, Sector 15, Chandigarh');

INSERT INTO DOCTOR (first_name, last_name, specialization, phone, email, license_no)
VALUES
('Dr. Anjali',   'Mehta',      'General Medicine',     '9988776601', 'anjali.mehta@clinic.com',     'MH-MED-2015-001'),
('Dr. Rajesh',   'Kumar',      'Cardiology',           '9988776602', 'rajesh.kumar@clinic.com',     'DL-CAR-2012-045'),
('Dr. Kavita',   'Deshmukh',   'Pulmonology',          '9988776603', 'kavita.desh@clinic.com',      'KA-PUL-2018-078');

INSERT INTO APPOINTMENT (patient_id, doctor_id, appointment_date, appointment_time, status, reason)
VALUES
(1, 1, '2026-04-10', '10:00:00', 'Completed',  'Routine BP checkup'),
(2, 1, '2026-04-10', '11:00:00', 'Completed',  'Diabetes follow-up'),
(3, 2, '2026-04-11', '09:30:00', 'Completed',  'General health checkup'),
(4, 3, '2026-04-12', '14:00:00', 'Completed',  'Asthma flare-up'),
(5, 2, '2026-04-13', '10:00:00', 'Scheduled',  'Post-surgery cardiac review'),
(1, 3, '2026-04-15', '15:00:00', 'Scheduled',  'Breathing difficulty');

INSERT INTO PRESCRIPTION (appointment_id, date_issued, notes)
VALUES
(1, '2026-04-10', 'Continue current BP medication. Review in 30 days.'),
(2, '2026-04-10', 'Increase Metformin dosage. Strict diet advised.'),
(3, '2026-04-11', 'Multivitamin supplementation recommended.'),
(4, '2026-04-12', 'Nebulization done. Inhaler prescribed for emergency use.');

INSERT INTO MEDICINE (medicine_name, category, manufacturer, unit_price)
VALUES
('Amlodipine 5mg',      'Antihypertensive',    'Cipla',                15.50),
('Metformin 500mg',      'Antidiabetic',        'Sun Pharma',           8.00),
('Paracetamol 500mg',    'Analgesic',           'GSK',                  5.00),
('Salbutamol Inhaler',   'Bronchodilator',      'Cipla',                120.00),
('Azithromycin 500mg',   'Antibiotic',          'Zydus',                45.00),
('Multivitamin Tablet',  'Supplement',          'Abbott',               12.00),
('Montelukast 10mg',     'Anti-asthmatic',      'Sun Pharma',           22.00),
('Atorvastatin 10mg',    'Statin',              'Ranbaxy',              18.50);

INSERT INTO PRESCRIPTION_DETAILS (prescription_id, medicine_id, dosage, frequency, duration, quantity)
VALUES
(1, 1, '5mg',      'Once daily',       '30 days',  30),
(1, 3, '500mg',    'As needed',        '10 days',  10),
(2, 2, '500mg',    'Twice daily',      '60 days',  120),
(3, 6, '1 tablet', 'Once daily',       '30 days',  30),
(3, 3, '500mg',    'As needed',        '15 days',  15),
(4, 4, '2 puffs',  'As needed',        '90 days',  1),
(4, 7, '10mg',     'Once at night',    '30 days',  30),
(4, 5, '500mg',    'Once daily',       '5 days',   5);

INSERT INTO USER_ACCOUNT (username, password_hash, role, linked_id, is_active)
VALUES
('admin_raj',       SHA2('admin@123', 256),      'ADMIN',        NULL,   TRUE),
('dr_anjali',       SHA2('doctor@123', 256),     'DOCTOR',       1,      TRUE),
('dr_rajesh',       SHA2('doctor@456', 256),     'DOCTOR',       2,      TRUE),
('dr_kavita',       SHA2('doctor@789', 256),     'DOCTOR',       3,      TRUE),
('pharma_amit',     SHA2('pharma@123', 256),     'PHARMACIST',   NULL,   TRUE);

INSERT INTO ACCESS_LOG (user_id, patient_id, action, access_timestamp, ip_address)
VALUES
(2, 1, 'VIEW_MEDICAL_HISTORY',     '2026-04-10 10:05:00', '192.168.1.10'),
(2, 2, 'VIEW_ALLERGIES',           '2026-04-10 11:02:00', '192.168.1.10'),
(3, 3, 'VIEW_MEDICAL_HISTORY',     '2026-04-11 09:35:00', '192.168.1.12'),
(4, 4, 'VIEW_ALLERGIES',           '2026-04-12 14:05:00', '192.168.1.14'),
(5, 1, 'VIEW_PRESCRIPTION',        '2026-04-10 16:00:00', '192.168.1.20'),
(1, 5, 'VIEW_AADHAAR',             '2026-04-13 12:00:00', '192.168.1.1');
