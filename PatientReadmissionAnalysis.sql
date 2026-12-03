-- Creating Tables and Importing data

DROP TABLE IF EXISTS diabetic_data;

CREATE TABLE diabetic_data (
    encounter_id              INTEGER PRIMARY KEY,
    patient_nbr               INTEGER,
    race                      VARCHAR(20),
    gender                    VARCHAR(20),
    age                       VARCHAR(10),
    weight                    VARCHAR(10),
    admission_type_id         INTEGER,
    discharge_disposition_id  INTEGER,
    admission_source_id       INTEGER,
    time_in_hospital          INTEGER,
    payer_code                VARCHAR(5),
    medical_specialty         VARCHAR(50),
    num_lab_procedures        INTEGER,
    num_procedures            INTEGER,
    num_medications           INTEGER,
    number_outpatient         INTEGER,
    number_emergency          INTEGER,
    number_inpatient          INTEGER,
    diag_1                    VARCHAR(10),
    diag_2                    VARCHAR(10),
    diag_3                    VARCHAR(10),
    number_diagnoses          INTEGER,
    max_glu_serum             VARCHAR(10),
    a1c_result                VARCHAR(10),
    metformin                 VARCHAR(10),
    repaglinide               VARCHAR(10),
    nateglinide               VARCHAR(10),
    chlorpropamide            VARCHAR(10),
    glimepiride               VARCHAR(10),
    acetohexamide             VARCHAR(10),
    glipizide                 VARCHAR(10),
    glyburide                 VARCHAR(10),
    tolbutamide               VARCHAR(10),
    pioglitazone              VARCHAR(10),
    rosiglitazone             VARCHAR(10),
    acarbose                  VARCHAR(10),
    miglitol                  VARCHAR(10),
    troglitazone              VARCHAR(10),
    tolazamide                VARCHAR(10),
    examide                   VARCHAR(10),
    citoglipton               VARCHAR(10),
    insulin                   VARCHAR(10),
    glyburide_metformin       VARCHAR(10),
    glipizide_metformin       VARCHAR(10),
    glimepiride_pioglitazone  VARCHAR(10),
    metformin_rosiglitazone   VARCHAR(10),
    metformin_pioglitazone    VARCHAR(10),
    change                    VARCHAR(5),
    diabetes_med              VARCHAR(5),
    readmitted                VARCHAR(5)
);

select * from diabetic_data

COPY diabetic_data
FROM 'D:/Data Analytics Projects/HealthcareDataProject/Data/diabetic_data.csv'
DELIMITER ','
CSV HEADER;


-- Lookup tables from IDS_mapping.csv (the CSV holds 3 tables stacked together)

DROP TABLE IF EXISTS admission_type;
CREATE TABLE admission_type (
    admission_type_id INTEGER PRIMARY KEY,
    description VARCHAR(150)
);

INSERT INTO admission_type (admission_type_id, description) VALUES
    (1, 'Emergency'),
    (2, 'Urgent'),
    (3, 'Elective'),
    (4, 'Newborn'),
    (5, 'Not Available'),
    (6, NULL),
    (7, 'Trauma Center'),
    (8, 'Not Mapped');

DROP TABLE IF EXISTS discharge_disposition;
CREATE TABLE discharge_disposition (
    discharge_disposition_id INTEGER PRIMARY KEY,
    description VARCHAR(150)
);

INSERT INTO discharge_disposition (discharge_disposition_id, description) VALUES
    (1, 'Discharged to home'),
    (2, 'Discharged/transferred to another short term hospital'),
    (3, 'Discharged/transferred to SNF'),
    (4, 'Discharged/transferred to ICF'),
    (5, 'Discharged/transferred to another type of inpatient care institution'),
    (6, 'Discharged/transferred to home with home health service'),
    (7, 'Left AMA'),
    (8, 'Discharged/transferred to home under care of Home IV provider'),
    (9, 'Admitted as an inpatient to this hospital'),
    (10, 'Neonate discharged to another hospital for neonatal aftercare'),
    (11, 'Expired'),
    (12, 'Still patient or expected to return for outpatient services'),
    (13, 'Hospice / home'),
    (14, 'Hospice / medical facility'),
    (15, 'Discharged/transferred within this institution to Medicare approved swing bed'),
    (16, 'Discharged/transferred/referred another institution for outpatient services'),
    (17, 'Discharged/transferred/referred to this institution for outpatient services'),
    (18, NULL),
    (19, 'Expired at home. Medicaid only, hospice.'),
    (20, 'Expired in a medical facility. Medicaid only, hospice.'),
    (21, 'Expired, place unknown. Medicaid only, hospice.'),
    (22, 'Discharged/transferred to another rehab fac including rehab units of a hospital .'),
    (23, 'Discharged/transferred to a long term care hospital.'),
    (24, 'Discharged/transferred to a nursing facility certified under Medicaid but not certified under Medicare.'),
    (25, 'Not Mapped'),
    (26, 'Unknown/Invalid'),
    (27, 'Discharged/transferred to a federal health care facility.'),
    (28, 'Discharged/transferred/referred to a psychiatric hospital of psychiatric distinct part unit of a hospital'),
    (29, 'Discharged/transferred to a Critical Access Hospital (CAH).'),
    (30, 'Discharged/transferred to another Type of Health Care Institution not Defined Elsewhere');

