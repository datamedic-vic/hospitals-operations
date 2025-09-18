-- Exploratory Data Analysis
SELECT 
    *
FROM
    healthcare_staging;

-- Q1: most common medical condition
SELECT 
    `medical condition`, COUNT(*) AS patient_count
FROM
    healthcare_staging
GROUP BY `medical condition`
ORDER BY patient_count DESC;
 
-- Q2: distribution of blood type across conditions 
SELECT 
    `medical condition`, COUNT(*) AS patient_count, `blood type`
FROM
    healthcare_staging
GROUP BY `medical condition` , `blood type`
ORDER BY `medical condition` DESC;

-- Q3: average length of stay by medical condition
SELECT 
    `medical condition`,
    ROUND(AVG(DATEDIFF(`discharge date`, `date of admission`))) AS avg_stay,
    `blood type`
FROM
    healthcare_staging
GROUP BY `medical condition` , `blood type`
ORDER BY `medical condition` DESC;

-- Q4: most prescribed medication per condition
SELECT 
    `Medical Condition`, COUNT(*) AS prescriptions, Medication
FROM
    healthcare_staging
GROUP BY `medical condition` , Medication
ORDER BY prescriptions DESC;

-- Q5: preferred insurance provider
SELECT 
    `Insurance Provider`, COUNT(*) AS patients, Medication
FROM
    healthcare_staging
GROUP BY `Insurance Provider` , Medication
ORDER BY patients DESC
LIMIT 5;

-- Q6: average billing per condition
SELECT 
    `Medical Condition`,
    ROUND(AVG(`Billing Amount`), 2) AS billing_amount
FROM
    healthcare_staging
GROUP BY `Medical Condition`
ORDER BY `Medical Condition`;

-- Q7: most prescribed medication
SELECT 
    COUNT(*) AS prescriptions, Medication
FROM
    healthcare_staging
GROUP BY Medication
ORDER BY prescriptions DESC;

-- Q8: admission type breakdown
SELECT 
    `admission type`, COUNT(*) AS total
FROM
    healthcare_staging
GROUP BY `admission type`;

-- Q9: top performing doctors by number of patients treated
SELECT 
    doctor, COUNT(*) AS patients_seen
FROM
    healthcare_staging
GROUP BY doctor
ORDER BY patients_seen DESC
LIMIT 50;

-- Q10 most visited hospital
SELECT 
    hospital, COUNT(*) AS patients_total
FROM
    healthcare_staging
GROUP BY hospital
ORDER BY patients_total DESC
LIMIT 1;

