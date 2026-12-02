USE insurance_claims_db;
SELECT DATABASE();
SELECT COUNT(*)
FROM insurance_claims;
-- ===========================================
-- SQL 1 - Preview Dataset
-- ===========================================
SELECT *
FROM insurance_claims
LIMIT 10;
-- ===========================================
-- SQL 2 - Total Number of Claims
-- ===========================================

SELECT COUNT(*) AS total_claims
FROM insurance_claims;
-- ===========================================
-- SQL 3 - Fraud Distribution
-- ===========================================

SELECT
    fraud_reported,
    COUNT(*) AS total_claim
FROM insurance_claims
GROUP BY fraud_reported;
-- ===========================================
-- SQL 4 - Fraud Percentage
-- ===========================================

SELECT
    fraud_reported,
    COUNT(*) AS total_claim,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM insurance_claims),
        2
    ) AS percentage
FROM insurance_claims
GROUP BY fraud_reported;
-- ===========================================
-- SQL 5 - Average Claim Amount by Fraud Status
-- ===========================================

SELECT
    fraud_reported,
    ROUND(AVG(claim_amount),2) AS avg_claim_amount
FROM insurance_claims
GROUP BY fraud_reported;
-- ===========================================
-- SQL 6 - Total Claim Amount
-- ===========================================

SELECT
    fraud_reported,
    ROUND(SUM(claim_amount),2) AS total_claim_amount
FROM insurance_claims
GROUP BY fraud_reported;
-- ===========================================
-- SQL 7 - Maximum Claim Amount
-- ===========================================

SELECT
    MAX(claim_amount) AS highest_claim
FROM insurance_claims;
-- ===========================================
-- SQL 8 - Minimum Claim Amount
-- ===========================================

SELECT
    MIN(claim_amount) AS lowest_claim
FROM insurance_claims;
-- ===========================================
-- SQL 9 - Average Annual Premium
-- ===========================================

SELECT
    ROUND(AVG(policy_annual_premium),2) AS avg_premium
FROM insurance_claims;
-- ===========================================
-- SQL 10 - Claim Statistics
-- ===========================================

SELECT
    ROUND(AVG(claim_amount),2) AS average_claim,
    MAX(claim_amount) AS maximum_claim,
    MIN(claim_amount) AS minimum_claim
FROM insurance_claims;
-- ===========================================
-- SQL 11 - Show Fraud Cases
-- ===========================================

SELECT *
FROM insurance_claims
WHERE fraud_reported = 'Y';
-- ===========================================
-- SQL 12 - Claims Above Average
-- ===========================================

SELECT *
FROM insurance_claims
WHERE claim_amount >
(
SELECT AVG(claim_amount)
FROM insurance_claims
);
-- ===========================================
-- SQL 13 - Highest Claim
-- ===========================================

SELECT *
FROM insurance_claims
ORDER BY claim_amount DESC
LIMIT 10;
-- ===========================================
-- SQL 14 - Lower Claim
-- ===========================================

SELECT *
FROM insurance_claims
ORDER BY claim_amount ASC
LIMIT 10;
-- ===========================================
-- SQL 15 - List of States
-- ===========================================

SELECT DISTINCT incident_state
FROM insurance_claims;
-- ===========================================
-- SQL 16 - Jumlah Klaim per States
-- ===========================================

SELECT
incident_state,
COUNT(*) AS total_claim
FROM insurance_claims
GROUP BY incident_state
ORDER BY total_claim DESC;
-- ===========================================
-- SQL 17 - Top 5 Kota dengan Klaim Terbanyak
-- ===========================================

SELECT
incident_city,
COUNT(*) AS total_claim
FROM insurance_claims
GROUP BY incident_city
ORDER BY total_claim DESC
LIMIT 5;
-- ===========================================
-- SQL 18 - Fraud Berdasarkan Gender
-- ===========================================

SELECT
insured_sex,
fraud_reported,
COUNT(*) AS total
FROM insurance_claims
GROUP BY insured_sex,fraud_reported
ORDER BY insured_sex;
-- ===========================================
-- SQL 19 - Fraud Berdasarkan Incident Type
-- ===========================================

SELECT
incident_type,
fraud_reported,
COUNT(*) AS total
FROM insurance_claims
GROUP BY incident_type,fraud_reported
ORDER BY incident_type;
-- ===========================================
-- SQL 20 - Fraud Berdasarkan Authorities Contacted
-- ===========================================

SELECT
authorities_contacted,
fraud_reported,
COUNT(*) AS total
FROM insurance_claims
GROUP BY authorities_contacted,fraud_reported
ORDER BY authorities_contacted;

-- ===========================================
-- SQL 21 - States with More Than 3000 Claims
-- ===========================================

SELECT
    incident_state,
    COUNT(*) AS total_claim
FROM insurance_claims
GROUP BY incident_state
HAVING COUNT(*) > 3000;

-- ===========================================
-- SQL 22 - Claim Category
-- ===========================================

SELECT
    claim_amount,

    CASE
        WHEN claim_amount < 5000 THEN 'Low'
        WHEN claim_amount < 15000 THEN 'Medium'
        ELSE 'High'
    END AS claim_category

FROM insurance_claims
LIMIT 20;

-- ===========================================
-- SQL 23 - Jumlah Klaim per Kategori
-- ===========================================