DROP TABLE IF EXISTS admission_source;
CREATE TABLE admission_source (
    admission_source_id INTEGER PRIMARY KEY,
    description VARCHAR(150)
);

INSERT INTO admission_source (admission_source_id, description) VALUES
    (1, 'Physician Referral'),
    (2, 'Clinic Referral'),
    (3, 'HMO Referral'),
    (4, 'Transfer from a hospital'),
    (5, 'Transfer from a Skilled Nursing Facility (SNF)'),
    (6, 'Transfer from another health care facility'),
    (7, 'Emergency Room'),
    (8, 'Court/Law Enforcement'),
    (9, 'Not Available'),
    (10, 'Transfer from critial access hospital'),
    (11, 'Normal Delivery'),
    (12, 'Premature Delivery'),
    (13, 'Sick Baby'),
    (14, 'Extramural Birth'),
    (15, 'Not Available'),
    (17, NULL),
    (18, 'Transfer From Another Home Health Agency'),
    (19, 'Readmission to Same Home Health Agency'),
    (20, 'Not Mapped'),
    (21, 'Unknown/Invalid'),
    (22, 'Transfer from hospital inpt/same fac reslt in a sep claim'),
    (23, 'Born inside this hospital'),
    (24, 'Born outside this hospital'),
    (25, 'Transfer from Ambulatory Surgery Center'),
    (26, 'Transfer from Hospice');


SELECT 'admission_type' AS tbl, COUNT(*) FROM admission_type
UNION ALL SELECT 'discharge_disposition', COUNT(*) FROM discharge_disposition
UNION ALL SELECT 'admission_source', COUNT(*) FROM admission_source;


-- Data Cleaning
-- Step 1 
SELECT * FROM diabetic_data LIMIT 10

-- Lot of data with '?' value
UPDATE diabetic_data
SET race = NULLIF(race, '?'),
	weight = NULLIF(weight, '?'),
	payer_code=NULLIF(payer_code, '?'),
	medical_specialty=NULLIF(medical_specialty,'?'),
	diag_1=NULLIF(diag_1, '?'),
	diag_2=NULLIF(diag_2, '?'),
	diag_3=NULLIF(diag_3, '?');

--Percentage of NULL values in columns where ? was found
SELECT
    ROUND(100.0 * COUNT(*) FILTER (WHERE weight IS NULL)            / COUNT(*), 1) AS pct_missing_weight,
    ROUND(100.0 * COUNT(*) FILTER (WHERE payer_code IS NULL)        / COUNT(*), 1) AS pct_missing_payer,
    ROUND(100.0 * COUNT(*) FILTER (WHERE medical_specialty IS NULL) / COUNT(*), 1) AS pct_missing_specialty
FROM diabetic_data;


-- Step 2
-- Finding duplicate records
-- As patients can admit multiple time during the tenure
SELECT
	patient_nbr,
	COUNT(*) AS encounter_count
FROM diabetic_data
GROUP BY patient_nbr
HAVING COUNT(*)>1
ORDER BY encounter_count DESC
LIMIT 10;


-- Keeping only the first encounters of each patient
CREATE TABLE diabetic_data_dup AS
SELECT t.*
FROM diabetic_data as t
INNER JOIN (SELECT
	patient_nbr,
	MIN(encounter_id) as first_encounter
FROM diabetic_data
GROUP BY patient_nbr) first_enc
ON t.patient_nbr=first_enc.patient_nbr
AND t.encounter_id=first_enc.first_encounter;

SELECT COUNT(*) FROM diabetic_data_dup

-- Step 3 Removing patients that cannot be readmitted
SELECT 
	discharge_disposition_id,
	COUNT(*) as encounter_count
FROM diabetic_data
GROUP BY discharge_disposition_id
ORDER BY encounter_count DESC;

