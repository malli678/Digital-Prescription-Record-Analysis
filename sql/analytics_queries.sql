CREATE DATABASE digital_prescription_db;

USE digital_prescription_db;

SHOW DATABASES;

USE digital_prescription_db;

SHOW TABLES;

SELECT COUNT(*) FROM doctors;
SELECT COUNT(*) FROM patients;
SELECT COUNT(*) FROM medicines;
SELECT COUNT(*) FROM prescriptions;

-- Insight 1: Most Frequently Prescribed Medicines
SELECT
    m.medicine_name,
    COUNT(*) AS total_prescriptions
FROM prescriptions p
JOIN medicines m
ON p.medicine_id = m.medicine_id
GROUP BY m.medicine_name
ORDER BY total_prescriptions DESC
LIMIT 10;

-- Insight 2: Doctor-wise Prescription Volume
SELECT
    doctor_id,
    COUNT(*) AS total_prescriptions
FROM prescriptions
GROUP BY doctor_id
ORDER BY total_prescriptions DESC
LIMIT 10;

-- Insight 3: Gender-wise Prescription Distribution

SELECT
    p.gender,
    COUNT(*) AS total_prescriptions
FROM patients p
JOIN prescriptions pr
ON p.patient_id = pr.patient_id
GROUP BY p.gender;

-- Insight 4: Age Group vs Number of Prescriptions

SELECT
CASE
    WHEN age BETWEEN 0 AND 18 THEN 'Child'
    WHEN age BETWEEN 19 AND 40 THEN 'Adult'
    WHEN age BETWEEN 41 AND 60 THEN 'Middle Age'
    ELSE 'Senior'
END AS age_group,
COUNT(*) AS total_prescriptions
FROM patients p
JOIN prescriptions pr
ON p.patient_id = pr.patient_id
GROUP BY age_group;

-- Insight 5: Detect Doctors Issuing Unusually High Prescriptions
SELECT
doctor_id,
COUNT(*) total
FROM prescriptions
GROUP BY doctor_id
HAVING COUNT(*) > 50;

-- Insight 6: Daily Prescription Trend
SELECT
DATE(prescribed_date) AS day,
COUNT(*) AS total_prescriptions
FROM prescriptions
GROUP BY day
ORDER BY day;