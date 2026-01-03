-- First glance of dataset

SELECT *
FROM healthrecords
LIMIT 25;


-- Selecting required columns using CTE for analysis

WITH r_cols AS (
	SELECT
		"Unnamed: 0"::int + 1 AS id,
		INITCAP(TRIM(gender)) AS gender,
		CAST(age AS int) AS age,
		TRIM("blood type") AS blood_type,
		INITCAP(TRIM("medical condition")) AS med_condition,
		INITCAP(TRIM(hospital)) AS hospital,
		INITCAP(TRIM("insurance provider")) AS payer,
		ROUND(CAST("billing amount" AS decimal), 2) AS billed_amt,
		INITCAP(TRIM("admission type")) AS admission_type,
		INITCAP(TRIM(medication)) AS medication,
		INITCAP(TRIM("test results")) AS test_results,
		EXTRACT(YEAR FROM CAST("date of admission" AS date)) AS admission_year,
		JUSTIFY_INTERVAL(
		    ("discharge date"::timestamp - "date of admission"::timestamp)
		     ) AS length_of_stay
	FROM
		healthrecords
)
SELECT * INTO TEMP TABLE hospital_records
FROM r_cols;

-- Finding Duplicates (No duplicates records)

SELECT
	id,
	COUNT(*) AS id_counts
FROM
	hospital_records
GROUP BY
	id
HAVING COUNT(*) > 1

-- Finding Missing values (No missing values)

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE id IS NULL) AS null_id,
    COUNT(*) FILTER (WHERE gender IS NULL) AS null_gender,
    COUNT(*) FILTER (WHERE age IS NULL) AS null_age,
    COUNT(*) FILTER (WHERE blood_type IS NULL) AS null_blood_type,
    COUNT(*) FILTER (WHERE med_condition IS NULL) AS null_med_condition,
    COUNT(*) FILTER (WHERE hospital IS NULL) AS null_hospital,
    COUNT(*) FILTER (WHERE payer IS NULL) AS null_payer,
    COUNT(*) FILTER (WHERE billed_amt IS NULL) AS null_billed_amt,
    COUNT(*) FILTER (WHERE admission_type IS NULL) AS null_admission_type,
    COUNT(*) FILTER (WHERE medication IS NULL) AS null_medication,
    COUNT(*) FILTER (WHERE test_results IS NULL) AS null_test_results,
    COUNT(*) FILTER (WHERE admission_year IS NULL) AS null_admission_year,
    COUNT(*) FILTER (WHERE length_of_stay IS NULL) AS null_length_of_stay
FROM hospital_records;

-- Business Questions 

-- 1. How many patients are admitted each year per hospital?

SELECT
	hospital,
	admission_year,
	COUNT(*) AS hospital_counts
FROM
	hospital_records
GROUP BY
	hospital,
	admission_year
ORDER BY
	hospital_counts DESC;

-- 2. What is the average length of stay per hospital and admission type?

SELECT
	hospital,
	admission_type,
	ROUND(AVG(EXTRACT(EPOCH FROM length_of_stay)/86400), 2) AS avg_stay_days
FROM
	hospital_records
GROUP BY
	hospital,
	admission_type
ORDER BY
	avg_stay_days DESC;


-- 3. Which medical conditions are associated with the longest hospital stays?

SELECT
    med_condition,
    ROUND(AVG(EXTRACT(EPOCH FROM length_of_stay)/86400)) AS avg_stay_days
FROM hospital_records
GROUP BY med_condition
ORDER BY avg_stay_days DESC;

-- 4. How does billed amount vary by hospital and payer?

SELECT
	hospital,
	payer,
	ROUND(AVG(billed_amt), 2) AS avg_billed_amt
FROM
	hospital_records
GROUP BY
	hospital,
	payer
ORDER BY hospital, avg_billed_amt DESC

-- 5. Which medications are most commonly prescribed for specific medical conditions?

WITH med_counts AS (
    SELECT
        med_condition,
        medication,
        COUNT(*) AS counts
    FROM hospital_records
    GROUP BY med_condition, medication
)
SELECT
    med_condition,
    medication,
    counts,
    DENSE_RANK() OVER(PARTITION BY med_condition ORDER BY counts DESC) AS rank_per_condition
FROM med_counts
ORDER BY med_condition, rank_per_condition;