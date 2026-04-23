USE clinic_prescription_db;

SELECT 
    P.patient_id,
    CONCAT(P.first_name, ' ', P.last_name)  AS patient_name,
    A.appointment_date,
    PR.prescription_id,
    PR.date_issued,
    PR.notes
FROM PATIENT P
INNER JOIN APPOINTMENT A    ON P.patient_id = A.patient_id
INNER JOIN PRESCRIPTION PR  ON A.appointment_id = PR.appointment_id
WHERE P.patient_id = 1
ORDER BY PR.date_issued DESC;

SELECT 
    PD.prescription_id,
    M.medicine_name,
    M.category,
    PD.dosage,
    PD.frequency,
    PD.duration,
    PD.quantity,
    (PD.quantity * M.unit_price) AS total_cost
FROM PRESCRIPTION_DETAILS PD
INNER JOIN MEDICINE M ON PD.medicine_id = M.medicine_id
WHERE PD.prescription_id = 1;

SELECT 
    CONCAT(D.first_name, ' ', D.last_name) AS doctor_name,
    D.specialization,
    CONCAT(P.first_name, ' ', P.last_name) AS patient_name,
    A.appointment_date,
    A.appointment_time,
    A.status,
    A.reason
FROM APPOINTMENT A
INNER JOIN DOCTOR D  ON A.doctor_id = D.doctor_id
INNER JOIN PATIENT P ON A.patient_id = P.patient_id
WHERE D.doctor_id = 1
ORDER BY A.appointment_date, A.appointment_time;

SELECT 
    AL.log_id,
    UA.username,
    UA.role,
    CONCAT(P.first_name, ' ', P.last_name) AS patient_accessed,
    AL.action,
    AL.access_timestamp,
    AL.ip_address
FROM ACCESS_LOG AL
INNER JOIN USER_ACCOUNT UA ON AL.user_id = UA.user_id
INNER JOIN PATIENT P       ON AL.patient_id = P.patient_id
ORDER BY AL.access_timestamp DESC;

SELECT 
    patient_id,
    CONCAT(first_name, ' ', last_name) AS patient_name,
    allergies
FROM PATIENT
WHERE allergies IS NOT NULL
ORDER BY last_name;

SELECT 
    D.doctor_id,
    CONCAT(D.first_name, ' ', D.last_name) AS doctor_name,
    D.specialization,
    COUNT(A.appointment_id) AS total_appointments
FROM DOCTOR D
LEFT JOIN APPOINTMENT A ON D.doctor_id = A.doctor_id
GROUP BY D.doctor_id, D.first_name, D.last_name, D.specialization
ORDER BY total_appointments DESC;

SELECT 
    P.patient_id,
    CONCAT(P.first_name, ' ', P.last_name) AS patient_name,
    COUNT(DISTINCT PR.prescription_id)      AS total_prescriptions,
    SUM(PD.quantity * M.unit_price)         AS total_medicine_cost
FROM PATIENT P
INNER JOIN APPOINTMENT A        ON P.patient_id = A.patient_id
INNER JOIN PRESCRIPTION PR      ON A.appointment_id = PR.appointment_id
INNER JOIN PRESCRIPTION_DETAILS PD ON PR.prescription_id = PD.prescription_id
INNER JOIN MEDICINE M           ON PD.medicine_id = M.medicine_id
GROUP BY P.patient_id, P.first_name, P.last_name
ORDER BY total_medicine_cost DESC;

SELECT DISTINCT
    UA.user_id,
    UA.username,
    UA.role
FROM USER_ACCOUNT UA
WHERE UA.user_id IN (
    SELECT AL.user_id 
    FROM ACCESS_LOG AL 
    WHERE AL.patient_id = 1
);

SELECT 
    M.medicine_id,
    M.medicine_name,
    M.category,
    COUNT(PD.prescription_detail_id) AS times_prescribed
FROM MEDICINE M
INNER JOIN PRESCRIPTION_DETAILS PD ON M.medicine_id = PD.medicine_id
GROUP BY M.medicine_id, M.medicine_name, M.category
ORDER BY times_prescribed DESC
LIMIT 5;

SELECT 
    CONCAT(P.first_name, ' ', P.last_name)  AS patient_name,
    CONCAT(D.first_name, ' ', D.last_name)  AS doctor_name,
    A.appointment_date,
    PR.prescription_id,
    M.medicine_name,
    PD.dosage,
    PD.frequency,
    PD.duration,
    PD.quantity,
    M.unit_price,
    (PD.quantity * M.unit_price) AS line_total
FROM PATIENT P
INNER JOIN APPOINTMENT A           ON P.patient_id = A.patient_id
INNER JOIN DOCTOR D                ON A.doctor_id = D.doctor_id
INNER JOIN PRESCRIPTION PR         ON A.appointment_id = PR.appointment_id
INNER JOIN PRESCRIPTION_DETAILS PD ON PR.prescription_id = PD.prescription_id
INNER JOIN MEDICINE M              ON PD.medicine_id = M.medicine_id
ORDER BY P.last_name, A.appointment_date, M.medicine_name;
