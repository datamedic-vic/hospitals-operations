-- Data Cleaning

# create a staging table to work on 
CREATE TABLE healthcare_staging
LIKE healthcare_dataset;

#insert data from healthcare_staging table in a staging table
INSERT healthcare_staging
SELECT *
FROM healthcare_dataset;

SELECT *
FROM healthcare_staging;

-- 1. Check for duplicates
SELECT name, age, `medical condition`, `date of admission`, hospital, `room number`, `discharge date`, COUNT(*) as cnt
FROM healthcare_staging
GROUP BY name, age, `medical condition`, `date of admission`, hospital, `room number`, `discharge date`
HAVING cnt > 1;

-- 2. Standardize the Data
SELECT *
FROM healthcare_staging;

#round billing amount to 2 decimal places
SELECT `Billing Amount`, ROUND(`Billing Amount`, 2) AS billing_price_rounded
FROM healthcare_staging;

#update table with rounded billing price
UPDATE healthcare_staging 
SET `Billing Amount` = ROUND(`Billing Amount`, 2); 
 
#standarize name column to Proper Case
SELECT CONCAT(
    UPPER(LEFT(SUBSTRING_INDEX(name,' ',1),1)), 
    LOWER(SUBSTRING(SUBSTRING_INDEX(name,' ',1),2)), 
    ' ',
    UPPER(LEFT(SUBSTRING_INDEX(name,' ',-1),1)), 
    LOWER(SUBSTRING(SUBSTRING_INDEX(name,' ',-1),2))
) AS proper_case
FROM healthcare_staging;

 #update name column with Proper Case
UPDATE healthcare_staging 
SET `name` = CONCAT(
    UPPER(LEFT(SUBSTRING_INDEX(name,' ',1),1)), 
    LOWER(SUBSTRING(SUBSTRING_INDEX(name,' ',1),2)), 
    ' ',
    UPPER(LEFT(SUBSTRING_INDEX(name,' ',-1),1)), 
    LOWER(SUBSTRING(SUBSTRING_INDEX(name,' ',-1),2))
);

-- 3. Null values or blank values
SELECT *
FROM healthcare_staging
WHERE `insurance provider` IS NULL
	OR hospital IS NULL;