SELECT * FROM DISCHARGE_DISPOSITION

SELECT *
FROM discharge_disposition
WHERE description ILIKE '%expired%'
   OR description ILIKE '%hospice%'
   OR description ILIKE '%deceased%';

DELETE 
FROM diabetic_data_dup
WHERE discharge_disposition_id IN (11,13,14,19,20,21)

-- Step 4 Changing ranging age value to single value
ALTER TABLE diabetic_data_dup ADD COLUMN age_midpoint INT;

UPDATE diabetic_data_dup
SET age_midpoint = CASE
    WHEN age = '[0-10)'   THEN 5
    WHEN age = '[10-20)'  THEN 15
    WHEN age = '[20-30)'  THEN 25
    WHEN age = '[30-40)'  THEN 35
    WHEN age = '[40-50)'  THEN 45
    WHEN age = '[50-60)'  THEN 55
    WHEN age = '[60-70)'  THEN 65
    WHEN age = '[70-80)'  THEN 75
    WHEN age = '[80-90)'  THEN 85
    WHEN age = '[90-100)' THEN 95
END;

SELECT * FROM diabetic_data_dup LIMIT 10

-- Exploratory Data Analysis

SELECT
	readmitted, 
    COUNT(*) as encounter_count, 
    ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM diabetic_data_dup), 1) as pct_of_total 
FROM diabetic_data_dup
GROUP BY readmitted
ORDER BY encounter_count DESC;

-- Readmission rate based on age of the patient 
SELECT
	age, 
    age_midpoint, 
    COUNT(*) AS total_encounters,
    COUNT(*) FILTER (WHERE readmitted = '<30') AS readmitted_under_30,
    ROUND(100.0 * COUNT(*) FILTER (WHERE readmitted = '<30') / COUNT(*), 1) AS readmission_rate_pct
FROM diabetic_data_dup
GROUP BY age, age_midpoint
ORDER BY age_midpoint;

-- Readmission rate based on admission type
SELECT
    m.description AS admission_type,
    COUNT(*) AS total_encounters,
    ROUND(100.0 * COUNT(*) FILTER (WHERE d.readmitted = '<30') / COUNT(*), 1) AS readmission_rate_pct
FROM diabetic_data_dup AS d
JOIN admission_type AS m
  ON d.admission_type_id = m.admission_type_id
GROUP BY m.description
ORDER BY readmission_rate_pct DESC;


-- ADVANCED TECHNIQUES

WITH patient_risk_base AS (
	SELECT
		encounter_id, 
        patient_nbr, 
        age_midpoint, 
        time_in_hospital, 
        num_medications, 
        num_lab_procedures, 
        number_diagnoses, 
        number_inpatient, 
        number_emergency, 
        number_outpatient, 
        diag_1, 
        readmitted, 
        CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END AS is_readmitted_30
	FROM diabetic_data_dup
)
SELECT * FROM patient_risk_base
LIMIT 20;



WITH patient_risk_base AS (
	SELECT 
		encounter_id, age_midpoint, num_medications, readmitted, 
        CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END AS is_readmitted_30
	FROM diabetic_data_dup
)
SELECT
	encounter_id, 
    age_midpoint, 
    num_medications, 
    RANK() OVER (PARTITION BY age_midpoint ORDER BY num_medications DESC) as med_rank_age_group
FROM patient_risk_base
ORDER BY age_midpoint, med_rank_age_group
LIMIT 200;



WITH patient_risk_base AS (
	SELECT 
		encounter_id, number_inpatient, readmitted, 
        CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END AS is_readmitted_30
     FROM diabetic_data_dup
)
SELECT
	encounter_id, 
    number_inpatient, 
    NTILE(4) OVER (ORDER BY number_inpatient DESC) as risk_quartile
FROM patient_risk_base;


SELECT
	encounter_id, 
    num_medications, 
    CASE
		WHEN num_medications <= 10 THEN 'Low'
        WHEN num_medications BETWEEN 11 AND 20 THEN 'Medium'
        ELSE 'HIGH'
	END AS medication_burden_tier, 
    CASE
		WHEN number_diagnoses <= 5 THEN 'Low Complexity'
        WHEN number_diagnoses BETWEEN 6 AND 9 THEN 'Moderate Complexity'
        ELSE 'High Complexity'
	END AS diagnosis_complexity_tier
FROM diabetic_data_dup;



-- diag_1 notes
-- 390–459: Diseases of the circulatory system
-- 460–519: Diseases of the respiratory system
-- 520–579: Diseases of the digestive system
-- 580–629: Diseases of the genitourinary system
-- 800–999: Injury and poisoning