SELECT

CASE
    WHEN claim_amount <5000 THEN 'Low'
    WHEN claim_amount <15000 THEN 'Medium'
    ELSE 'High'
END AS claim_category,

COUNT(*) AS total_claim

FROM insurance_claims

GROUP BY claim_category;

-- ===========================================
-- SQL 24 - Fraud pada Klaim Tinggi
-- ===========================================

SELECT *
FROM insurance_claims

WHERE claim_amount >15000
AND fraud_reported='Y';

-- ===========================================
-- SQL 25 - Fraud atau Klaim Besar
-- ===========================================

SELECT *
FROM insurance_claims

WHERE fraud_reported='Y'
OR claim_amount>25000;

-- ===========================================
-- SQL 26 - Negara Bagian Tertentu
-- ===========================================

SELECT *
FROM insurance_claims

WHERE incident_state IN
('CA','TX','GA');

-- ===========================================
-- SQL 27 - Umur 30-40 Tahun
-- ===========================================

SELECT *
FROM insurance_claims

WHERE insured_age BETWEEN 30 AND 40;

-- ===========================================
-- SQL 28 - Membuat VIEW
-- ===========================================

CREATE VIEW fraud_cases AS

SELECT *

FROM insurance_claims

WHERE fraud_reported='Y';

-- ===========================================
-- SQL 29 - Menggunakan View
-- ===========================================

SELECT COUNT(*)

FROM fraud_cases;

-- ===========================================
-- SQL 30 - Top 10 Klaim Fraud Terbesar
-- ===========================================

SELECT
policy_id,
insured_age,
incident_state,
claim_amount

FROM fraud_cases

ORDER BY claim_amount DESC

LIMIT 10;

-- ===========================================
-- SQL 31 - Fraud Rate by Incident Type
-- ===========================================

SELECT
    incident_type,
    COUNT(*) AS total_claim,
    SUM(CASE WHEN fraud_reported='Y' THEN 1 ELSE 0 END) AS fraud_cases,
    ROUND(
        SUM(CASE WHEN fraud_reported='Y' THEN 1 ELSE 0 END)
        *100.0/COUNT(*),2
    ) AS fraud_rate
FROM insurance_claims
GROUP BY incident_type
ORDER BY fraud_rate DESC;

-- ===========================================
-- SQL 32 - Fraud Rate by Gender
-- ===========================================

SELECT

insured_sex,

COUNT(*) AS total_claim,

SUM(
CASE
WHEN fraud_reported='Y' THEN 1
ELSE 0
END
) AS fraud_cases,

ROUND(

SUM(

CASE
WHEN fraud_reported='Y' THEN 1
ELSE 0
END

)*100/COUNT(*)

,2)

AS fraud_rate

FROM insurance_claims

GROUP BY insured_sex

ORDER BY fraud_rate DESC;

-- ===========================================
-- SQL 33 - Fraud Rate by Authorities
-- ===========================================

SELECT

authorities_contacted,

COUNT(*) total_claim,

SUM(

CASE

WHEN fraud_reported='Y'

THEN 1

ELSE 0

END

)

AS fraud_cases,

ROUND(

SUM(

CASE

WHEN fraud_reported='Y'

THEN 1

ELSE 0

END

)

*100

/

COUNT(*)

,2)

AS fraud_rate

FROM insurance_claims

GROUP BY authorities_contacted

ORDER BY fraud_rate DESC;

-- ===========================================
-- SQL 34 - Fraud by Hour
-- ===========================================

SELECT

incident_hour_of_the_day,

COUNT(*) total_claim,

SUM(

CASE

WHEN fraud_reported='Y'

THEN 1

ELSE 0

END

)

AS fraud_cases

FROM insurance_claims

GROUP BY incident_hour_of_the_day

ORDER BY incident_hour_of_the_day;

-- ===========================================
-- SQL 35 - Fraud by Occupation
-- ===========================================
SELECT
insured_occupation,
COUNT(*) total_claim,
SUM(
CASE
WHEN fraud_reported='Y'
THEN 1
ELSE 0
END
)
AS fraud_cases,
ROUND(
SUM(
CASE
WHEN fraud_reported='Y'
THEN 1
ELSE 0
END
)
*100
/
COUNT(*)
,2)
AS fraud_rate
FROM insurance_claims
GROUP BY insured_occupation
ORDER BY fraud_rate DESC;

SELECT

insured_education_level,

COUNT(*) total_claim,

SUM(

CASE

WHEN fraud_reported='Y'

THEN 1

ELSE 0

END

)

fraud_cases

FROM insurance_claims

GROUP BY insured_education_level;

SELECT

incident_severity,

COUNT(*) total_claim,

SUM(

CASE

WHEN fraud_reported='Y'

THEN 1

ELSE 0

END

)

fraud_cases,

ROUND(

SUM(

CASE

WHEN fraud_reported='Y'

THEN 1

ELSE 0

END

)

*100

/

COUNT(*)

,2)

AS fraud_rate

FROM insurance_claims

GROUP BY incident_severity

ORDER BY fraud_rate DESC;

SELECT

incident_state,

ROUND(

AVG(claim_amount)

,2)

AS average_claim

FROM insurance_claims

GROUP BY incident_state

ORDER BY average_claim DESC;

SELECT AVG(claim_amount)
FROM insurance_claims;