WITH diag_categorized AS (
    SELECT
        encounter_id,
        readmitted,
        CASE
            WHEN diag_1 LIKE '250%'                      THEN 'Diabetes'
            WHEN diag_1 ~ '^[VE]'                         THEN 'Other'
            WHEN LEFT(diag_1, 3)::int BETWEEN 390 AND 459 THEN 'Circulatory'
            WHEN LEFT(diag_1, 3)::int BETWEEN 460 AND 519 THEN 'Respiratory'
            WHEN LEFT(diag_1, 3)::int BETWEEN 520 AND 579 THEN 'Digestive'
            WHEN LEFT(diag_1, 3)::int BETWEEN 580 AND 629 THEN 'Genitourinary'
            WHEN LEFT(diag_1, 3)::int BETWEEN 800 AND 999 THEN 'Injury'
            ELSE 'Other'
        END AS diagnosis_category,
        CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END AS is_readmitted_30
    FROM diabetic_data_dup
    WHERE diag_1 IS NOT NULL
)
SELECT
    diagnosis_category,
    COUNT(*)                                     AS total_encounters,
    SUM(is_readmitted_30)                        AS readmitted_under_30,
    ROUND(100.0 * SUM(is_readmitted_30) / COUNT(*), 1) AS readmission_rate_pct
FROM diag_categorized
GROUP BY diagnosis_category
ORDER BY readmission_rate_pct DESC;


-- KEY FINDINGS

-- Finding 1. Top diagnosis categories driving readmission

WITH diag_categorized AS (
    SELECT
        encounter_id,
        readmitted,
        CASE
            WHEN diag_1 LIKE '250%'                      THEN 'Diabetes'
            WHEN diag_1 ~ '^[VE]'                         THEN 'Other'
            WHEN LEFT(diag_1, 3)::int BETWEEN 390 AND 459 THEN 'Circulatory'
            WHEN LEFT(diag_1, 3)::int BETWEEN 460 AND 519 THEN 'Respiratory'
            WHEN LEFT(diag_1, 3)::int BETWEEN 520 AND 579 THEN 'Digestive'
            WHEN LEFT(diag_1, 3)::int BETWEEN 580 AND 629 THEN 'Genitourinary'
            WHEN LEFT(diag_1, 3)::int BETWEEN 800 AND 999 THEN 'Injury'
            ELSE 'Other'
        END AS diagnosis_category,
        CASE WHEN readmitted = '<30' THEN 1 ELSE 0 END AS is_readmitted_30
    FROM diabetic_data_dup
    WHERE diag_1 IS NOT NULL
)
SELECT
    diagnosis_category,
    COUNT(*)                                     AS total_encounters,
    SUM(is_readmitted_30)                        AS readmitted_under_30,
    ROUND(100.0 * SUM(is_readmitted_30) / COUNT(*), 1) AS readmission_rate_pct
FROM diag_categorized
GROUP BY diagnosis_category
ORDER BY readmission_rate_pct DESC;

-- Finding 2. Does a medication change at discharge affect readmission?

SELECT
    change,
    COUNT(*)                                                   AS total_encounters,
    ROUND(100.0 * COUNT(*) FILTER (WHERE readmitted = '<30') / COUNT(*), 1) AS readmission_rate_pct
FROM diabetic_data_dup
GROUP BY change;


-- Finding 3. Discharge disposition impact

SELECT
    m.description AS discharge_disposition,
    COUNT(*) AS total_encounters,
    ROUND(100.0 * COUNT(*) FILTER (WHERE d.readmitted = '<30') / COUNT(*), 1) AS readmission_rate_pct
FROM diabetic_data_dup AS d
JOIN discharge_disposition AS m
  ON d.discharge_disposition_id = m.discharge_disposition_id
GROUP BY m.description
HAVING COUNT(*) > 100
ORDER BY readmission_rate_pct DESC
LIMIT 10;



-- Finding 4. A1C testing and readmission

SELECT
    a1c_result,
    COUNT(*)                                                   AS total_encounters,
    ROUND(100.0 * COUNT(*) FILTER (WHERE readmitted = '<30') / COUNT(*), 1) AS readmission_rate_pct
FROM diabetic_data_dup
GROUP BY a1c_result
ORDER BY CASE a1c_result
             WHEN 'None' THEN 1
             WHEN 'Norm' THEN 2
             WHEN '>7'   THEN 3
             WHEN '>8'   THEN 4
         END;